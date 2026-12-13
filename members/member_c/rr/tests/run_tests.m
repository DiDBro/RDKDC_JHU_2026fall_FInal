function summary = run_tests()
%RUN_TESTS Offline regression tests. Never creates a ROS node or interface.
root = fileparts(fileparts(mfilename('fullpath')));
addpath(root); addpath(fullfile(root,'tests'));
rng(42);
summary = struct();
h = 1e-6; worst = 0;
for sample = 1:30
    q = (rand(6,1)-0.5)*4;
    [T,J] = rdkdc_rr.kinematicsUR5e(q);
    Jnumeric = zeros(6);
    for j = 1:6
        dq = zeros(6,1); dq(j)=h;
        plus = rdkdc_rr.kinematicsUR5e(q+dq);
        minus = rdkdc_rr.kinematicsUR5e(q-dq);
        bodyDerivative = T\((plus-minus)/(2*h));
        Jnumeric(:,j) = [bodyDerivative(1:3,4); bodyDerivative(3,2);...
            bodyDerivative(1,3); bodyDerivative(2,1)];
    end
    worst = max(worst,norm(J-Jnumeric,'fro'));
end
assert(worst<1e-7,'Jacobian finite-difference test failed.');
summary.jacobianMaxFroError = worst;

% Logarithm reconstruction including small angles and pi rotations.
worst = 0;
for angle = [0 1e-10 1e-6 0.2 2 pi-1e-7 pi]
    for sample = 1:5
        axis = randn(3,1); axis = axis/norm(axis);
        x = [randn(3,1)*0.2; angle*axis]; T = expm(hat(x));
        reconstructed = expm(hat(rdkdc_rr.logPose(T)));
        worst = max(worst,norm(T-reconstructed,'fro'));
    end
end
assert(worst<1e-7,'SE(3) logarithm reconstruction failed.');
summary.logMaxReconstructionError = worst;

cfg = fixture(); q = [0.2;-1.2;1.3;-1.4;-1.1;0.3];
target = rdkdc_rr.kinematicsUR5e(q+[0.03;-0.02;0.02;0.01;0.02;-0.01]);
[qNext,d] = rdkdc_rr.step(q,target,cfg);
assert(strcmp(d.status,'step'));
assert(all(abs(d.jointSpeed)<=cfg.maxSpeed+1e-12));
assert(max(abs(qNext-q))<=cfg.maxStep+1e-12);
summary.stepLimitsPassed = true;

% Verify tool-offset adjoint using an independent logm finite difference.
cfg.tool = expm(hat([0.04;0.02;0.12;0.2;-0.1;0.3]));
Ttool = rdkdc_rr.kinematicsUR5e(q)*cfg.tool;
cfg.damping = 0; cfg.gain = 1; cfg.maxSpeed = ones(6,1)*100;
cfg.maxStep = 10; cfg.positionTolerance = 1e-12; cfg.angleTolerance = 1e-12;
tiny = [1;-2;3;-1;2;1]*1e-5;
target = Ttool*expm(hat(tiny));
[qNext,d] = rdkdc_rr.step(q,target,cfg);
assert(strcmp(d.status,'step'));
deltaPose = logm(Ttool\(rdkdc_rr.kinematicsUR5e(qNext)*cfg.tool));
actual = [deltaPose(1:3,4);deltaPose(3,2);deltaPose(1,3);deltaPose(2,1)];
summary.toolStepError = norm(actual-cfg.dt*tiny);
assert(summary.toolStepError<1e-8,'Tool Jacobian frame mismatch.');

% Multiple nearby Cartesian waypoints, including a non-identity tool.
cfg = fixture(); cfg.tool = expm(hat([0.02;0;0.10;0;0;0.1]));
targets = zeros(4,4,3);
for i = 1:3
    targets(:,:,i) = rdkdc_rr.kinematicsUR5e(q+i*[0.02;-0.01;0.01;0.015;0.01;-0.01])*cfg.tool;
end
robot = MockRobot(q);
result = rdkdc_rr.follow(targets,cfg,robot.callbacks());
assert(result.success && result.waypointsReached==3 && robot.moves>0,...
    ['Mock convergence failed: ' result.status ' ' result.exception]);
