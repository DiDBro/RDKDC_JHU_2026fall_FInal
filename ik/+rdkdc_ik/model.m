function [T,Jb,P] = model(q)
% UR5 forward kinematics (DH), body Jacobian, joint positions
% q: 6x1   T: base_link->tool0   Jb: body Jacobian   P: joint origins
validateattributes(q,{'double'},{'real','finite','size',[6 1]});
% DH table
a = [0 -.425 -.39225 0 0 0];
d = [.089159 0 0 .10915 .09465 .0823];
ca = [0 1 1 0 0 1];
sa = [1 0 0 1 -1 0];
T = diag([-1 -1 1 1]);
Z = zeros(3,6);
O = zeros(3,6);
% chain DH transforms
for k = 1:6
    Z(:,k) = T(1:3,3);
    O(:,k) = T(1:3,4);
    c = cos(q(k));
    s = sin(q(k));
    T = T*[c -s*ca(k)  s*sa(k) a(k)*c; ...
           s  c*ca(k) -c*sa(k) a(k)*s; ...
           0  sa(k)    ca(k)   d(k); 0 0 0 1];
end
% body Jacobian
if nargout>1
    R = T(1:3,1:3);
    p = T(1:3,4);
    Jb = [R'*cross(Z,p-O,1); R'*Z];
    P = [O(:,2:6) p];
end
end
