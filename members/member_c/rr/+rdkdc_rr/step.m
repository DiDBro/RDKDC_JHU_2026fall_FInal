function [qNext, d] = step(q, target, cfg)
%STEP One pure RR update; never communicates with ROS or a robot.
% cfg.model(q) returns [T_base_tool0, Jbody_tool0], in [v;omega].
% cfg.tool is T_tool0_controlledPoint. target is T_base_controlledPoint.
% Required cfg fields are documented in README.txt; limits are explicit.
validateattributes(q, {'double'}, {'real','finite','size',[6 1]});
rdkdc_rr.validatePose(target); rdkdc_rr.validatePose(cfg.tool);
validateattributes(cfg.jointLimits, {'double'}, {'real','finite','size',[6 2]});
if any(cfg.jointLimits(:,1)>=cfg.jointLimits(:,2))
    error('rdkdc_rr:Limits','Joint lower limits must be below upper limits.');
end
validateattributes(cfg.maxSpeed, {'double'}, {'real','finite','positive','size',[6 1]});
positive = {'dt','gain','maxStep','positionTolerance','angleTolerance','rotationScale'};
for k = 1:numel(positive)
    validateattributes(cfg.(positive{k}), {'double'}, {'real','finite','positive','scalar'});
end
nonnegative = {'damping','sigmaStop'};
for k = 1:numel(nonnegative)
    validateattributes(cfg.(nonnegative{k}), {'double'}, {'real','finite','nonnegative','scalar'});
end
qNext = q;
d = struct('status','joint_limit','positionErrorM',NaN,'angleErrorRad',NaN,...
    'rotationErrorFro',NaN,'sigmaMin',NaN,'jointSpeed',zeros(6,1),'pose',nan(4));
if any(q<cfg.jointLimits(:,1) | q>cfg.jointLimits(:,2)), return; end
[T0,J0] = cfg.model(q);
rdkdc_rr.validatePose(T0);
validateattributes(J0, {'double'}, {'real','finite','size',[6 6]});
T = T0*cfg.tool; d.pose = T;
Rt = cfg.tool(1:3,1:3); t = cfg.tool(1:3,4);
W = [0 -t(3) t(2); t(3) 0 -t(1); -t(2) t(1) 0];
J = [Rt' -Rt'*W; zeros(3) Rt']*J0;
E = [T(1:3,1:3)' -T(1:3,1:3)'*T(1:3,4); 0 0 0 1]*target;
xi = rdkdc_rr.logPose(E);
d.positionErrorM = norm(target(1:3,4)-T(1:3,4));
d.angleErrorRad = norm(xi(4:6));
d.rotationErrorFro = norm(target(1:3,1:3)-T(1:3,1:3),'fro');
% Scaling makes the singularity metric's length convention explicit.
scale = diag([1 1 1 cfg.rotationScale cfg.rotationScale cfg.rotationScale]);
A = scale*J; b = scale*xi;
[U,S,V] = svd(A); s = diag(S); d.sigmaMin = min(s);
if d.positionErrorM<=cfg.positionTolerance && d.angleErrorRad<=cfg.angleTolerance
    d.status = 'reached'; return;
end
if d.sigmaMin<=max(cfg.sigmaStop,eps(max(s)))
    d.status = 'singularity'; return;
end
velocity = cfg.gain*V*((s./(s.^2+cfg.damping^2)).*(U'*b));
factor = min([1; cfg.maxSpeed./max(abs(velocity),realmin); ...
    cfg.maxStep/(cfg.dt*max(max(abs(velocity)),realmin))]);
delta = cfg.dt*factor*velocity;
candidate = q+delta;
if any(~isfinite(candidate))
    d.status = 'numerical_failure'; return;
end
if any(candidate<cfg.jointLimits(:,1) | candidate>cfg.jointLimits(:,2))
    d.status = 'joint_limit'; return;
end
qNext = candidate; d.jointSpeed = delta/cfg.dt; d.status = 'step';
end
