function [X,info] = pivot(G,R)
% Pen tip calibration: fixed tip, several orientations, least squares
validateattributes(G,{'double'},{'real','finite','3d','nrows',4,'ncols',4});
validateattributes(R,{'double'},{'real','finite','size',[3 3]});
X = [R zeros(3,1);0 0 0 1];
rdkdc_ik.pose(X);
n = size(G,3);
assert(n>=3,'rdkdc_ik:Pivot','Need at least three diverse orientations.');

A = zeros(3*n,6);
b = zeros(3*n,1);
for k = 1:n
    T = G(:,:,k);
    rdkdc_ik.pose(T);
    ix = 3*k-2:3*k;
    A(ix,:) = [T(1:3,1:3) -eye(3)];
    b(ix) = -T(1:3,4);
end
s = svd(A);
assert(s(end)>1e-6*s(1),'rdkdc_ik:Pivot','Insufficient orientation diversity.');
z = A\b;
X(1:3,4) = z(1:3);
e = vecnorm(reshape(A*z-b,3,[]));
info = struct('fixedPointM',z(4:6),'rmsM',sqrt(mean(e.^2)), ...
    'maxM',max(e),'condition',s(1)/s(end),'residualsM',e);
end
