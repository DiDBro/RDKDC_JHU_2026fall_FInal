function n = checkFailures(q,G)
% Selection and fail-closed behavior under controlled faults.
n=0; c=fixture(); goal=G; goal(1,4)=G(1,4)+.001;
[next,d]=rdkdc_ik.select(q,goal,c);
assert(strcmp(d.status,'step') && d.branch>0 && norm(next-q)<.015); n=n+1;
r=Bench(q); out=rdkdc_ik.follow(G,c,r.callbacks());
assert(out.success && r.count==0 && ~out.history.commanded); n=n+1;

% Force a single candidate pool including a non-real column and a NaN.
M=repmat(next,1,8); M(2,1)=NaN; M(4,2)=1i; M(1,3)=Inf;
M(4,4)=M(4,4)+.01; M(5,5)=0;
b=c; b.solver=@(~,~)M;
[chosen,d]=rdkdc_ik.select(q,goal,b);
assert(d.branch==6 && norm(chosen-next)<1e-12);
assert(all(strcmp(d.reasons(1:3),'nonreal_or_nonfinite')) && ...
    strcmp(d.reasons{4},'fk_residual') && strcmp(d.reasons{5},'singularity')); n=n+1;
% Joint 6 crosses pi. A wrapped IK column must produce a small actual move.
a=q; a(6)=pi-.002; z=a; z(6)=pi+.002;
[x,~]=rdkdc_ik.select(a,rdkdc_ik.model(z),c);
assert(norm(x-z)<1e-9 && ~isempty(x)); n=n+1;
b=c; b.jointLimits(6,2)=pi;
[x,~]=rdkdc_ik.select(a,rdkdc_ik.model(z),b); assert(isempty(x)); n=n+1;
% Current below table, candidate below table, and singular current state.
b=c; b.zMin=.1; expectBlocked(q,goal,b,'table'); n=n+1;
b=c; b.tool(3,4)=.12228;
b.zMin=0; b.radii(7)=.097;
low=G*b.tool; low(3,4)=low(3,4)-.001;
out=expectBlocked(q,low,b,'no_solution');
assert(any(strcmp(out.failure.reasons,'table'))); n=n+1;
a=q; a(5)=0; b=c; b.zMin=-2;
expectBlocked(a,goal,b,'singularity'); n=n+1;
a=q; a(3)=pi+.01; expectBlocked(a,goal,c,'joint_limit'); n=n+1;
b=c; b.maxSpeed(:)=1e-5;
out=expectBlocked(q,goal,b,'no_solution');
assert(any(strcmp(out.failure.reasons,'speed_limit'))); n=n+1;
b=c; b.maxStep=.0001; b.sampleStep=.00005;
out=expectBlocked(q,goal,b,'no_solution');
assert(any(strcmp(out.failure.reasons,'step_limit'))); n=n+1;
for reply={false,1,[true true]}
    b=c; b.segmentSafe=@(~,~,~)reply{1};
    out=expectBlocked(q,goal,b,'no_solution');
    assert(any(strcmp(out.failure.reasons,'safety_rejected'))); n=n+1;
end
% Preflight must withhold the entire prefix for an unreachable last point.
far=eye(4); far(1,4)=2;
out=expectBlocked(q,cat(3,goal,far),c,'no_solution');
assert(out.preflight.failedIndex==2 && isempty(out.preflight.joints)); n=n+1;
b=c; b.maxSpeed(1)=.251; expectBlocked(q,goal,b,'exception'); n=n+1;
b=c; b.solver=@(~,~)zeros(8,6); expectBlocked(q,goal,b,'exception'); n=n+1;
b=rmfield(c,'segmentSafe'); expectBlocked(q,goal,b,'exception'); n=n+1;
expectBlocked(q,diag([-1 1 1 1]),c,'exception'); n=n+1;
r=Bench(q); r.stall=true; out=rdkdc_ik.follow(goal,c,r.callbacks());
assert(strcmp(out.status,'tracking_error') && r.count==1 && r.stops==1); n=n+1;
r=Bench(q); r.changeAfterPreflight=true; out=rdkdc_ik.follow(goal,c,r.callbacks());
assert(strcmp(out.status,'joint_limit') && r.count==0 && r.stops==1); n=n+1;
r=Bench(q); r.failWait=true; r.failStop=true;
out=rdkdc_ik.follow(goal,c,r.callbacks());
assert(strcmp(out.status,'exception') && contains(out.exception,'bench:Timeout') && ...
    contains(out.stopException,'bench:Stop') && r.stops==1); n=n+1;
end

function out=expectBlocked(q,T,c,expected)
r=Bench(q); out=rdkdc_ik.follow(T,c,r.callbacks());
assert(strcmp(out.status,expected) && ~out.success && r.count==0 && r.stops==1,...
    'Expected %s, observed %s %s',expected,out.status,out.exception);
end
