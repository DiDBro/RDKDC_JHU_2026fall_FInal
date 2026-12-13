function validatePose(T)
%VALIDATEPOSE Reject invalid transforms rather than silently projecting them.
validateattributes(T, {'double'}, {'real','finite','size',[4 4]});
R = T(1:3,1:3);
if norm(T(4,:)-[0 0 0 1],inf)>1e-9 || ...
        norm(R'*R-eye(3),'fro')>1e-7 || abs(det(R)-1)>1e-7
    error('rdkdc_rr:InvalidPose','Expected an SE(3) transform.');
end
end
