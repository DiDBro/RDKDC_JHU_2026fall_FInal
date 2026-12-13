classdef Bench < handle
    % Instantaneous offline feedback. No device, network or ROS calls.
    properties
        q
        count=0
        stops=0
        reads=0
        stall=false
        failWait=false
        failStop=false
        changeAfterPreflight=false
        drift=0
    end
    methods
        function obj=Bench(q), obj.q=q; end
        function q=read(obj)
            obj.reads=obj.reads+1;
            if obj.changeAfterPreflight && obj.reads==2, obj.q(3)=4; end
            q=obj.q;
        end
        function move(obj,q,dt)
            assert(dt>0); obj.count=obj.count+1;
            if ~obj.stall
                obj.q=q; obj.q(1)=obj.q(1)+obj.drift;
            end
        end
        function wait(obj,dt)
            assert(dt>0);
            if obj.failWait, error('bench:Timeout','Injected timeout.'); end
        end
        function stop(obj)
            obj.stops=obj.stops+1;
            if obj.failStop, error('bench:Stop','Injected stop failure.'); end
        end
        function io=callbacks(obj)
            io=struct('read',@()obj.read(),'move',@(q,dt)obj.move(q,dt),...
                'wait',@(dt)obj.wait(dt),'stop',@()obj.stop());
        end
    end
end
