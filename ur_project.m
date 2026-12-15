function result = ur_project(mode, opt)
% UR5 push-and-place using IK or resolved-rate control
% mode: 'IKtraj' (or 'IK'), 'IKstep', 'RR'   opt: settings   result: errors

% choose control mode
if nargin < 1 || isempty(mode)
    mode = input('Choose IKtraj, IKstep or RR [IKtraj]: ', 's');
end

mode = upper(strtrim(char(mode)));

if isempty(mode) || strcmp(mode, 'IK')
    mode = 'IKTRAJ';
end

if ~ismember(mode, {'IKTRAJ', 'IKSTEP', 'RR'})
    error('ur_project:InvalidMode', 'Choose IKtraj, IKstep or RR.');
end

% settings and paths
if nargin < 2 || isempty(opt)
    opt = struct();
end

repoRoot = fileparts(mfilename('fullpath'));
addpath(fullfile(repoRoot, 'core'), '-begin');

wantOffline = isfield(opt, 'offline') && logical(opt.offline);
ifaceDirOpt = '';
if isfield(opt, 'ifaceDir'), ifaceDirOpt = opt.ifaceDir; end
rdkdc_int.setupPaths(repoRoot, ifaceDirOpt, ~wantOffline);

cfg = rdkdc_int.defaultConfig(opt);
if isempty(cfg.resultsDir)
    cfg.resultsDir = fullfile(repoRoot, 'results');
end

% robot connection (real/sim) or offline mock
ur = [];
if cfg.offline
    io = rdkdc_int.createMockIo(cfg.qHome, cfg);
else
    ur = ur5_interface();
    pause(1.0);
    io = rdkdc_int.createRosIo(ur, cfg);
end

% start from home
qInit = io.read();
if max(abs(qInit - cfg.qHome)) > 1e-3
    rdkdc_int.moveJointsSafe(io, qInit, cfg.qHome, cfg, true);
end

% teach start (1) with freedrive, or use sample start
if strcmpi(cfg.teachMode, 'freedrive')
    assert(~cfg.offline, 'ur_project:FreedriveOffline', ...
        'Freedrive requires a live ROS 2 connection.');
    ur.switch_to_pendant_control();
    % give control back to ROS even if Ctrl+C is pressed here
    backToRos = onCleanup(@() ur.switch_to_ros_control());
    input('Move robot to start pose (1) in freedrive, then press Enter: ', 's');
    qTaught = io.read();
    clear backToRos
    pause(1.0);
    g1 = rdkdc_ik.model(qTaught) * cfg.tool;
    fprintf('pen axis z = %.2f, sin(q5) = %.2f\n', g1(3, 3), sin(qTaught(5)));
    assert(abs(sin(qTaught(5))) > 0.1, 'Wrist singular, teach again with the pen down');
else
    g1 = cfg.startPose;
end

% plan (1) -> (end) -> (2) path
if strcmp(mode, 'RR')
    % RR: fewer waypoints, faster joints
    cfg.waypointSpacing = cfg.rrSpacing;
end
plan = rdkdc_int.buildPushPlan(g1, cfg);
fprintf('Start (1): [%.4f, %.4f, %.4f] | Push (end): [%.4f, %.4f, %.4f] | Target (2): [%.4f, %.4f, %.4f]\n', ...
    plan.g1(1:3, 4), plan.gEnd(1:3, 4), plan.g2(1:3, 4));

% show frames, pen and scene in RViz
rvizFrames = {};
if ~cfg.offline && cfg.showRviz
    rvizFrames{1} = tf_frame('base_link', 'push_1',   plan.g1);
    rvizFrames{2} = tf_frame('base_link', 'push_end', plan.gEnd);
    rvizFrames{3} = tf_frame('base_link', 'push_2',   plan.g2);
    if cfg.usePen
        show_pen_gripper(cfg.phiDeg);
    end
    yaw = atan2(plan.pushDir(2), plan.pushDir(1));
    c0 = plan.g1(1:3, 4) + (cfg.cubeWidth / 2) * plan.pushDir;
    c0(3) = cfg.zMin + 0.005 + cfg.cubeWidth / 2;
    push_scene(c0, yaw, cfg.cubeWidth, cfg.zMin);
    if cfg.confirmBeforeMove
        input('Press Enter to run, Ctrl+C to abort: ', 's');
    end
end

% IK settings
ikCfg = struct( ...
    'solver',            @rdkdc_ik.inverse, ...
    'tool',              cfg.tool, ...
    'jointLimits',       cfg.jointLimits, ...
    'maxSpeed',          cfg.maxSpeed, ...
    'dt',                cfg.dt, ...
    'maxStep',           cfg.maxStep, ...
    'sampleStep',        cfg.sampleStep, ...
    'positionTolerance', cfg.positionTolerance, ...
    'angleTolerance',    cfg.angleTolerance, ...
    'jointTolerance',    cfg.jointTolerance, ...
    'rotationScale',     cfg.rotationScale, ...
    'sigmaStop',         cfg.sigmaStop, ...
    'wristSinMin',       cfg.wristSinMin, ...
    'fkPositionTol',     cfg.fkPositionTol, ...
    'fkRotationTol',     cfg.fkRotationTol, ...
    'zMin',              cfg.zMin, ...
    'radii',             cfg.radii, ...
    'segmentSafe',       @(~, ~, ~) true);

