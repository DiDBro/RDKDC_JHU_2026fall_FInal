function T = tool0(Gd,X)
rdkdc_ik.pose(Gd);
R = X(1:3,1:3);
T = Gd*[R' -R'*X(1:3,4); 0 0 0 1];
end
