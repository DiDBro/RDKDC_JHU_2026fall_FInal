function r = follow(G,c,io)
% Stepwise IK: move waypoint by waypoint, check after each step
for key = {'read','move','wait','stop'}
    assert(isfield(io,key{1}) && isa(io.(key{1}),'function_handle'), ...
        'rdkdc_ik:IO','Invalid I/O callback.');
end
r = struct('success',false,'status','not_started','waypointsReached',0, ...
    'history',struct([]),'finalJoints',nan(6,1),'exception','','stopException','', ...
    'commands',0,'preflight',struct([]),'failure',struct([]));
try
    q = io.read();
    r.finalJoints = q;
    % plan whole path first
    r.preflight = rdkdc_ik.plan(q,G,c);
    r.status = r.preflight.status;
    r.failure = r.preflight.failure;
    if r.preflight.success
        for i = 1:size(G,3)
            Gd = G(:,:,i);
            q = io.read();
            r.finalJoints = q;
            % best IK solution for this waypoint
            [qn,d] = rdkdc_ik.select(q,Gd,c);
            if isempty(qn)
                r.status = d.status; r.failure = d; break
            end
            moved = strcmp(d.status,'step');
            % move and wait
            if moved
                io.move(qn,c.dt);
                r.commands = r.commands+1;
                io.wait(c.dt);
                q = io.read();
                r.finalJoints = q;
            end
            % check tracking error
            s = rdkdc_ik.state(q,Gd,c);
            s.joints = q; s.waypoint = i; s.target = Gd;
            s.commanded = moved; s.requestedJoints = qn;
            s.branch = d.branch; s.jointSpeed = d.jointSpeed;
            if strcmp(s.status,'ok')
                s.status = 'reached';
                if s.positionErrorM>c.positionTolerance || s.angleErrorRad>c.angleTolerance ...
                        || norm(q-qn,inf)>c.jointTolerance
                    s.status = 'tracking_error';
                end
            end
            if i==1, r.history=s; else, r.history(i)=s; end
            if ~strcmp(s.status,'reached')
                r.status = s.status; r.failure = s; break
            end
            r.waypointsReached = i;
        end
        r.success = r.waypointsReached==size(G,3);
        if r.success, r.status = 'reached'; end
    end
catch err
    r.status = 'exception';
    r.exception = [err.identifier ' ' err.message];
end
% stop robot on failure
if ~r.success
    try
        io.stop();
    catch err
        r.stopException = [err.identifier ' ' err.message];
    end
end
end
