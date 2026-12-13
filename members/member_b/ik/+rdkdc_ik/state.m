function d = state(q,target,c)
%STATE Pose, joint and geometry checks at one actual or candidate state.
validateattributes(q,{'double'},{'real','finite','size',[6 1]});
[T,J,P] = rdkdc_ik.model(q);
X = c.tool; T = T*X;
R = X(1:3,1:3); t = X(1:3,4);
W = [0 -t(3) t(2); t(3) 0 -t(1); -t(2) t(1) 0];
Jtip = [R' -R'*W; zeros(3) R']*J;
sv = svd(diag([1 1 1 c.rotationScale*[1 1 1]])*Jtip);
f = norm(T(1:3,1:3)-target(1:3,1:3),'fro');
% For rotations ||R1-R2||_F = 2*sqrt(2)*sin(angle/2).
d = struct('status','ok','pose',T,'positionErrorM',norm(T(1:3,4)-target(1:3,4)),...
    'rotationErrorFro',f,'angleErrorRad',2*asin(min(1,f/sqrt(8))),...
    'sigmaMin',sv(end),'clearanceM',min([P(3,:)';T(3,4)]-c.radii)-c.zMin);
if any(q<c.jointLimits(:,1) | q>c.jointLimits(:,2))
    d.status = 'joint_limit';
elseif d.clearanceM<0
    d.status = 'table';
elseif abs(sin(q(5)))<=c.wristSinMin || d.sigmaMin<=c.sigmaStop
    d.status = 'singularity';
end
end
