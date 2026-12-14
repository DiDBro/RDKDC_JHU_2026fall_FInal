function Q = inverse(T,robot)
assert((ischar(robot) && isrow(robot) || isstring(robot) && isscalar(robot)) ...
    && strcmpi(robot,'ur5'),'rdkdc_ik:Model','Only UR5 is supported.');
Q = ur5InvKin(T);
end
