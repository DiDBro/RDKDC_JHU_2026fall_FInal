function e = computePoseError(q, tool, gd)
%COMPUTEPOSEERROR Official REQ-ERR-01 pose error metrics on UR5.
%   e = rdkdc_int.computePoseError(q, tool, gd)
%
% Computes:
%   dSO3 = sqrt(trace((R - Rd) * (R - Rd)'))  [Frobenius norm on SO(3)]
%   dR3  = ||r - rd||_2                       [Euclidean error in meters]
%
% Provenance: Member A (Di Xiao, Project Lead); AI-generated under DEC-009
% (session MA-20261213T224411+0800-7a3e91c4).

validateattributes(q, {'double'}, {'real','finite','size',[6 1]});
rdkdc_ik.pose(tool);
rdkdc_ik.pose(gd);

g = rdkdc_ik.model(q) * tool;
dR = g(1:3, 1:3) - gd(1:3, 1:3);
e = struct();
e.pose = g;
e.dSO3 = sqrt(max(0, trace(dR * dR')));
e.dR3  = norm(g(1:3, 4) - gd(1:3, 4));
end
