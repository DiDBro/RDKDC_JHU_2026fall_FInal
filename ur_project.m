function result = ur_project(mode, opt)
% Main script: UR5 push-and-place with IK or RR control
% mode: 'IKtraj' (= 'IK'), 'IKstep' or 'RR'   opt: optional settings   result: errors and status
% choose control mode
if nargin < 1 || isempty(mode)
    raw = strtrim(input('Select control mode (IKtraj, IKstep or RR) [IKtraj]: ', 's'));
    if isempty(raw)
        mode = 'IKTRAJ';
    else
        mode = upper(raw);
    end
else
    mode = upper(char(mode));
end
if strcmp(mode, 'IK'), mode = 'IKTRAJ'; end
assert(ismember(mode, {'IKTRAJ', 'IKSTEP', 'RR'}), 'ur_project:InvalidMode', ...
    'Control mode must be ''IKtraj'', ''IKstep'' or ''RR''.');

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
    moveJointsSafe(io, qInit, cfg.qHome, cfg, true);
end

% teach start (1) with freedrive, or use sample start
if strcmpi(cfg.teachMode, 'freedrive')
    assert(~cfg.offline, 'ur_project:FreedriveOffline', ...
        'Freedrive requires a live ROS 2 connection.');
    ur.switch_to_pendant_control();
    input('Move robot to start pose (1) in freedrive, then press Enter: ', 's');
    qTaught = io.read();
    ur.switch_to_ros_control();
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
qNow = io.read();
vSafe = min(cfg.jointMoveSpeed, 0.25);
approachCfg = ikCfg;
approachCfg.maxSpeed = vSafe * ones(6, 1);
approachCfg.maxStep = pi - 1e-6;
approachCfg.sampleStep = 0.05;
approachCfg.dt = approachCfg.maxStep / vSafe;
[qAbove1, info] = rdkdc_ik.select(qNow, plan.gAbove1, approachCfg);
assert(~isempty(qAbove1), 'ur_project:NoSafeApproach', ...
    'No safe approach IK solution (%s).', info.status);
moveJointsSafe(io, qNow, qAbove1, cfg, false);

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

% back to home
moveJointsSafe(io, io.read(), cfg.qHome, cfg, true);
% then arm straight up (ur5_interface home), slow joint move away from table
qUp = [0; -pi/2; 0; -pi/2; 0; 0];
qNow = io.read();
T = max(4, max(abs(qUp - qNow)) / cfg.jointMoveSpeed);
io.move(qUp, T);
io.wait(T);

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


function moveJointsSafe(io, qFrom, qTo, cfg, allowSingularStart)
% joint move with safety check
vSafe = min(cfg.jointMoveSpeed, 0.25);
maxDq = max(abs(qTo - qFrom));
if maxDq <= 1e-6
    return;
end
T = max(2.0, maxDq / vSafe);
moveCfg = cfg;
moveCfg.maxSpeed = vSafe * ones(6, 1);
[ok, reason] = rdkdc_int.segmentSafe(qFrom, qTo, T, moveCfg, allowSingularStart);
assert(ok, 'ur_project:UnsafeJointMove', 'Blocked joint transition (%s).', reason);
io.move(qTo, T);
io.wait(T);
end


function r = ikTrajectory(G, cfg, io, ur)
% IK path: solve every pose, pick the closest solution, send all at once
% G: 4x4xn pen poses   r: success, status
q = io.read();
n = size(G, 3);
Q = zeros(6, n);
t = zeros(1, n);
g = rdkdc_ik.model(q) * cfg.tool;
p = g(1:3, 4);
r.success = false;
for k = 1:n
    th = real(ur5InvKin(G(:, :, k) / cfg.tool));
    th = th - 2*pi*round((th - q) / (2*pi));
    d = max(abs(th - q));
    for j = 1:8
        if ~(norm(rdkdc_ik.model(th(:, j)) * cfg.tool - G(:, :, k)) < 1e-6)
            d(j) = inf;
        end
    end
    [dmin, j] = min(d);
    if isinf(dmin)
        r.status = sprintf('no IK at waypoint %d', k);
        return
    end
    t(k) = max([0.05, norm(G(1:3, 4, k) - p) / cfg.ikCartSpeed, dmin / cfg.maxJointSpeed]);
    [ok, why] = rdkdc_int.segmentSafe(q, th(:, j), t(k), cfg, false);
    if ~ok
        r.status = sprintf('%s at waypoint %d', why, k);
        return
    end
    q = th(:, j);
    p = G(1:3, 4, k);
    Q(:, k) = q;
end
if isempty(ur)
    for k = 1:n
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
