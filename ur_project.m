function result = ur_project(mode, opt)
%UR_PROJECT Main UR5 push-and-place entry point (EN.530.646 Fall 2026).
%   ur_project                  Interactive selection of control mode ('IK' or 'RR')
%   R = ur_project('IK')        Run RViz / ROS 2 push-and-place with IK control
%   R = ur_project('RR')        Run RViz / ROS 2 push-and-place with RR control
%   R = ur_project(mode, opt)   Override options in rdkdc_int.defaultConfig(opt)
%
% Confirmed project configuration (DEC-011):
%   - Robot:        UR5 (nominal default_kinematics.yaml via @rdkdc_ik.model)
%   - End-Effector: Pen Gripper (default; set opt.usePen=false for bare tool0)
%   - Control:      IK (@rdkdc_ik.follow) or RR (@rdkdc_rr.follow)
%   - Command Mode: Position Mode via bounded rdkdc_int.createRosIo
%   - Speed Limit:  20% of ur5_interface.speed_limit (0.05 rad/s default),
%                   strictly clamped <= 0.25 rad/s
%
% Offline verification (no ROS/RViz/hardware):
%   R = ur_project('IK', struct('offline', true, 'confirmBeforeMove', false));
%   R = ur_project('RR', struct('offline', true, 'confirmBeforeMove', false));
%
% RViz simulation prerequisite (disable Conda so ROS 2 uses Python 3.12):
%   ros2 launch rdkdc ur5_simulation.launch.py
%
% SAFETY NOTICE:
%   Nominal pen length (122.28 mm) and table zMin (0.0 m) are simulation
%   placeholders ONLY. Physical measurements, lab ur5_calibration.yaml check,
%   and Hardware Safety Gate H1 approval are mandatory before physical UR5 use.
%
% Provenance: Member A — Di Xiao (Project Lead & System Integration, TASK-009/010);
% integrates Member B (+rdkdc_ik) and Member C (+rdkdc_rr); AI-generated under
% DEC-009 (session MA-20261213T224411+0800-7a3e91c4).

% --- 1. Mode selection (REQ-CTL-01, REQ-SW-01) ---
if nargin < 1 || isempty(mode)
    raw = strtrim(input('Select control mode — IK or RR [IK]: ', 's'));
    if isempty(raw)
        mode = 'IK';
    else
        mode = upper(raw);
    end
else
    mode = upper(char(mode));
end
assert(ismember(mode, {'IK', 'RR'}), 'ur_project:InvalidMode', ...
    'Control mode must be ''IK'' or ''RR'' (got ''%s'').', mode);

if nargin < 2 || isempty(opt)
    opt = struct();
end

% --- 2. Clean path setup (no genpath; ISS-009) ---
repoRoot = fileparts(mfilename('fullpath'));
intRoot  = fullfile(repoRoot, 'members', 'member_a', 'integration');
addpath(intRoot, '-begin');

wantOffline = isfield(opt, 'offline') && logical(opt.offline);
ifaceDirOpt = '';
if isfield(opt, 'ifaceDir'), ifaceDirOpt = opt.ifaceDir; end
paths = rdkdc_int.setupPaths(repoRoot, ifaceDirOpt, ~wantOffline);

% --- 3. Build validated UR5 configuration (DEC-011) ---
cfg = rdkdc_int.defaultConfig(opt);
if isempty(cfg.resultsDir)
    cfg.resultsDir = fullfile(repoRoot, 'results');
end

fprintf('\n=== RDKDC UR5 Push-and-Place (%s | %s | Position Mode) ===\n', ...
    mode, ternary(cfg.offline, 'OFFLINE MOCK', 'ROS 2 / RViz'));
fprintf('  Robot: %s | Pen Gripper: %s | maxJointSpeed: %.3f rad/s (<= %.2f)\n', ...
    upper(cfg.robotType), ternary(cfg.usePen, 'ON', 'OFF (bare tool0)'), ...
    cfg.maxJointSpeed, cfg.courseSpeedLimit);
if ~cfg.offline && (~cfg.toolMeasured || ~cfg.tableMeasured)
    fprintf('  [NOTICE] Using unmeasured nominal simulation parameters (pen=%.5f m, zMin=%.3f m).\n', ...
        norm(cfg.tool(1:3, 4)), cfg.zMin);
    fprintf('           Do NOT run on physical UR5 without lab measurements & Gate H1.\n');
end

% --- 4. Connect Position-Mode I/O adapter (REQ-SW-02, TASK-010) ---
ur = [];
if cfg.offline
    [io, ~] = rdkdc_int.createMockIo(cfg.qHome, cfg);
else
    ur = ur5_interface();
    pause(1.0);
    io = rdkdc_int.createRosIo(ur, cfg);
end
ioGuard = onCleanup(@() safeCleanup(io));

% --- 5. Move to non-singular team home (REQ-OBJ-05, RB-03) ---
qInit = io.read();
if max(abs(qInit - cfg.qHome)) > cfg.waitSettlePosRad
    fprintf('Moving safely to non-singular team home...\n');
    moveJointsSafe(io, qInit, cfg.qHome, cfg, true);
