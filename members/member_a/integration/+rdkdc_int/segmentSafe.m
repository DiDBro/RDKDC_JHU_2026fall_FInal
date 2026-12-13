function [ok, info] = segmentSafe(qFrom, qTo, dt, cfg, allowSingularStart)
%SEGMENTSAFE Full-segment UR5 + Pen Gripper safety verifier (TASK-010).
%   ok = rdkdc_int.segmentSafe(qFrom, qTo, dt, cfg)
%   [ok, info] = rdkdc_int.segmentSafe(qFrom, qTo, dt, cfg, allowSingularStart)
%
% Verifies across interpolated joint samples on [qFrom, qTo]:
%   1. Finite joint vectors & UR5 joint limits (elbow within [-pi, pi]).
%   2. Average joint speed <= min(cfg.maxSpeed, 0.25 rad/s) (ur5_interface ceiling).
%   3. Moving-link (elbow..tool0, excluding fixed base shoulder O_1 per RB-01),
%      inter-link midpoints, and Pen Gripper tip height >= zMin + radius + margin.
%   4. Singularity margin (|sin(q5)|, weighted sigmaMin) and no elbow/wrist
%      singular crossing along the segment (unless allowSingularStart is true
%      for initial boot recovery into non-singular qHome).
%
% Always returns a scalar logical ok (required by rdkdc_ik & rdkdc_rr).
%
% Provenance: Member A (Di Xiao, Project Lead); AI-generated under DEC-009
% (session MA-20261213T224411+0800-7a3e91c4).

if nargin < 5 || isempty(allowSingularStart)
    allowSingularStart = false;
end

ok = false;
info = struct('reason', 'ok', 'samples', 0, 'minClearanceM', inf, ...
    'minSigma', inf, 'maxAvgSpeedRadS', 0, 'estSplinePeakRadS', 0);

% 1. Input finiteness & timing
if ~(isa(qFrom,'double') && isreal(qFrom) && isequal(size(qFrom),[6 1]) && all(isfinite(qFrom)) && ...
     isa(qTo,'double')   && isreal(qTo)   && isequal(size(qTo),[6 1])   && all(isfinite(qTo)) && ...
     isa(dt,'double')    && isreal(dt)    && isscalar(dt) && isfinite(dt) && dt > 0)
    info.reason = 'invalid_input';
    return;
end

% 2. Endpoint joint limits check (UR5 elbow [-pi, pi], other joints [-2*pi, 2*pi])
if any(qFrom < cfg.jointLimits(:, 1) | qFrom > cfg.jointLimits(:, 2)) || ...
   any(qTo   < cfg.jointLimits(:, 1) | qTo   > cfg.jointLimits(:, 2))
    info.reason = 'joint_limit';
    return;
end

% 3. Speed ceiling (non-override <= 0.25 rad/s)
dq = qTo - qFrom;
avgSpeed = abs(dq) / dt;
info.maxAvgSpeedRadS   = max(avgSpeed);
info.estSplinePeakRadS = 1.5 * info.maxAvgSpeedRadS;
speedCeil = min(cfg.maxSpeed(:), cfg.courseSpeedLimit);
if any(avgSpeed > speedCeil + 1e-12)
    info.reason = 'speed_limit';
    return;
end

% 4. Singularity crossing check along segment
if ~allowSingularStart
    if any(sin(qFrom([3 5])) .* sin(qTo([3 5])) <= 0)
        info.reason = 'singular_crossing';
        return;
    end
end

% 5. Dense interpolation across [qFrom, qTo]
stepRad = cfg.safetySampleStep;
nSeg = max(2, ceil(max(abs(dq)) / stepRad));
info.samples = nSeg + 1;

X = cfg.tool;
Rx = X(1:3, 1:3);
tx = X(1:3, 4);
Wx = [0 -tx(3) tx(2); tx(3) 0 -tx(1); -tx(2) tx(1) 0];
AdInvX = [Rx', -Rx'*Wx; zeros(3), Rx'];
Wscale = diag([1 1 1, cfg.rotationScale*[1 1 1]]);

radiiMoving = cfg.radii(2:6); % elbow, wrist_1, wrist_2, wrist_3, tool0
rTip = cfg.radii(7);
linkThresh = cfg.zMin + radiiMoving + cfg.linkMarginM;
tipThresh  = cfg.zMin + rTip + cfg.tipMarginM;

startIdx = 0;
if allowSingularStart
    startIdx = 1; % skip singular/boot start state when recovering into qHome
end

for k = startIdx:nSeg
    alpha = k / nSeg;
    qs = qFrom + alpha * dq;

    % Joint limits
    if any(qs < cfg.jointLimits(:, 1) | qs > cfg.jointLimits(:, 2))
        info.reason = 'joint_limit';
        return;
    end

    [T0, J0, P] = rdkdc_ik.model(qs);
    Ttip = T0 * X;

    % Moving joint origins (exclude fixed base shoulder P(:,1) per RB-01)
    zMoving = P(3, 2:6)';
    cLinks = zMoving - linkThresh;
    cTip   = Ttip(3, 4) - tipThresh;
    minC   = min([cLinks; cTip]);

    % Optional midpoints of physical links (elbow->wrist1->...->tool0->pen_tip)
    if isfield(cfg, 'checkLinkMidpoint') && cfg.checkLinkMidpoint
        pts = [P(:, 2:6), Ttip(1:3, 4)];
        midsZ = 0.5 * (pts(3, 1:end-1) + pts(3, 2:end))';
        midRadii = max([radiiMoving(1:4); rTip], [radiiMoving(2:5); rTip]);
        cMid = midsZ - (cfg.zMin + midRadii + cfg.tipMarginM);
        minC = min(minC, min(cMid));
    end

    info.minClearanceM = min(info.minClearanceM, minC);
    if minC < 0
        info.reason = 'table_clearance';
        return;
    end

    % Singularity check (skip intermediate samples during boot recovery, check final qTo)
    if ~allowSingularStart || k == nSeg
        Jtip = AdInvX * J0;
        sv = svd(Wscale * Jtip);
        sigmaMin = sv(end);
        info.minSigma = min(info.minSigma, sigmaMin);
        if abs(sin(qs(5))) <= cfg.wristSinMin || abs(sin(qs(3))) <= cfg.elbowSinMin || sigmaMin <= cfg.sigmaStop
            info.reason = 'singularity';
            return;
        end
    end
end

ok = true;
end
