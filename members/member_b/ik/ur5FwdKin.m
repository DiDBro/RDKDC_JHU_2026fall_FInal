function T = ur5FwdKin(q)
% Compatibility entry point for the unmodified test_ur5InvKin script.
T = rdkdc_ik.model(q);
end
