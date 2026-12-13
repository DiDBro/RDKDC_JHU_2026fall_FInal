function r = follow(targets,c,io)
%FOLLOW Position-mode sequencing via A's bounded read/move/wait/stop callbacks.
% First preflight the full path. Re-solve using fresh feedback before each
% move. A completion is counted only after feedback confirms the waypoint.
for key = {'read','move','wait','stop'}
    assert(isfield(io,key{1}) && isa(io.(key{1}),'function_handle'),...
        'rdkdc_ik:IO','Missing required I/O callback.');
end
r = struct('success',false,'status','not_started','waypointsReached',0,...
    'history',struct([]),'finalJoints',nan(6,1),'exception','','stopException','',...
    'commands',0,'preflight',struct([]),'failure',struct([]));
try
    q = io.read(); r.finalJoints = q;
    r.preflight = rdkdc_ik.plan(q,targets,c);
    if ~r.preflight.success
        r.status = r.preflight.status; r.failure = r.preflight.failure;
        r = abort(r,io); return
    end
    for i=1:size(targets,3)
        target = targets(:,:,i);
        q = io.read(); r.finalJoints = q;
        [x,d] = rdkdc_ik.select(q,target,c);
        if isempty(x)
            r.status = d.status; r.failure = d; r = abort(r,io); return
        end
        moved = strcmp(d.status,'step');
        if moved
            io.move(x,c.dt); r.commands = r.commands+1;
            io.wait(c.dt);
            q = io.read(); r.finalJoints = q;
        end
        s = rdkdc_ik.state(q,target,c);
        s.joints = q; s.waypoint = i; s.target = target;
        s.commanded = moved; s.requestedJoints = x; s.branch = d.branch;
        s.jointSpeed = d.jointSpeed;
        if strcmp(s.status,'ok')
            if s.positionErrorM>c.positionTolerance || s.angleErrorRad>c.angleTolerance ...
                    || norm(q-x,inf)>c.jointTolerance
                s.status = 'tracking_error';
            else
                s.status = 'reached';
            end
        end
        if i==1, r.history=s; else, r.history(i)=s; end
        if ~strcmp(s.status,'reached')
            r.status = s.status; r.failure = s; r = abort(r,io); return
        end
        r.waypointsReached = i;
    end
    r.success = true; r.status = 'reached';
catch err
    r.status = 'exception'; r.exception = [err.identifier ' ' err.message];
    r = abort(r,io);
end
end

function r = abort(r,io)
try
    io.stop();
catch err
    r.stopException = [err.identifier ' ' err.message];
end
end
