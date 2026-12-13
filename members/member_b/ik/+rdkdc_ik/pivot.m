function [X,info] = pivot(poses,RtoolTip)
%PIVOT Estimate mounted tip translation from multiple touches of one point.
% poses(:,:,k) = base_link <- tool0. Orientation is supplied independently.
% A single fixed point cannot identify the tool's orientation.
validateattributes(poses,{'double'},{'real','finite','3d','nrows',4,'ncols',4});
validateattributes(RtoolTip,{'double'},{'real','finite','size',[3 3]});
X = [RtoolTip zeros(3,1);0 0 0 1]; rdkdc_ik.pose(X);
n = size(poses,3);
assert(n>=3,'rdkdc_ik:Pivot','Need at least three diverse orientations.');
A = zeros(3*n,6); b = zeros(3*n,1);
for k = 1:n
    T = poses(:,:,k); rdkdc_ik.pose(T);
    rows = (3*k-2):(3*k);
    A(rows,:) = [T(1:3,1:3) -eye(3)]; b(rows) = -T(1:3,4);
end
s = svd(A);
assert(s(end)>1e-6*s(1),'rdkdc_ik:Pivot','Insufficient orientation diversity.');
z = A\b; X(1:3,4) = z(1:3);
err = vecnorm(reshape(A*z-b,3,[]));
info = struct('fixedPointM',z(4:6),'rmsM',sqrt(mean(err.^2)),...
    'maxM',max(err),'condition',s(1)/s(end),'residualsM',err);
end