summary.mockWaypointCommands = robot.moves;
summary.mockFinalPositionErrorM = result.history(end).positionErrorM;
summary.mockFinalRotationErrorFro = result.history(end).rotationErrorFro;
assert(all([result.history.positionErrorM]>=0));
assert(result.history(end).angleErrorRad<=cfg.angleTolerance);
for k = 1:numel(result.history)
    assert(all(abs(result.history(k).jointSpeed)<=cfg.maxSpeed+1e-12));
end

% Already at target: no command issued.
robot = MockRobot(q); target = rdkdc_rr.kinematicsUR5e(q)*cfg.tool;
result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(result.success && robot.moves==0);

% Singularity, initial/candidate limit violation, safety rejection: no move.
cfg = fixture(); target = rdkdc_rr.kinematicsUR5e(q+0.01);
robot = MockRobot(zeros(6,1));
result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(strcmp(result.status,'singularity') && robot.moves==0 && robot.stops==1);
cfg.jointLimits(1,:) = [0.3 0.4]; robot = MockRobot(q);
result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(strcmp(result.status,'joint_limit') && robot.moves==0);
cfg = fixture(); [candidate,~] = rdkdc_rr.step(q,target,cfg);
[~,j] = max(abs(candidate-q));
if candidate(j)>q(j), cfg.jointLimits(j,2)=(q(j)+candidate(j))/2;
else, cfg.jointLimits(j,1)=(q(j)+candidate(j))/2; end
robot = MockRobot(q); result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(strcmp(result.status,'joint_limit') && robot.moves==0);
cfg = fixture(); cfg.segmentSafe = @(a,b,dt)false;
robot = MockRobot(q); result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(strcmp(result.status,'safety_rejected') && robot.moves==0 && robot.stops==1);
% Reject a truthy numeric safety callback: require an explicit logical result.
cfg.segmentSafe = @(a,b,dt)1;
robot = MockRobot(q); result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(strcmp(result.status,'safety_rejected') && robot.moves==0);

% Stalled feedback and transport failure must return an abort status.
cfg = fixture(); cfg.maxIterations = 3;
robot = MockRobot(q); robot.stall = true;
result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(strcmp(result.status,'iteration_limit') && robot.moves==3 && robot.stops==1);
robot = MockRobot(q); robot.failMove = true; robot.failStop = true;
result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(strcmp(result.status,'exception') && contains(result.exception,'mock:MoveFailure'));
assert(contains(result.stopException,'mock:StopFailure'));

% A nonfinite model is rejected before sending a command.
cfg.model = @invalidModel; robot = MockRobot(q);
result = rdkdc_rr.follow(target,cfg,robot.callbacks());
assert(strcmp(result.status,'exception') && robot.moves==0);
% Reflection is not a rotation.
failed = false;
try, rdkdc_rr.logPose(diag([-1 1 1 1])); catch, failed = true; end
assert(failed);
summary.failurePathsPassed = true;
summary.environment = version;
summary.scope = 'Offline numerical and mock tests only; no ROS/RViz/hardware.';
disp(summary);
fid = fopen(fullfile(root,'test_results.json'),'w');
assert(fid>=0); cleaner = onCleanup(@()fclose(fid)); %#ok<NASGU>
fprintf(fid,'%s\n',jsonencode(summary));
end

function cfg = fixture()
% Synthetic test limits/tuning ONLY: not approved physical-robot settings.
cfg = struct('model',@rdkdc_rr.kinematicsUR5e,'tool',eye(4),...
    'jointLimits',repmat([-2*pi 2*pi],6,1),'maxSpeed',0.15*ones(6,1),...
    'dt',0.1,'gain',2,'maxStep',0.03,'positionTolerance',1e-5,...
    'angleTolerance',1e-4,'rotationScale',0.2,'damping',1e-4,...
    'sigmaStop',1e-6,'maxIterations',400,'segmentSafe',@(a,b,dt)true);
end

function X = hat(x)
w=x(4:6); X=[0 -w(3) w(2) x(1);w(3) 0 -w(1) x(2);...
    -w(2) w(1) 0 x(3);0 0 0 0];
end

function [T,J] = invalidModel(q) %#ok<INUSD>
T=eye(4); J=nan(6);
end
