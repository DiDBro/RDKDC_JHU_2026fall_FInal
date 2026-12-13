function s = run_member_b_tests()
%RUN_MEMBER_B_TESTS Offline regression. Does not load ROS or robot interfaces.
root=fileparts(mfilename('fullpath'));
old=path; restore=onCleanup(@()path(old));
setup_member_b(); addpath(fullfile(root,'tests'));
out=fullfile(root,'results');
if ~exist(out,'dir'), mkdir(out); end
rng(42); s.version=version;
s.meanAbsJointRad=suppliedTest();
s.model=checkModel();
G=[0 -1 0 .25;-1 0 0 .60;0 0 -1 .22;0 0 0 1];
H=G; H(1:2,4)=[.40;.45];
Q=rdkdc_ik.inverse(G,'ur5'); q=Q(:,3);
s.guardChecks=checkFailures(q,G);
s.selection=checkSelection(G,Q);
s.calibration=checkTool();
c=fixture();
% Course sample frames are tool0 poses. Subdivide the line between samples.
L=repmat(G,1,1,151);
for k=1:151
    L(1:3,4,k)=G(1:3,4)+(k-1)/150*(H(1:3,4)-G(1:3,4));
end
s.samples=runPath(q,L,zeros(1,151),c,fullfile(out,'samples.csv'));
% Entirely synthetic pen offset, spacing, lift, cube size and joint seed.
c.tool(1:3,4)=[.049;0;.12228];
[T,phase]=demoPath(G*c.tool,.13,.03,.08,.002);
s.cycle=runPath(q,T,phase,c,fullfile(out,'cycle.csv'));
assert(norm(T(:,:,1)-T(:,:,end),'fro')<1e-10);
% A second start and an independent rotated/translated fixture.
Qh=rdkdc_ik.inverse(H,'ur5');
c.tool=[0 -1 0 -.01;1 0 0 .012;0 0 1 .105;0 0 0 1];
[Ts,phase]=demoPath(H*c.tool,.13,.03,.08,.002);
s.alternate=runPath(Qh(:,3),Ts,phase,c,fullfile(out,'alternate.csv'));
s.scope='Offline MATLAB feedback fixtures only. No measured tool or real motion.';
disp(s); disp(s.cycle);
fid=fopen(fullfile(out,'summary.json'),'w'); assert(fid>=0);
closefile=onCleanup(@()fclose(fid));
fprintf(fid,'%s\n',jsonencode(s));
fprintf('PASS Member B offline checks\n');
end

function e=suppliedTest()
test_ur5InvKin;
e=errors/n_tests; assert(n_tests==1000 && all(e<1e-8));
end

function b=checkModel()
rng(31); b.maxBodyJacobianError=0; h=1e-6;
for k=1:30
    q=rand(6,1)*2*pi-pi; [T,J]=rdkdc_ik.model(q);
    D=zeros(6);
    for i=1:6
        dq=zeros(6,1); dq(i)=h;
        E=T\((rdkdc_ik.model(q+dq)-rdkdc_ik.model(q-dq))/(2*h));
        D(:,i)=[E(1:3,4);E(3,2);E(1,3);E(2,1)];
    end
    b.maxBodyJacobianError=max(b.maxBodyJacobianError,norm(J-D,'fro'));
end
assert(b.maxBodyJacobianError<1e-7);
names={'elbow_joint','shoulder_lift_joint','shoulder_pan_joint',...
    'wrist_1_joint','wrist_2_joint','wrist_3_joint'};
assert(isequal(rdkdc_ik.jointOrder(names,[3 2 1 4 5 6]),(1:6)'));
mustFail(@()rdkdc_ik.jointOrder(names(1:5),1:5));
mustFail(@()rdkdc_ik.inverse(eye(4),'ur5e'));
end

function b=checkSelection(G,Q)
% A deliberately coarse grid must still detect a missed elbow zero.
c=fixture(); c.dt=60; c.maxStep=3; c.sampleStep=.08;
a=.45*Q(:,1)+.55*Q(:,2);
c.zMin=-2;
[x,d]=rdkdc_ik.select(a,G,c);
assert(~isempty(x) && strcmp(d.reasons{1},'singular_crossing') && d.branch==2);
% A test double gives two almost identical columns in different orders.
% Both pass FK tolerance. The lower-cost column must win even when last.
c=fixture(); a=Q(:,3); a(1)=a(1)-.005;
M=nan(6,8); M(:,1)=Q(:,3); M(1,1)=M(1,1)+1e-8; M(:,8)=Q(:,3);
c.solver=@(~,~)M; [x,d]=rdkdc_ik.select(a,G,c);
ix=find(strcmp(d.reasons,'feasible'));
assert(numel(ix)==2 && d.branch==8 && norm(x-Q(:,3))<1e-12);
b.valid=true; b.feasible=numel(ix); b.branch=d.branch;
end

function b=checkTool()
X=[0 -1 0 .011;1 0 0 -.017;0 0 1 .122;0 0 0 1];
fixed=[.15;.47;.11]; poses=zeros(4,4,10); worst=0;
for k=1:10
    T=rdkdc_ik.model(randn(6,1));
    T(1:3,4)=fixed-T(1:3,1:3)*X(1:3,4);
    poses(:,:,k)=T;
    worst=max(worst,norm(rdkdc_ik.tool0(T*X,X)-T,'fro'));
end
[Y,info]=rdkdc_ik.pivot(poses,X(1:3,1:3));
assert(norm(X-Y,'fro')<1e-12 && info.maxM<1e-12 && worst<1e-12);
mustFail(@()rdkdc_ik.pivot(repmat(eye(4),1,1,4),eye(3)));
b.pivotErrorM=norm(X(1:3,4)-Y(1:3,4)); b.roundTrip=worst;
end

function mustFail(f)
failed=false;
try
    f();
catch
    failed=true;
end
assert(failed);
end

function s=runPath(q,T,phase,c,filename)
robot=Bench(q); robot.drift=1e-6;
r=rdkdc_ik.follow(T,c,robot.callbacks());
assert(r.success,'Path failed at %d: %s %s',r.waypointsReached+1,r.status,r.exception);
h=r.history; n=numel(h); xyz=reshape([h.pose],4,4,n);
Q=[h.joints]; speeds=abs([h.jointSpeed]);
assert(n==size(T,3) && all(all(speeds<=c.maxSpeed+1e-12)));
assert(all([h.clearanceM]>=0) && all([h.sigmaMin]>c.sigmaStop));
s=struct('reached',n,'commands',r.commands,'maxAverageSpeedRadS',max(speeds(:)),...
    'maxPositionM',max([h.positionErrorM]),'maxRotationFro',max([h.rotationErrorFro]),...
    'minClearanceM',min([h.clearanceM]),'minSigma',min([h.sigmaMin]),...
    'startErrors',[h(1).positionErrorM h(1).rotationErrorFro],...
    'endErrors',[h(end).positionErrorM h(end).rotationErrorFro]);
data=[(1:n)' phase' [h.branch]' Q' reshape(T(1:3,4,:),3,n)' ...
    reshape(xyz(1:3,4,:),3,n)' [h.positionErrorM]' [h.rotationErrorFro]' ...
    [h.clearanceM]' [h.sigmaMin]' max(speeds,[],1)'];
names={'i','phase','branch','q1','q2','q3','q4','q5','q6','goalX','goalY','goalZ',...
    'x','y','z','positionM','rotationFro','clearanceM','sigmaMin','avgSpeedRadS'};
writetable(array2table(data,'VariableNames',names),filename);
end
