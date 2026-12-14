function [qn,d] = select(q,Gd,c)
T0 = rdkdc_ik.tool0(Gd,c.tool);
d = rdkdc_ik.state(q,Gd,c);
qn = [];
d.branch = 0;
d.cost = inf;
d.jointSpeed = zeros(6,1);
d.reasons = repmat({'unchecked'},1,8);
d.residuals = nan(2,8);
if ~strcmp(d.status,'ok'), return; end
if d.positionErrorM<=c.positionTolerance && d.angleErrorRad<=c.angleTolerance
    qn = q;
    d.status = 'reached';
    d.cost = 0;
    return
end

Q = c.solver(T0,'ur5');
assert(isa(Q,'double') && isequal(size(Q),[6 8]), ...
    'rdkdc_ik:Solver','Expected a 6-by-8 double matrix.');
d.status = 'no_solution';
lim = c.jointLimits;
dqMax = c.maxSpeed*c.dt;
for j = 1:8
    x = Q(:,j);
    if any(~isfinite(x)) || any(imag(x)~=0)
        d.reasons{j} = 'nonreal_or_nonfinite';
        continue
    end
    x = real(x);
    lo = ceil((lim(:,1)-x)/(2*pi));
    hi = floor((lim(:,2)-x)/(2*pi));
    if any(lo>hi)
        d.reasons{j} = 'joint_limit';
        continue
    end
    x = x + 2*pi*min(hi,max(lo,round((q-x)/(2*pi))));
    dq = x-q;

    if abs(sin(x(5)))<=c.wristSinMin
        d.reasons{j} = 'singularity';
    elseif any(abs(dq)>c.maxStep)
        d.reasons{j} = 'step_limit';
    elseif any(abs(dq)>dqMax)
        d.reasons{j} = 'speed_limit';
    elseif any(sin(q([3 5])).*sin(x([3 5]))<=0)
        d.reasons{j} = 'singular_crossing';
    else
        s = rdkdc_ik.state(x,Gd,c);
        d.residuals(:,j) = [s.positionErrorM; s.rotationErrorFro];
        if ~strcmp(s.status,'ok')
            d.reasons{j} = s.status;
        elseif s.positionErrorM>c.fkPositionTol || s.rotationErrorFro>c.fkRotationTol
            d.reasons{j} = 'fk_residual';
        elseif ~midOK(q,dq,Gd,c)
            d.reasons{j} = 'interior_rejected';
        else
            ok = c.segmentSafe(q,x,c.dt);
            if ~(islogical(ok) && isscalar(ok) && ok)
                d.reasons{j} = 'safety_rejected';
                continue
            end
            d.reasons{j} = 'feasible';
            cost = norm(dq./dqMax);
            if cost<d.cost
                qn = x;
                d.branch = j;
                d.cost = cost;
                d.status = 'step';
                d.jointSpeed = dq/c.dt;
            end
        end
    end
end
end

function ok = midOK(q,dq,Gd,c)
n = ceil(norm(dq,inf)/c.sampleStep);
ok = true;
for i = 1:n-1
    s = rdkdc_ik.state(q+(i/n)*dq,Gd,c);
    if ~strcmp(s.status,'ok')
        ok = false;
        return
    end
end
end
