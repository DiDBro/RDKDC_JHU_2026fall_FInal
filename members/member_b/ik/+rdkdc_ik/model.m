function [T,Jb,points] = model(q)
%MODEL Nominal UR5 (not UR5e). T = base_link <- tool0, metres.
% Optional body Jacobian [v;omega] at tool0, and six DH origins in base.
validateattributes(q,{'double'},{'real','finite','size',[6 1]});
a = [0 -.425 -.39225 0 0 0];
d = [.089159 0 0 .10915 .09465 .0823];
ca = [0 1 1 0 0 1]; sa = [1 0 0 1 -1 0];
T = diag([-1 -1 1 1]); % ROS base_link <- DH base (pi about z)
axesZ = zeros(3,6); origins = zeros(3,6);
for k = 1:6
    axesZ(:,k) = T(1:3,3); origins(:,k) = T(1:3,4);
    c = cos(q(k)); s = sin(q(k));
    T = T*[c -s*ca(k)  s*sa(k) a(k)*c; ...
           s  c*ca(k) -c*sa(k) a(k)*s; ...
           0  sa(k)    ca(k)   d(k); 0 0 0 1];
end
if nargout>1
    R = T(1:3,1:3); p = T(1:3,4);
    Jb = [R'*cross(axesZ,p-origins,1); R'*axesZ];
    points = [origins(:,2:6) p];
end
end
