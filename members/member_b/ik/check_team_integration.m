function s=check_team_integration(labDir,memberCDir)
%CHECK_TEAM_INTEGRATION Optional regression against the original sibling folders.
root=fileparts(mfilename('fullpath'));
if nargin<1, labDir=fullfile(root,'..','member_b_handoff','lab'); end
if nargin<2, memberCDir=fullfile(root,'..','member_c_handoff'); end
assert(isfile(fullfile(labDir,'urFwdKin.m')) && ...
    isfile(fullfile(memberCDir,'+rdkdc_rr','follow.m')),...
    'Provide the modified Lab folder and Member C package root.');
old=path; restore=onCleanup(@()path(old));
addpath(labDir,memberCDir,fullfile(root,'tests'));
setup_member_b();
rng(42); D=zeros(1000,2);
for k=1:1000
    q=2*pi*rand(6,1)-pi; [T,J]=rdkdc_ik.model(q);
    D(k,:)=[norm(T-urFwdKin(q,'ur5'),'fro'),norm(J-urBodyJacobian(q,'ur5'),'fro')];
end
assert(max(D(:))<1e-10);
s.maxFkFro=max(D(:,1)); s.maxJacobianFro=max(D(:,2));
c=fixture(); c.model=@rdkdc_ik.model; c.gain=1; c.damping=.0001;
c.maxIterations=250; c.tool(1:3,4)=[.049;0;.12228];
G=[0 -1 0 .25;-1 0 0 .60;0 0 -1 .22;0 0 0 1];
Q=ur5InvKin(G); b=Bench(Q(:,3));
targets=repmat(G*c.tool,1,1,3); targets(1,4,2:3)=[.26,.27];
r=rdkdc_rr.follow(targets,c,b.callbacks());
assert(r.success,'RR check failed: %s %s',r.status,r.exception);
s.rrWaypoints=r.waypointsReached; s.rrCommands=b.count;
s.rrLastPositionM=r.history(end).positionErrorM;
s.rrLastRotationFro=r.history(end).rotationErrorFro;
disp(s);
end