% pick controller
if strcmp(mode, 'IKTRAJ')
    runPath = @(targets) ikTrajectory(targets, cfg, io, ur);
elseif strcmp(mode, 'IKSTEP')
    runPath = @(targets) rdkdc_ik.follow(targets, ikCfg, io);
else
    rrSafe = cfg;
    rrSafe.maxSpeed = min(cfg.rrSpeed, 0.25) * ones(6, 1);
    rrCfg = struct( ...
        'model',             @rdkdc_ik.model, ...
        'tool',              cfg.tool, ...
        'jointLimits',       cfg.jointLimits, ...
        'maxSpeed',          rrSafe.maxSpeed, ...
        'dt',                cfg.dt, ...
        'gain',              cfg.rrGain, ...
        'maxStep',           cfg.maxStep, ...
        'positionTolerance', cfg.positionTolerance, ...
        'angleTolerance',    cfg.angleTolerance, ...
        'rotationScale',     cfg.rotationScale, ...
        'damping',           cfg.rrDamping, ...
        'sigmaStop',         cfg.sigmaStop, ...
        'maxIterations',     cfg.rrMaxIterations, ...
        'segmentSafe',       @(qFrom, qTo, dt) rdkdc_int.segmentSafe(qFrom, qTo, dt, rrSafe, false));
    runPath = @(targets) rdkdc_rr.follow(targets, rrCfg, io);
end

% move above (1)
rdkdc_int.moveToPose(io, plan.gAbove1, cfg);

% result struct
result = struct('mode', mode, 'config', cfg, 'plan', plan, 'success', false);
result.timestamp = char(datetime('now', 'TimeZone', 'local', 'Format', 'yyyy-MM-dd''T''HH:mm:ssXXX'));

% A: down to (1), error at start
result.segA = runPath(plan.segA);
result.err1 = rdkdc_int.computePoseError(io.read(), cfg.tool, plan.g1);
fprintf('Start (1):  status=%s | d_SO3=%.3e | d_R3=%.3e m\n', ...
    result.segA.status, result.err1.dSO3, result.err1.dR3);

% B: push, lift, move over cube, down to (2), error at target
if result.segA.success
    result.segB = runPath(plan.segB);
    result.err2 = rdkdc_int.computePoseError(io.read(), cfg.tool, plan.g2);
    fprintf('Target (2): status=%s | d_SO3=%.3e | d_R3=%.3e m\n', ...
        result.segB.status, result.err2.dSO3, result.err2.dR3);
    if ~cfg.offline && cfg.showRviz && result.segB.success
        push_scene(c0 + cfg.pushTravel * plan.pushDir, yaw, cfg.cubeWidth, cfg.zMin);
    end
end

% C: push cube back and lift
if isfield(result, 'segB') && result.segB.success
    result.segC = runPath(plan.segC);
    result.errBack = rdkdc_int.computePoseError(io.read(), cfg.tool, plan.gAboveBack);
    if ~cfg.offline && cfg.showRviz && result.segC.success
        push_scene(c0, yaw, cfg.cubeWidth, cfg.zMin);
    end
end

% back to home, then arm straight up
rdkdc_int.goHome(io, cfg);

result.success = result.segA.success && ...
    isfield(result, 'segB') && result.segB.success && ...
    isfield(result, 'segC') && result.segC.success;
result.ioStats = io.stats();

% save results
if cfg.saveResults
    if ~exist(cfg.resultsDir, 'dir')
        mkdir(cfg.resultsDir);
    end
    tag = 'rviz';
    if cfg.offline, tag = 'offline'; end
    outFile = fullfile(cfg.resultsDir, sprintf('ur_project_%s_%s.mat', lower(mode), tag));
    save(outFile, 'result');
    result.savedFile = outFile;
end

clear rvizFrames;
end


function r = ikTrajectory(G, cfg, io, ur)
% IK path: plan all poses, then send them at once
% G: 4x4xn pen poses   r: success, status
r.success = false;
[Q, t, r.status] = rdkdc_int.ikPlan(G, cfg, io.read());
if ~strcmp(r.status, 'ok')
    return
end
if isempty(ur)
    for k = 1:size(Q, 2)
        io.move(Q(:, k), t(k));
    end
else
    ur.move_joints(Q, t);
    pause(sum(t) + 0.5);
end
e = rdkdc_int.computePoseError(io.read(), cfg.tool, G(:, :, end));
r.success = e.dR3 < 0.005;
r.status = sprintf('end error %.1f mm', 1000 * e.dR3);
end
