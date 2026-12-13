function [next,d] = select(q,target,c)
%SELECT Find a feasible local IK branch for a dense Cartesian waypoint.
% next is empty on failure. Never clamp an IK solution to joint limits.
rdkdc_ik.checkConfig(c);
T0 = rdkdc_ik.tool0(target,c.tool);
d = rdkdc_ik.state(q,target,c);
d.branch = 0; d.cost = inf; d.jointSpeed = zeros(6,1);
d.reasons = repmat({'unchecked'},1,8);
d.residuals = nan(2,8); next = [];
if ~strcmp(d.status,'ok'), return; end
if d.positionErrorM<=c.positionTolerance && d.angleErrorRad<=c.angleTolerance
    d.status = 'reached'; d.cost = 0; next = q; return
end
Q = c.solver(T0,'ur5');
assert(isa(Q,'double') && isequal(size(Q),[6 8]),...
    'rdkdc_ik:Solver','Expected a 6-by-8 double matrix.');
d.status = 'no_solution';
for j = 1:8
    x = Q(:,j);
    if any(~isfinite(x)) || any(imag(x)~=0)
        d.reasons{j} = 'nonreal_or_nonfinite'; continue
    end
    x = real(x);
    % Nearest equivalent revolution inside each joint's legal interval.
    lo = ceil((c.jointLimits(:,1)-x)/(2*pi));
    hi = floor((c.jointLimits(:,2)-x)/(2*pi));
    if any(lo>hi)
        d.reasons{j} = 'joint_limit'; continue
    end
    x = x+2*pi*min(hi,max(lo,round((q-x)/(2*pi))));
    s = rdkdc_ik.state(x,target,c);
    d.residuals(:,j) = [s.positionErrorM;s.rotationErrorFro];
    if ~strcmp(s.status,'ok')
        d.reasons{j} = s.status; continue
    end
    % The supplied IK uses real() internally, including on unreachable inputs.
    if s.positionErrorM>c.fkPositionTol || s.rotationErrorFro>c.fkRotationTol
        d.reasons{j} = 'fk_residual'; continue
    end
    dx = x-q;
    if any(abs(dx)>c.maxStep)
        d.reasons{j} = 'step_limit'; continue
    end
    if any(abs(dx)>c.maxSpeed*c.dt)
        d.reasons{j} = 'speed_limit'; continue
    end
    % An elbow/wrist singularity can fall strictly between two samples.
    % maxStep < pi guarantees at most one sine zero per joint per segment.
    if any(sin(q([3 5])).*sin(x([3 5]))<=0)
        d.reasons{j} = 'singular_crossing'; continue
    end
    if ~strcmp(checkInterior(q,dx,target,c),'ok')
        d.reasons{j} = 'interior_rejected'; continue
    end
    safe = c.segmentSafe(q,x,c.dt);
    if ~(islogical(safe) && isscalar(safe) && safe)
        d.reasons{j} = 'safety_rejected'; continue
    end
    d.reasons{j} = 'feasible';
    cost = norm(dx./(c.maxSpeed*c.dt),2);
    if cost<d.cost
        d.cost = cost; d.branch = j; next = x;
        d.status = 'step'; d.jointSpeed = dx/c.dt;
    end
end
end

function status = checkInterior(q,dx,target,c)
% Linear joint interpolation screen. The external callback must assess
% actual interpolation, all link/fixture geometry and workspace constraints.
n = max(2,ceil(norm(dx,inf)/c.sampleStep));
status = 'ok';
for i = 1:n-1
    s = rdkdc_ik.state(q+(i/n)*dx,target,c);
    if ~strcmp(s.status,'ok'), status = s.status; return; end
end
end
