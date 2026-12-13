function q = jointOrder(names,positions)
%JOINTORDER Reorder a parsed JointState by name, allowing extra joints.
names = string(names(:));
validateattributes(positions,{'double'},{'finite','real','vector','numel',numel(names)});
want = ["shoulder_pan_joint";"shoulder_lift_joint";"elbow_joint"; ...
    "wrist_1_joint";"wrist_2_joint";"wrist_3_joint"];
[ok,ix] = ismember(want,names);
assert(all(ok) && numel(unique(names))==numel(names),...
    'rdkdc_ik:JointNames','Missing or duplicated joint names.');
q = reshape(positions(ix),6,1);
end
