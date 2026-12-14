function io = createRosIo(ur, cfg)
% Robot read/move/wait/stop through ur5_interface
inMotion = false;
moves = 0;

    function q = doRead()
        q = ur.get_current_joints();
    end

    function doMove(qNext, dt)
        inMotion = true;
        moves = moves + 1;
        ur.move_joints(qNext, dt);
    end

    function doWait(dt)
        pause(dt + cfg.waitMarginS);
        inMotion = false;
    end

    function doStop()
        if ~inMotion
            return;
        end
        qHold = ur.get_current_joints();
        ur.move_joints(qHold, 0.25);
        pause(0.25);
        inMotion = false;
    end

    function s = getStats()
        s = struct('moves', moves);
    end

io = struct('read', @doRead, 'move', @doMove, 'wait', @doWait, ...
    'stop', @doStop, 'stats', @getStats);
end
