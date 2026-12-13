function summary = run_integration_tests()
%RUN_INTEGRATION_TESTS Comprehensive offline verification for UR5 integration.
%   summary = run_integration_tests()
%
% Strictly offline MATLAB verification (zero ROS/RViz/hardware motion).
% Verifies:
%   1. Path hygiene (setupPaths) & UR5 model agreement (rdkdc_ik.model vs
%      rdkdc_rr.kinematicsUR5 across 200 random joint configurations).
%   2. RB-01 fix (operational zMin = 0.05 m > fixed shoulder O_1 clearance
%      0.0292 m passes when moving links & pen tip are safe; zMin = 0.20 m fails).
%   3. Member B full regression (run_member_b_tests).
%   4. Member C UR5 full regression (run_tests, including ISS-011 finalJoints fix).
%   5. Member A segmentSafe unit tests (limits, mid-segment table dip, speed > 0.25,
%      singular crossing, scalar logical return).
%   6. Position-Mode mock I/O tests (idempotent idle stop, active hold stop,
%      read timeout, wait timeout).
%   7. End-to-end offline ur_project('IK') and ur_project('RR') runs (Pen Gripper
%      and bare tool0), logging REQ-ERR-01 d_SO3 & d_R3 at (1) and (2).
%
% Provenance: Member A (Di Xiao, Project Lead); AI-generated under DEC-009
% (session MA-20261213T224411+0800-7a3e91c4).

intRoot  = fileparts(mfilename('fullpath'));
repoRoot = fileparts(fileparts(fileparts(intRoot)));

oldPath = path;
restorePath = onCleanup(@() path(oldPath)); %#ok<NASGU>
oldDir = pwd;
restoreDir = onCleanup(@() cd(oldDir)); %#ok<NASGU>

addpath(intRoot, '-begin');
rdkdc_int.setupPaths(repoRoot, '', false);

rng(42);
summary = struct();
summary.matlabVersion = version;
summary.timestamp = char(datetime('now', 'TimeZone', 'local', 'Format', 'yyyy-MM-dd''T''HH:mm:ssXXX'));
summary.scope = 'Offline MATLAB integration verification only; no ROS/RViz/hardware motion.';

% --- 1. UR5 model cross-check: Member B (+rdkdc_ik) vs Member C (+rdkdc_rr) ---
maxFk = 0; maxJb = 0;
for k = 1:200
    q = (rand(6, 1) - 0.5) * 2 * pi;
    [T1, J1] = rdkdc_ik.model(q);
    [T2, J2] = rdkdc_rr.kinematicsUR5(q);
    maxFk = max(maxFk, norm(T1 - T2, 'fro'));
    maxJb = max(maxJb, norm(J1 - J2, 'fro'));
end
assert(maxFk < 1e-13 && maxJb < 1e-13, 'UR5 model mismatch between B and C.');
summary.modelConsistency = struct('samples', 200, 'maxFkFro', maxFk, 'maxJbFro', maxJb);

% --- 2. Member B offline regression (includes RB-01 regression check) ---
cd(fullfile(repoRoot, 'members', 'member_b', 'ik'));
summary.memberB = run_member_b_tests();
assert(summary.memberB.guardChecks >= 23, 'Expected updated Member B guardChecks >= 23.');

% --- 3. Member C UR5 offline regression (includes ISS-011 finalJoints check) ---
cd(fullfile(repoRoot, 'members', 'member_c', 'rr'));
addpath(fullfile(repoRoot, 'members', 'member_c', 'rr', 'tests'));
summary.memberC = run_tests();
assert(summary.memberC.stepLimitsPassed && summary.memberC.failurePathsPassed);

% Re-assert clean path hygiene after member suites
cd(repoRoot);
rdkdc_int.setupPaths(repoRoot, '', false);

% --- 4. Member A segmentSafe unit tests ---
cfg = rdkdc_int.defaultConfig(struct('offline', true, 'zMin', 0.05));
qA = cfg.qHome;
qB = qA + [0.02; -0.01; 0.01; 0.01; -0.01; 0.01];
% 4a. Safe move with zMin=0.05 (verifies RB-01 decoupling in segmentSafe too)
[ok, info] = rdkdc_int.segmentSafe(qA, qB, 0.5, cfg, false);
assert(islogical(ok) && isscalar(ok) && ok, 'Expected safe move to pass (%s).', info.reason);
% 4b. Speed > cfg.maxSpeed / 0.25 rad/s rejected
[ok, info] = rdkdc_int.segmentSafe(qA, qA + [0.2; 0; 0; 0; 0; 0], 0.5, cfg, false);
assert(~ok && strcmp(info.reason, 'speed_limit'));
% 4c. Elbow > pi rejected
qBad = qA; qBad(3) = pi + 0.05;
[ok, info] = rdkdc_int.segmentSafe(qA, qBad, 50.0, cfg, false);
assert(~ok && strcmp(info.reason, 'joint_limit'));
% 4d. Singular crossing rejected (q5: -0.2 -> +0.2 crosses 0)
qS1 = qA; qS1(5) = -0.2; qS2 = qA; qS2(5) = +0.2;
[ok, info] = rdkdc_int.segmentSafe(qS1, qS2, 20.0, cfg, false);
assert(~ok && strcmp(info.reason, 'singular_crossing'));
% 4e. High table rejects moving links/pen
cfgHigh = cfg; cfgHigh.zMin = 0.40;
[ok, info] = rdkdc_int.segmentSafe(qA, qB, 1.0, cfgHigh, false);
assert(~ok && strcmp(info.reason, 'table_clearance'));
% 4f. Boot recovery from singular ur5_interface.home into non-singular qHome
qUrHome = [0; -pi/2; 0; -pi/2; 0; 0];
bootCfg = cfg; bootCfg.zMin = 0.0; bootCfg.maxSpeed = 0.12 * ones(6, 1);
Tboot = max(2.0, max(abs(cfg.qHome - qUrHome)) / 0.12);
[ok, info] = rdkdc_int.segmentSafe(qUrHome, cfg.qHome, Tboot, bootCfg, true);
assert(ok, 'Expected boot recovery from ur5_interface.home to qHome to pass (%s).', info.reason);
summary.segmentSafePassed = true;

