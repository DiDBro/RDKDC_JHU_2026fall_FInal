function io = createMockIo(qInit, cfg)
% Offline robot for tests (no ROS)
q = qInit(:);
moves = 0;
maxSpeed = 0;

    function out = doRead()
        out = q;
    end

    function doMove(qNext, dt)
        spd = max(abs(qNext - q) / dt);
        assert(spd <= 0.25 + 1e-12, 'rdkdc_int:SpeedLimit', ...
            'Commanded speed %.4f rad/s exceeds 0.25 rad/s.', spd);
        maxSpeed = max(maxSpeed, spd);
        q = qNext;
        if cfg.mockDriftRad ~= 0
            q(1) = q(1) + cfg.mockDriftRad;
        end
        moves = moves + 1;
    end

    function doWait(~)
    end

    function doStop()
    end

    function s = getStats()
        s = struct('moves', moves, 'maxAvgSpeedRadS', maxSpeed);
    end

io = struct('read', @doRead, 'move', @doMove, 'wait', @doWait, ...
    'stop', @doStop, 'stats', @getStats);
end
