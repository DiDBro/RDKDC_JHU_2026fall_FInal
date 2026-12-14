function [ok, reason] = segmentSafe(qFrom, qTo, dt, cfg, allowSingularStart)
% Check one joint move: limits, speed, singularity, table
% ok: true if safe   reason: why not
if nargin < 5 || isempty(allowSingularStart)
    allowSingularStart = false;
end
ok = false;
reason = 'ok';

% valid input
if any(~isfinite(qFrom)) || any(~isfinite(qTo)) || ~isfinite(dt) || dt <= 0
    reason = 'invalid_input';
    return;
end
% joint limits
if any(qFrom < cfg.jointLimits(:, 1) | qFrom > cfg.jointLimits(:, 2)) || ...
   any(qTo   < cfg.jointLimits(:, 1) | qTo   > cfg.jointLimits(:, 2))
    reason = 'joint_limit';
    return;
end

% speed limit
dq = qTo - qFrom;
if any(abs(dq) / dt > min(cfg.maxSpeed(:), 0.25) + 1e-12)
    reason = 'speed_limit';
    return;
end
% no crossing of elbow/wrist singularity
if ~allowSingularStart && any(sin(qFrom([3 5])) .* sin(qTo([3 5])) <= 0)
    reason = 'singular_crossing';
    return;
end

X = cfg.tool;
Rx = X(1:3, 1:3);
tx = X(1:3, 4);
Wx = [0 -tx(3) tx(2); tx(3) 0 -tx(1); -tx(2) tx(1) 0];
AdInvX = [Rx', -Rx' * Wx; zeros(3), Rx'];
Wscale = diag([1 1 1, cfg.rotationScale * [1 1 1]]);

% check points along the move: table and singularity
nSeg = max(1, ceil(max(abs(dq)) / 0.05));
for k = 1:nSeg
    qs = qFrom + (k / nSeg) * dq;
    [T0, J0, P] = rdkdc_ik.model(qs);
    Ttip = T0 * X;
    if min([P(3, 2:end)'; Ttip(3, 4)] - cfg.radii(2:end)) < cfg.zMin
        reason = 'table_clearance';
        return;
    end
    if ~allowSingularStart || k == nSeg
        sv = svd(Wscale * AdInvX * J0);
        if abs(sin(qs(5))) <= cfg.wristSinMin || sv(end) <= cfg.sigmaStop
            reason = 'singularity';
            return;
        end
    end
end

ok = true;
end
