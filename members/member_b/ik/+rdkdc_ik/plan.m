function p = plan(q,targets,c)
%PLAN Preflight all waypoints from a supplied joint state. No I/O.
rdkdc_ik.checkConfig(c);
validateattributes(targets,{'double'},{'real','finite','nonempty','nrows',4,'ncols',4});
assert(ndims(targets)<=3,'rdkdc_ik:Targets','Expected 4-by-4-by-N.');
n = size(targets,3);
for i=1:n, rdkdc_ik.pose(targets(:,:,i)); end
p = struct('success',false,'status','not_started','joints',nan(6,n),...
    'branch',zeros(1,n),'failedIndex',0,'failure',struct([]));
for i=1:n
    [x,d] = rdkdc_ik.select(q,targets(:,:,i),c);
    if isempty(x)
        p.status = d.status; p.failedIndex = i; p.failure = d;
        p.joints = []; p.branch = []; return
    end
    p.joints(:,i) = x; p.branch(i) = d.branch;
    q = x;
end
p.success = true; p.status = 'planned';
end
