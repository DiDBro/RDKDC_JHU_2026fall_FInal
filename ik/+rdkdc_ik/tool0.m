function T = tool0(Gd,X)
% Pen pose -> tool0 pose
rdkdc_ik.pose(Gd);
R = X(1:3,1:3);
T = Gd*[R' -R'*X(1:3,4); 0 0 0 1];
end
