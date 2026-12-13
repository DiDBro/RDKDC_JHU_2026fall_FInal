function Q = inverse(T,type)
%INVERSE Two-input adapter around the supplied UR5-only function.
% Raw columns are untrusted. Use select for constrained selection.
rdkdc_ik.pose(T);
assert((ischar(type) && isrow(type) || isstring(type) && isscalar(type)) ...
    && strcmpi(type,'ur5'),'rdkdc_ik:Model','Only UR5 is supported.');
Q = ur5InvKin(T);
end