end

% --- 6. Obtain start pose (1) (REQ-OBJ-02, REQ-SW-03) ---
if strcmpi(cfg.teachMode, 'freedrive')
    assert(~cfg.offline, 'ur_project:FreedriveOffline', ...
        'Freedrive teaching requires a live ROS 2 hardware connection (offline=false).');
    fprintf('\nSwitching to pendant control for manual freedrive teaching (REQ-SW-03)...\n');
    ur.switch_to_pendant_control();
    input('Manually freedrive controlled frame to start pose (1), then press Enter: ', 's');
    qTaught = io.read();
    ur.switch_to_ros_control();
    pause(1.0);
    g1 = rdkdc_ik.model(qTaught) * cfg.tool;
else
    g1 = cfg.startPose;
end

% --- 7. Programmatically compute (end), (2), and SE(3) segments (REQ-OBJ-03/04) ---
plan = rdkdc_int.buildPushPlan(g1, cfg);
fprintf('  Push dir (base_link xy): [%.3f, %.3f]\n', plan.pushDir(1), plan.pushDir(2));
fprintf('  Start (1):   [%.4f, %.4f, %.4f] m\n', plan.g1(1:3, 4));
fprintf('  Push  (end): [%.4f, %.4f, %.4f] m\n', plan.gEnd(1:3, 4));
fprintf('  Target (2):  [%.4f, %.4f, %.4f] m\n', plan.g2(1:3, 4));

% --- 8. RViz scene preview (frames, pen mesh, table/board/cube) ---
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
        input('Inspect push_1/push_end/push_2, /pen_gripper_marker, /push_scene in RViz. Enter to run, Ctrl+C to abort: ', 's');
    end
end

% --- 9. Build unified controller config & full-segment safety callback ---
segSafeCb = @(qFrom, qTo, dt) rdkdc_int.segmentSafe(qFrom, qTo, dt, cfg, false);

if strcmp(mode, 'IK')
    ctrlCfg = struct( ...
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
        'segmentSafe',       segSafeCb);
    runPath = @(targets) rdkdc_ik.follow(targets, ctrlCfg, io);
else
    ctrlCfg = struct( ...
        'model',             @rdkdc_ik.model, ... % single verified UR5 model (DEC-011)
        'tool',              cfg.tool, ...
        'jointLimits',       cfg.jointLimits, ...
        'maxSpeed',          cfg.maxSpeed, ...
        'dt',                cfg.dt, ...
        'gain',              cfg.rrGain, ...
        'maxStep',           cfg.maxStep, ...
        'positionTolerance', cfg.positionTolerance, ...
        'angleTolerance',    cfg.angleTolerance, ...
        'rotationScale',     cfg.rotationScale, ...
        'damping',           cfg.rrDamping, ...
        'sigmaStop',         cfg.sigmaStop, ...
        'maxIterations',     cfg.rrMaxIterations, ...
        'segmentSafe',       segSafeCb);
    runPath = @(targets) rdkdc_rr.follow(targets, ctrlCfg, io);
end

% --- 10. Safe joint-space approach: qHome -> above(1) ---
qNow = io.read();
qAbove1 = solveSafeApproachIK(plan.gAbove1, qNow, cfg);
fprintf('Moving safely from team home to above(1)...\n');
moveJointsSafe(io, qNow, qAbove1, cfg, false);

% --- 11. Execute push-and-place segments & log REQ-ERR-01 metrics ---
result = struct();
result.mode       = mode;
result.robotType  = cfg.robotType;
result.offline    = cfg.offline;
result.timestamp  = char(datetime('now', 'TimeZone', 'local', 'Format', 'yyyy-MM-dd''T''HH:mm:ssXXX'));
result.provenance = 'Member A integration (ur_project.m + rdkdc_int) with Member B (+rdkdc_ik) & Member C (+rdkdc_rr); AI-assisted under DEC-009.';
result.config     = cfg;
result.plan       = plan;
result.paths      = paths;
result.success    = false;

% Segment A: above(1) -> (1)
fprintf('Running Segment A: above(1) -> (1) (%d waypoints)...\n', size(plan.segA, 3));
result.segA = runPath(plan.segA);
result.err1 = rdkdc_int.computePoseError(io.read(), cfg.tool, plan.g1);
printErrorReport('Start (1)', result.segA, result.err1);

% Segment B: (1) -> (end) -> above(end) -> above(2) -> (2)
if result.segA.success
    fprintf('Running Segment B: push to (end), lift, cross, descend to (2) (%d waypoints)...\n', size(plan.segB, 3));
    result.segB = runPath(plan.segB);
    result.err2 = rdkdc_int.computePoseError(io.read(), cfg.tool, plan.g2);
    printErrorReport('Target (2)', result.segB, result.err2);
    if ~cfg.offline && cfg.showRviz && result.segB.success
        push_scene(c0 + cfg.pushTravel * plan.pushDir, yaw, cfg.cubeWidth, cfg.zMin);
    end
