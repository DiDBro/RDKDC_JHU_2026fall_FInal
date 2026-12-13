function io = createRosIo(ur, cfg)
%CREATEROSIO Bounded Position-Mode ROS 2 I/O adapter for ur5_interface (TASK-010).
%   io = rdkdc_int.createRosIo(ur, cfg)
%
% Wraps course ur5_interface with:
%   - Bounded /joint_states receive() with timeout & UR5 joint reordering
%     (replaces unbounded ur.get_current_joints() hang risk, ISS-013).
%   - Pre-command speed ceiling guard <= ur5_interface.speed_limit (0.25 rad/s).
%   - Bounded completion polling in io.wait(dt) checking goal convergence &
%     settled velocity against a finite deadline (replaces blind pause()).
%   - Idempotent io.stop() when idle (RB-07) and non-empty single-point hold
%     preemption when in motion (avoids Jazzy JTC empty-trajectory discard #902).
%
% SAFETY NOTICE (ISS-013): Position-Mode stop latency & BestEffort packet
% delivery are UNVERIFIED on physical hardware; RViz verification (TASK-013)
% and TA-supervised Hardware Safety Gate H1 (TASK-014) remain mandatory.
%
% Provenance: Member A (Di Xiao, Project Lead); AI-generated under DEC-009
% (session MA-20261213T224411+0800-7a3e91c4).

monName = sprintf('/ur_project_io_%d', randi([1000 99999]));
monNode = ros2node(monName);
jsSub   = ros2subscriber(monNode, '/joint_states', 'sensor_msgs/JointState', 'Depth', 10);

st = struct();
st.qLast            = nan(6, 1);
st.qGoal            = nan(6, 1);
st.lastStampSec     = NaN;
st.inMotion         = false;
st.moves            = 0;
st.reads            = 0;
st.waits            = 0;
st.stops            = 0;
st.activeStops      = 0;
st.idleStops        = 0;
st.maxAvgSpeedRadS  = 0;

    function q = doRead()
        st.reads = st.reads + 1;
        try
            msg = receive(jsSub, cfg.readTimeoutS);
        catch err
            error('rdkdc_int:ReadTimeout', ...
                'Timed out waiting %.2f s for /joint_states (%s).', ...
                cfg.readTimeoutS, err.message);
        end
        q = rdkdc_ik.jointOrder(msg.name, double(msg.position));
        if any(~isfinite(q))
            error('rdkdc_int:NonFiniteJointState', 'Received non-finite /joint_states.');
        end
        % Track /joint_states header.stamp monotonicity when clock is nonzero
        stampSec = double(msg.header.stamp.sec) + 1e-9 * double(msg.header.stamp.nanosec);
        if stampSec > 0 && isfinite(st.lastStampSec) && stampSec < st.lastStampSec - 1e-3
            warning('rdkdc_int:NonMonotonicStamp', ...
                '/joint_states stamp jumped backward (%.3f -> %.3f s).', st.lastStampSec, stampSec);
        end
        if stampSec > 0
            st.lastStampSec = stampSec;
        end
        st.qLast = q;
    end

    function doMove(qNext, dt)
        validateattributes(qNext, {'double'}, {'real','finite','size',[6 1]});
        validateattributes(dt, {'double'}, {'real','finite','scalar','>',0});
        if any(isnan(st.qLast))
            doRead();
        end
        avgSpd = max(abs(qNext - st.qLast) / dt);
        if avgSpd > cfg.courseSpeedLimit + 1e-12
            error('rdkdc_int:SpeedLimit', ...
                'Commanded speed %.4f rad/s exceeds ur5_interface.speed_limit %.4f rad/s.', ...
                avgSpd, cfg.courseSpeedLimit);
        end
        st.maxAvgSpeedRadS = max(st.maxAvgSpeedRadS, avgSpd);
        st.qGoal = qNext;
        st.inMotion = true;
        st.moves = st.moves + 1;
        ur.move_joints(qNext, dt);
    end

    function doWait(dt)
        validateattributes(dt, {'double'}, {'real','finite','scalar','>',0});
        st.waits = st.waits + 1;
        tStart = tic;
        deadline = dt + cfg.waitExtraTimeoutS;
        % Allow initial portion of trajectory duration before checking settle
        if dt > cfg.waitPollS
            pause(max(0, 0.75 * dt));
        end
        qPrev = doRead();
        tPrev = toc(tStart);
        while true
            elapsed = toc(tStart);
            if elapsed >= dt
                posErr = max(abs(qPrev - st.qGoal));
                pause(cfg.waitPollS);
                qCurr = doRead();
                tCurr = toc(tStart);
                velEst = max(abs(qCurr - qPrev)) / max(tCurr - tPrev, 1e-3);
                posErr = max(abs(qCurr - st.qGoal));
                if posErr <= cfg.waitSettlePosRad && velEst <= cfg.waitSettleVelRadS
                    st.inMotion = false;
                    return;
                end
                qPrev = qCurr;
                tPrev = tCurr;
            else
                pause(min(cfg.waitPollS, dt - elapsed));
                qPrev = doRead();
                tPrev = toc(tStart);
            end
            if toc(tStart) > deadline
                error('rdkdc_int:WaitTimeout', ...
                    'Position-Mode move did not settle within %.2f s (max |q-qGoal| = %.4f rad).', ...
                    deadline, max(abs(qPrev - st.qGoal)));
            end
        end
    end

    function doStop()
        st.stops = st.stops + 1;
        if ~st.inMotion
            % Idempotent when idle (RB-07): do not publish spurious motion commands
            st.idleStops = st.idleStops + 1;
            return;
        end
        st.activeStops = st.activeStops + 1;
        % Preempt active trajectory with non-empty single-point hold (Jazzy #902)
        try
            qHold = doRead();
        catch
            qHold = st.qLast;
        end
        if any(~isfinite(qHold))
            st.inMotion = false;
            error('rdkdc_int:StopNoState', 'Cannot issue hold stop without valid joint state.');
        end
        for attempt = 1:(1 + cfg.stopRetries)
            ur.move_joints(qHold, cfg.stopHoldDtS);
            pause(min(0.15, cfg.stopHoldDtS));
            try
                qCheck = doRead();
                if max(abs(qCheck - qHold)) <= cfg.waitSettlePosRad
                    break;
                end
                qHold = qCheck;
            catch
                break;
            end
        end
        st.qGoal = qHold;
        st.inMotion = false;
    end

    function s = getStats()
        s = st;
    end

    function doCleanup()
        clear jsSub monNode;
    end

io = struct( ...
    'read',    @doRead, ...
    'move',    @doMove, ...
    'wait',    @doWait, ...
    'stop',    @doStop, ...
    'stats',   @getStats, ...
    'cleanup', @doCleanup);
end
