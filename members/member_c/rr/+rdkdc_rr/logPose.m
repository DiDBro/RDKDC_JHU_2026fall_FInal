function xi = logPose(T)
%LOGPOSE Principal SE(3) logarithm as [v; omega], including rotation angle.
rdkdc_rr.validatePose(T);
R = T(1:3,1:3); p = T(1:3,4);
a = [R(3,2)-R(2,3); R(1,3)-R(3,1); R(2,1)-R(1,2)]/2;
c = max(-1,min(1,(trace(R)-1)/2));
theta = atan2(norm(a),c);
if theta < 1e-7
    w = a;
elseif pi-theta < 1e-5
    % The symmetric part retains the axis when sin(theta) vanishes.
    B = ((R+R')/2-c*eye(3))/(1-c);
    [~,k] = max(diag(B)); axis = B(:,k)/norm(B(:,k));
    if dot(axis,a)<0, axis = -axis; end
    w = theta*axis;
else
    w = theta*a/norm(a);
end
W = [0 -w(3) w(2); w(3) 0 -w(1); -w(2) w(1) 0];
if theta < 1e-3
    A = 1/2-theta^2/24+theta^4/720;
    B = 1/6-theta^2/120+theta^4/5040;
else
    A = 2*(sin(theta/2)/theta)^2;
    B = (theta-sin(theta))/theta^3;
end
xi = [(eye(3)+A*W+B*W*W)\p; w];
end