end

% Segment C: (2) -> push back -> lift above(back)
if isfield(result, 'segB') && result.segB.success
    fprintf('Running Segment C: push back & lift (%d waypoints)...\n', size(plan.segC, 3));
    result.segC = runPath(plan.segC);
    result.errBack = rdkdc_int.computePoseError(io.read(), cfg.tool, plan.gAboveBack);
    fprintf('  %-10s status = %-12s (waypoints %d/%d)\n', ...
        'Return', result.segC.status, result.segC.waypointsReached, size(plan.segC, 3));
    if ~cfg.offline && cfg.showRviz && result.segC.success
        push_scene(c0, yaw, cfg.cubeWidth, cfg.zMin);
    end
end

% --- 12. Return safely to team home (REQ-OBJ-05) ---
qAfter = io.read();
fprintf('Returning safely to non-singular team home...\n');
moveJointsSafe(io, qAfter, cfg.qHome, cfg, true);

result.success = result.segA.success && ...
    isfield(result, 'segB') && result.segB.success && ...
    isfield(result, 'segC') && result.segC.success;
result.ioStats = io.stats();

% --- 13. Save results artifact ---
if cfg.saveResults
    if ~exist(cfg.resultsDir, 'dir')
        mkdir(cfg.resultsDir);
    end
    tag = ternary(cfg.offline, 'offline', 'rviz');
    outFile = fullfile(cfg.resultsDir, sprintf('ur_project_%s_%s.mat', lower(mode), tag));
    save(outFile, 'result');
    result.savedFile = outFile;
    fprintf('Saved results to %s\n', outFile);
end

fprintf('=== Finished (%s): success = %d | total io.move = %d | maxAvgSpeed = %.4f rad/s ===\n\n', ...
    mode, result.success, result.ioStats.moves, result.ioStats.maxAvgSpeedRadS);

clear ioGuard rvizFrames;
end


function qBest = solveSafeApproachIK(gTarget, qNow, cfg)
% Choose closest UR5 IK branch for approach pose passing full segmentSafe.
gt = rdkdc_ik.tool0(gTarget, cfg.tool);
Q = rdkdc_ik.inverse(gt, 'ur5');
bestCost = inf;
qBest = [];
for j = 1:8
    x = Q(:, j);
    if any(~isfinite(x)) || any(imag(x) ~= 0)
        continue;
    end
    x = real(x);
    lo = ceil((cfg.jointLimits(:, 1) - x) / (2 * pi));
    hi = floor((cfg.jointLimits(:, 2) - x) / (2 * pi));
    if any(lo > hi)
        continue;
    end
    x = x + 2 * pi * min(hi, max(lo, round((qNow - x) / (2 * pi))));
    Tcheck = rdkdc_ik.model(x);
    if norm(Tcheck(1:3, 4) - gt(1:3, 4)) > cfg.fkPositionTol || ...
       norm(Tcheck(1:3, 1:3) - gt(1:3, 1:3), 'fro') > cfg.fkRotationTol
        continue;
    end
    Tmove = max(2.0, max(abs(x - qNow)) / min(cfg.jointMoveSpeed, cfg.courseSpeedLimit));
    moveCfg = cfg;
    moveCfg.maxSpeed = min(cfg.jointMoveSpeed, cfg.courseSpeedLimit) * ones(6, 1);
    if ~rdkdc_int.segmentSafe(qNow, x, Tmove, moveCfg, false)
        continue;
    end
    cost = norm(x - qNow, 2);
    if cost < bestCost
        bestCost = cost;
        qBest = x;
    end
end
assert(~isempty(qBest), 'ur_project:NoSafeApproach', ...
    'No safe UR5 IK solution found for approach pose above(1).');
end


function moveJointsSafe(io, qFrom, qTo, cfg, allowSingularStart)
% Safe joint-space transition checked by segmentSafe and clamped <= 0.25 rad/s.
vSafe = min(cfg.jointMoveSpeed, cfg.courseSpeedLimit);
maxDq = max(abs(qTo - qFrom));
if maxDq <= 1e-6
    return;
end
T = max(2.0, maxDq / vSafe);
moveCfg = cfg;
moveCfg.maxSpeed = vSafe * ones(6, 1);
[ok, info] = rdkdc_int.segmentSafe(qFrom, qTo, T, moveCfg, allowSingularStart);
assert(ok, 'ur_project:UnsafeJointMove', ...
    'Blocked joint transition (%s; minClearance=%.4f m, minSigma=%.4f).', ...
    info.reason, info.minClearanceM, info.minSigma);
io.move(qTo, T);
io.wait(T);
end


function printErrorReport(label, segResult, err)
fprintf('  %-10s status = %-12s | d_SO3 = %.3e | d_R3 = %.3e m\n', ...
    label, segResult.status, err.dSO3, err.dR3);
end


function out = ternary(cond, a, b)
if cond, out = a; else, out = b; end
end


function safeCleanup(io)
try
    io.cleanup();
catch
end
end
