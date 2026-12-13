classdef MockRobot < handle
    %MOCKROBOT Instantaneous joint-state simulator. No networking or hardware.
    properties
        q
        moves = 0
        stops = 0
        failMove = false
        failStop = false
        stall = false
    end
    methods
        function self = MockRobot(q), self.q = q; end
        function q = read(self), q = self.q; end
        function move(self,q,dt)
            assert(dt>0);
            if self.failMove, error('mock:MoveFailure','Injected command failure.'); end
            self.moves = self.moves+1;
            if ~self.stall, self.q = q; end
        end
        function stop(self)
            self.stops = self.stops+1;
            if self.failStop, error('mock:StopFailure','Injected stop failure.'); end
        end
        function io = callbacks(self)
            io = struct('read',@()self.read(),'move',@(q,dt)self.move(q,dt),...
                'wait',@(dt)assert(dt>0),'stop',@()self.stop());
        end
    end
end
