function Q = inverse(T,robot)
% UR5 inverse kinematics, 8 solutions (course ur5InvKin)
assert((ischar(robot) && isrow(robot) || isstring(robot) && isscalar(robot)) ...
    && strcmpi(robot,'ur5'),'rdkdc_ik:Model','Only UR5 is supported.');
Q = ur5InvKin(T);
end
