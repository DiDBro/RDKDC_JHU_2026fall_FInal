function summary = run_integration_tests()
intRoot  = fileparts(mfilename('fullpath'));
repoRoot = fileparts(fileparts(fileparts(intRoot)));

oldPath = path;
restorePath = onCleanup(@() path(oldPath));
oldDir = pwd;
restoreDir = onCleanup(@() cd(oldDir));

addpath(intRoot, '-begin');
rdkdc_int.setupPaths(repoRoot, '', false);

rng(42);
summary = struct();
summary.matlabVersion = version;
summary.timestamp = char(datetime('now', 'TimeZone', 'local', 'Format', 'yyyy-MM-dd''T''HH:mm:ssXXX'));

maxFk = 0; maxJb = 0;
for k = 1:200
    q = (rand(6, 1) - 0.5) * 2 * pi;
    [T1, J1] = rdkdc_ik.model(q);
    [T2, J2] = rdkdc_rr.kinematicsUR5(q);
    maxFk = max(maxFk, norm(T1 - T2, 'fro'));
    maxJb = max(maxJb, norm(J1 - J2, 'fro'));
end
assert(maxFk < 1e-13 && maxJb < 1e-13, 'UR5 model mismatch between IK and RR.');
summary.modelConsistency = struct('samples', 200, 'maxFkFro', maxFk, 'maxJbFro', maxJb);

cd(fullfile(repoRoot, 'members', 'member_b', 'ik'));
summary.memberB = run_member_b_tests();
assert(summary.memberB.guardChecks >= 23);

cd(fullfile(repoRoot, 'members', 'member_c', 'rr'));
addpath(fullfile(repoRoot, 'members', 'member_c', 'rr', 'tests'));
summary.memberC = run_tests();
assert(summary.memberC.stepLimitsPassed && summary.memberC.failurePathsPassed);

cd(repoRoot);
rdkdc_int.setupPaths(repoRoot, '', false);

cfg = rdkdc_int.defaultConfig(struct('offline', true, 'zMin', 0.05));
qA = cfg.qHome;
qB = qA + [0.02; -0.01; 0.01; 0.01; -0.01; 0.01];

[ok, reason] = rdkdc_int.segmentSafe(qA, qB, 0.5, cfg, false);
assert(islogical(ok) && isscalar(ok) && ok, 'Expected safe move (%s).', reason);

[ok, reason] = rdkdc_int.segmentSafe(qA, qA + [0.2; 0; 0; 0; 0; 0], 0.5, cfg, false);
assert(~ok && strcmp(reason, 'speed_limit'));

qBad = qA; qBad(3) = pi + 0.05;
[ok, reason] = rdkdc_int.segmentSafe(qA, qBad, 50.0, cfg, false);
assert(~ok && strcmp(reason, 'joint_limit'));

qS1 = qA; qS1(5) = -0.2; qS2 = qA; qS2(5) = +0.2;
[ok, reason] = rdkdc_int.segmentSafe(qS1, qS2, 20.0, cfg, false);
assert(~ok && strcmp(reason, 'singular_crossing'));

cfgHigh = cfg; cfgHigh.zMin = 0.40;
[ok, reason] = rdkdc_int.segmentSafe(qA, qB, 1.0, cfgHigh, false);
assert(~ok && strcmp(reason, 'table_clearance'));

qUrHome = [0; -pi/2; 0; -pi/2; 0; 0];
bootCfg = cfg; bootCfg.zMin = 0.0; bootCfg.maxSpeed = 0.12 * ones(6, 1);
Tboot = max(2.0, max(abs(cfg.qHome - qUrHome)) / 0.12);
[ok, reason] = rdkdc_int.segmentSafe(qUrHome, cfg.qHome, Tboot, bootCfg, true);
assert(ok, 'Expected boot recovery to pass (%s).', reason);
summary.segmentSafePassed = true;

baseOpt = struct('offline', true, 'confirmBeforeMove', false, 'saveResults', true, ...
    'mockDriftRad', 1e-6);

rIK = ur_project('IK', baseOpt);
assert(rIK.success && rIK.err1.dR3 < 0.002 && rIK.err1.dSO3 < 0.015);
assert(rIK.err2.dR3 < 0.002 && rIK.err2.dSO3 < 0.015);
assert(rIK.ioStats.maxAvgSpeedRadS <= 0.25 + 1e-12);

rRR = ur_project('RR', baseOpt);
assert(rRR.success && rRR.err1.dR3 < 0.002 && rRR.err1.dSO3 < 0.015);
assert(rRR.err2.dR3 < 0.002 && rRR.err2.dSO3 < 0.015);
assert(rRR.ioStats.maxAvgSpeedRadS <= 0.25 + 1e-12);

zOpt = baseOpt; zOpt.zMin = 0.04; zOpt.saveResults = false;
rIK_z = ur_project('IK', zOpt);
assert(rIK_z.success);

bareOpt = baseOpt; bareOpt.usePen = false; bareOpt.saveResults = false;
bareOpt.startPose = [0 -1 0 0.25; -1 0 0 0.60; 0 0 -1 0.22; 0 0 0 1];
rIK_bare = ur_project('IK', bareOpt);
assert(rIK_bare.success);

summary.urProjectIK = packRun(rIK);
summary.urProjectRR = packRun(rRR);
summary.urProjectIK_zMin04 = packRun(rIK_z);
summary.urProjectIK_bareTool0 = packRun(rIK_bare);

outDir = fullfile(repoRoot, 'results');
if ~exist(outDir, 'dir'), mkdir(outDir); end
fid = fopen(fullfile(outDir, 'integration_test_summary.json'), 'w');
assert(fid >= 0);
cf = onCleanup(@() fclose(fid));
fprintf(fid, '%s\n', jsonencode(summary));
end

function p = packRun(r)
p = struct('success', r.success, ...
    'err1_dR3', r.err1.dR3, 'err1_dSO3', r.err1.dSO3, ...
    'err2_dR3', r.err2.dR3, 'err2_dSO3', r.err2.dSO3, ...
    'moves', r.ioStats.moves, 'maxAvgSpeedRadS', r.ioStats.maxAvgSpeedRadS);
end