% --- 5. Position-Mode mock I/O tests (idempotent stop, active stop, timeouts) ---
[io, h] = rdkdc_int.createMockIo(cfg.qHome, cfg);
io.stop(); % idle stop (RB-07)
assert(h.stats().idleStops == 1 && h.stats().activeStops == 0);
h.set('stall', true);
io.move(cfg.qHome + [0.01; 0; 0; 0; 0; 0], 0.5);
io.stop(); % active hold stop
assert(h.stats().activeStops == 1 && ~h.stats().inMotion);
h.set('failReadTimeout', true);
mustFail(@() io.read(), 'rdkdc_int:ReadTimeout');
h.set('failReadTimeout', false);
h.set('failWaitTimeout', true);
mustFail(@() io.wait(0.2), 'rdkdc_int:WaitTimeout');
summary.mockIoPassed = true;

% --- 6. End-to-end offline ur_project runs with default UR5 config (IK & RR) ---
baseOpt = struct('offline', true, 'confirmBeforeMove', false, 'saveResults', true, ...
    'mockDriftRad', 1e-6);

rIK = ur_project('IK', baseOpt);
assert(rIK.success, 'Offline ur_project(''IK'') failed.');
assert(rIK.err1.dR3 < 0.002 && rIK.err1.dSO3 < 0.015);
assert(rIK.err2.dR3 < 0.002 && rIK.err2.dSO3 < 0.015);
assert(rIK.ioStats.maxAvgSpeedRadS <= 0.25 + 1e-12);

rRR = ur_project('RR', baseOpt);
assert(rRR.success, 'Offline ur_project(''RR'') failed.');
assert(rRR.err1.dR3 < 0.002 && rRR.err1.dSO3 < 0.015);
assert(rRR.err2.dR3 < 0.002 && rRR.err2.dSO3 < 0.015);
assert(rRR.ioStats.maxAvgSpeedRadS <= 0.25 + 1e-12);

% --- 7. Operational non-zero zMin (0.04 m > 0.0292 m RB-01 ceiling) end-to-end ---
zOpt = baseOpt;
zOpt.zMin = 0.04;
zOpt.saveResults = false;
rIK_z = ur_project('IK', zOpt);
assert(rIK_z.success, 'Offline ur_project(''IK'') failed with operational zMin=0.04 m.');

% --- 8. Bare tool0 mode check (REQ-OBJ-06) ---
bareOpt = baseOpt;
bareOpt.usePen = false;
bareOpt.startPose = [0 -1 0 0.25; -1 0 0 0.60; 0 0 -1 0.22; 0 0 0 1]; % gst1
bareOpt.saveResults = false;
rIK_bare = ur_project('IK', bareOpt);
assert(rIK_bare.success, 'Offline ur_project(''IK'') bare tool0 failed.');

summary.urProjectIK = packRun(rIK);
summary.urProjectRR = packRun(rRR);
summary.urProjectIK_zMin04 = packRun(rIK_z);
summary.urProjectIK_bareTool0 = packRun(rIK_bare);

outDir = fullfile(repoRoot, 'results');
if ~exist(outDir, 'dir'), mkdir(outDir); end
fid = fopen(fullfile(outDir, 'integration_test_summary.json'), 'w');
assert(fid >= 0);
cf = onCleanup(@() fclose(fid)); %#ok<NASGU>
fprintf(fid, '%s\n', jsonencode(summary));

fprintf('\n=== PASS ALL UR5 INTEGRATION OFFLINE TESTS ===\n');
fprintf('  IK (Pen): (1) d_R3=%.3e m, d_SO3=%.3e | (2) d_R3=%.3e m, d_SO3=%.3e | moves=%d\n', ...
    rIK.err1.dR3, rIK.err1.dSO3, rIK.err2.dR3, rIK.err2.dSO3, rIK.ioStats.moves);
fprintf('  RR (Pen): (1) d_R3=%.3e m, d_SO3=%.3e | (2) d_R3=%.3e m, d_SO3=%.3e | moves=%d\n', ...
    rRR.err1.dR3, rRR.err1.dSO3, rRR.err2.dR3, rRR.err2.dSO3, rRR.ioStats.moves);
end

function p = packRun(r)
p = struct('success', r.success, ...
    'err1_dR3', r.err1.dR3, 'err1_dSO3', r.err1.dSO3, ...
    'err2_dR3', r.err2.dR3, 'err2_dSO3', r.err2.dSO3, ...
    'moves', r.ioStats.moves, 'maxAvgSpeedRadS', r.ioStats.maxAvgSpeedRadS);
end

function mustFail(fn, expectedId)
threw = false;
try
    fn();
catch err
    threw = strcmp(err.identifier, expectedId);
end
assert(threw, 'Expected error %s was not thrown.', expectedId);
end
