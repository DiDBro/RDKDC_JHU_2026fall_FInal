function d = state(q,Gd,c)
% Pen pose error, singularity and table clearance at q
[T,J,P] = rdkdc_ik.model(q);
X = c.tool;
G = T*X;
R = X(1:3,1:3);
t = X(1:3,4);
W = [0 -t(3) t(2); t(3) 0 -t(1); -t(2) t(1) 0];
Jt = [R' -R'*W; zeros(3) R']*J;
Jt(4:6,:) = c.rotationScale*Jt(4:6,:);
sv = svd(Jt);

% errors to target
ep = norm(G(1:3,4)-Gd(1:3,4));
eR = norm(G(1:3,1:3)-Gd(1:3,1:3),'fro');
clearanceM = min([P(3,2:end)'; G(3,4)] - c.radii(2:end)) - c.zMin;
d = struct('status','ok','pose',G,'positionErrorM',ep,'rotationErrorFro',eR, ...
    'angleErrorRad',2*asin(min(1,eR/sqrt(8))),'sigmaMin',sv(end), ...
    'clearanceM',clearanceM);

% status
if any(q<c.jointLimits(:,1) | q>c.jointLimits(:,2))
    d.status = 'joint_limit';
elseif d.clearanceM<0
    d.status = 'table';
elseif abs(sin(q(5)))<=c.wristSinMin || d.sigmaMin<=c.sigmaStop
    d.status = 'singularity';
end
end
