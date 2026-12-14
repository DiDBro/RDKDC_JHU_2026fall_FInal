function pose(T)
% Check T is a valid SE(3) transform
validateattributes(T,{'double'},{'real','finite','size',[4 4]});
R = T(1:3,1:3);
assert(norm(T(4,:)-[0 0 0 1],inf)<1e-10 && ...
    norm(R'*R-eye(3),'fro')<1e-8 && abs(det(R)-1)<1e-8, ...
    'rdkdc_ik:Pose','Expected a rigid transform in SE(3).');
end
