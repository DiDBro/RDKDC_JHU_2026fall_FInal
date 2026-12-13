function [io, handle] = createMockIo(qInit, cfg)
%CREATEMOCKIO Deterministic offline Position-Mode robot mock (no ROS/hardware).
%   [io, handle] = rdkdc_int.createMockIo(qInit, cfg)
%
% Implements the unified 4-callback Position-Mode contract shared by
% rdkdc_ik.follow and rdkdc_rr.follow, plus idempotent idle-stop tracking,
% speed-ceiling enforcement (<= cfg.courseSpeedLimit), and fault injection
% flags for offline unit/integration testing.
%
% Provenance: Member A (Di Xiao, Project Lead); AI-generated under DEC-009
% (session MA-20261213T224411+0800-7a3e91c4).

validateattributes(qInit, {'double'}, {'real','finite','size',[6 1]});

st = struct();
st.q                = qInit(:);
st.qGoal            = qInit(:);
st.inMotion         = false;
st.moves            = 0;
st.reads            = 0;
st.waits            = 0;
st.stops            = 0;
st.activeStops      = 0;
st.idleStops        = 0;
st.maxAvgSpeedRadS  = 0;
st.driftRad         = cfg.mockDriftRad;
st.stall            = false;
st.failReadTimeout  = false;
st.failMove         = false;
st.failWaitTimeout  = false;
st.failStop         = false;

    function q = doRead()
        st.reads = st.reads + 1;
        if st.failReadTimeout
            error('rdkdc_int:ReadTimeout', 'Mock /joint_states read timeout.');
        end
        q = st.q;
    end

    function doMove(qNext, dt)
        validateattributes(qNext, {'double'}, {'real','finite','size',[6 1]});
        validateattributes(dt, {'double'}, {'real','finite','scalar','>',0});
        if st.failMove
            error('rdkdc_int:MoveFailure', 'Mock move_joints failure.');
        end
        avgSpd = max(abs(qNext - st.q) / dt);
        if avgSpd > cfg.courseSpeedLimit + 1e-12
            error('rdkdc_int:SpeedLimit', ...
                'Commanded speed %.4f rad/s exceeds ur5_interface.speed_limit %.4f rad/s.', ...
                avgSpd, cfg.courseSpeedLimit);
        end
        st.maxAvgSpeedRadS = max(st.maxAvgSpeedRadS, avgSpd);
        st.qGoal = qNext;
        st.inMotion = true;
        st.moves = st.moves + 1;
        if ~st.stall
            st.q = qNext;
            if st.driftRad ~= 0
                st.q(1) = st.q(1) + st.driftRad;
            end
        end
    end

    function doWait(dt)
        validateattributes(dt, {'double'}, {'real','finite','scalar','>',0});
        st.waits = st.waits + 1;
        if st.failWaitTimeout
            error('rdkdc_int:WaitTimeout', 'Mock motion completion timeout after %.2f s.', dt);
        end
        if ~st.stall
            st.inMotion = false;
        end
    end

    function doStop()
        st.stops = st.stops + 1;
        if st.failStop
            error('rdkdc_int:StopFailure', 'Mock stop failure.');
        end
        if st.inMotion
            % Active preemption hold (mirrors createRosIo non-empty hold trajectory)
            st.activeStops = st.activeStops + 1;
            st.qGoal = st.q;
            st.inMotion = false;
        else
            % Idempotent when idle (RB-07): no motion command sent
            st.idleStops = st.idleStops + 1;
        end
    end

    function s = getStats()
        s = st;
    end

    function setFlag(field, val)
        st.(field) = val;
    end

    function doCleanup()
        % No external resources in offline mock.
    end

io = struct( ...
    'read',    @doRead, ...
    'move',    @doMove, ...
    'wait',    @doWait, ...
    'stop',    @doStop, ...
    'stats',   @getStats, ...
    'cleanup', @doCleanup);

handle = struct('stats', @getStats, 'set', @setFlag);
end
