function p = plan(q,G,c)
% Check the whole path with IK before moving
% check settings
rdkdc_ik.pose(c.tool);
bound = [2;2;1;2;2;2]*pi;
assert(isequal(size(c.jointLimits),[6 2]) && all(c.jointLimits(:,1)<c.jointLimits(:,2)) && ...
    all(c.jointLimits(:,1)>=-bound & c.jointLimits(:,2)<=bound), ...
    'rdkdc_ik:Limits','Invalid joint limits.');
assert(isequal(size(c.maxSpeed),[6 1]) && all(c.maxSpeed>0 & c.maxSpeed<=.25), ...
    'rdkdc_ik:Speed','maxSpeed must be in (0, 0.25] rad/s.');
assert(c.dt>0 && c.maxStep>0 && c.maxStep<pi && c.sampleStep>0 && c.sampleStep<=c.maxStep && ...
    c.wristSinMin>0 && c.wristSinMin<1 && numel(c.radii)==7 && all(c.radii>=0), ...
    'rdkdc_ik:Bounds','Invalid planner bounds.');
assert(isfield(c,'segmentSafe') && isa(c.segmentSafe,'function_handle') && ...
    isfield(c,'solver') && isa(c.solver,'function_handle'), ...
    'rdkdc_ik:Callbacks','Invalid solver or safety callback.');
assert(isa(G,'double') && isreal(G) && all(isfinite(G(:))) && ~isempty(G) && ...
    size(G,1)==4 && size(G,2)==4 && ndims(G)<=3, ...
    'rdkdc_ik:Targets','Expected 4-by-4-by-N.');

n = size(G,3);
p = struct('success',false,'status','not_started','joints',[], ...
    'branch',[],'failedIndex',0,'failure',struct([]));
Q = zeros(6,n);
idx = zeros(1,n);
% solve every waypoint
for i = 1:n
    [q,d] = rdkdc_ik.select(q,G(:,:,i),c);
    if isempty(q)
        p.status = d.status;
        p.failedIndex = i;
        p.failure = d;
        return
    end
    Q(:,i) = q;
    idx(i) = d.branch;
end
p.joints = Q;
p.branch = idx;
p.success = true;
p.status = 'planned';
end
