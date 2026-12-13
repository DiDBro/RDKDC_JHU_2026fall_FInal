function T = tool0(target,X)
%TOOL0 Convert a controlled-point goal to the flange convention of the IK.
% X = tool0 <- controlled point. Identity is explicit for bare tool0.
rdkdc_ik.pose(target); rdkdc_ik.pose(X);
R = X(1:3,1:3);
T = target*[R' -R'*X(1:3,4); 0 0 0 1];
end
