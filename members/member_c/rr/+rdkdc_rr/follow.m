function result = follow(targets, cfg, io)
%FOLLOW Follow A-provided Cartesian waypoints through explicit callbacks.
% No ROS implementation is bundled. read() -> q; move(q,dt) submits motion;
% wait(dt) waits for completion; stop() cancels outstanding motion.
% cfg.segmentSafe(qFrom,qTo,dt) must check the entire commanded segment.
% These callbacks must be supplied and reviewed by the integration owner.
if ~isa(targets,'double') || ~isreal(targets) || isempty(targets) || ...
        size(targets,1)~=4 || size(targets,2)~=4 || ndims(targets)>3
    error('rdkdc_rr:Targets','Expected a nonempty 4x4xN waypoint array.');
end
for i = 1:size(targets,3), rdkdc_rr.validatePose(targets(:,:,i)); end
for name = {'read','move','wait','stop'}
    assert(isfield(io,name{1}) && isa(io.(name{1}),'function_handle'),...
        'rdkdc_rr:IO','All four I/O callbacks must be explicitly supplied.');
end
assert(isa(cfg.segmentSafe,'function_handle'),'rdkdc_rr:Safety','Supply segmentSafe callback.');
validateattributes(cfg.maxIterations, {'double'}, {'scalar','integer','positive','finite'});
result = struct('success',false,'status','not_started','waypointsReached',0,...
    'history',struct([]),'finalJoints',nan(6,1),'exception','', 'stopException','');
try
    for i = 1:size(targets,3)
        reached = false;
        % maxIterations bounds commands; final read evaluates the last move.
        for k = 0:cfg.maxIterations
            q = io.read();
            [candidate,d] = rdkdc_rr.step(q,targets(:,:,i),cfg);
            result.finalJoints = q;
            d.waypoint = i; d.iteration = k; d.joints = q;
            if isempty(result.history)
                result.history = d;
            else
                result.history(end+1) = d;
            end
            if strcmp(d.status,'reached')
                reached = true; result.waypointsReached = i; break;
            end
            if ~strcmp(d.status,'step')
                result.status = d.status; result = abort(result,io); return;
            end
            if k==cfg.maxIterations
                result.status = 'iteration_limit'; result = abort(result,io); return;
            end
            safe = cfg.segmentSafe(q,candidate,cfg.dt);
            if ~(islogical(safe) && isscalar(safe) && safe)
                result.status = 'safety_rejected'; result = abort(result,io); return;
            end
            io.move(candidate,cfg.dt);
            io.wait(cfg.dt);
        end
        if ~reached, error('rdkdc_rr:Internal','Unexpected loop termination.'); end
    end
    result.status = 'reached'; result.success = true;
catch err
    result.status = 'exception'; result.exception = [err.identifier ': ' err.message];
    result = abort(result,io);
end
end

function result = abort(result,io)
try
    io.stop();
catch err
    result.stopException = [err.identifier ': ' err.message];
end
end
