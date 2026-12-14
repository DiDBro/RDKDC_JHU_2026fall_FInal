function T = ur5FwdKin(q)
% UR5 forward kinematics, base_link -> tool0
T = rdkdc_ik.model(q);
end
