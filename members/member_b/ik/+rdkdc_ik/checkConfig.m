function checkConfig(c)
%CHECKCONFIG No inferred tool offset, clearance, speed, or collision policy.
rdkdc_ik.pose(c.tool);
validateattributes(c.jointLimits,{'double'},{'real','finite','size',[6 2]});
bound = [2;2;1;2;2;2]*pi;
assert(all(c.jointLimits(:,1)<c.jointLimits(:,2)) && ...
    all(c.jointLimits(:,1)>=-bound & c.jointLimits(:,2)<=bound),...
    'rdkdc_ik:Limits','Use ordered limits inside the UR5 planning range.');
validateattributes(c.maxSpeed,{'double'},{'real','finite','size',[6 1],'>',0,'<=',.25});
for key = {'dt','maxStep','positionTolerance','angleTolerance','rotationScale', ...
        'sigmaStop','fkPositionTol','fkRotationTol','wristSinMin','sampleStep','jointTolerance'}
    validateattributes(c.(key{1}),{'double'},{'real','finite','positive','scalar'});
end
assert(c.maxStep<pi && c.wristSinMin<1 && c.sampleStep<=c.maxStep,...
    'rdkdc_ik:Bounds','Check maxStep, sampleStep and wristSinMin.');
validateattributes(c.zMin,{'double'},{'real','finite','scalar'});
validateattributes(c.radii,{'double'},{'real','finite','nonnegative','size',[7 1]});
assert(isa(c.segmentSafe,'function_handle') && isa(c.solver,'function_handle'),...
    'rdkdc_ik:Callbacks','Supply solver and full segment safety callbacks.');
end
