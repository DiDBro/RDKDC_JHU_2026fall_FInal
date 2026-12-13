function [T, Jb] = kinematicsUR5(q)
%KINEMATICSUR5 Nominal UR5 geometry, tool0 in base_link; SI units.
% Joint order matches ur5_interface. Body twist order is [v; omega].
% This baseline preserves the supplied Lab-3 frame/zero convention; it is
% NOT a calibration or a claim of alignment with the instructor's IK.
validateattributes(q, {'double'}, {'real','finite','size',[6 1]});
L = [0.089159 0.425 0.39225 0.10915 0.09465 0.0823];
w = [0 0 1; 0 1 0; 0 1 0; 0 1 0; 0 0 -1; 0 1 0]';
p = [0 0 0; 0 0 L(1); L(2) 0 L(1); L(2)+L(3) 0 L(1); ...
    L(2)+L(3) L(4) L(1); L(2)+L(3) L(4) L(1)-L(5)]';
M = [-1 0 0 L(2)+L(3); 0 0 1 L(4)+L(6); ...
     0 1 0 L(1)-L(5); 0 0 0 1];
S = [-cross(w,p,1); w];
T = eye(4); Js = zeros(6);
for i = 1:6
    R = T(1:3,1:3); t = T(1:3,4);
    Js(:,i) = [R skew(t)*R; zeros(3) R]*S(:,i);
    T = T*expm([skew(S(4:6,i)) S(1:3,i); zeros(1,4)]*q(i));
end
T = T*M;
R = T(1:3,1:3); t = T(1:3,4);
Jb = [R' -R'*skew(t); zeros(3) R']*Js;
end

function W = skew(w)
W = [0 -w(3) w(2); w(3) 0 -w(1); -w(2) w(1) 0];
end
