function R = test_push_sim(mode, opt)
% TEST_PUSH_SIM  push-and-place test in RViz (UR5 sim) with IK or RR control
%   R = test_push_sim('IK')   uses Member B  rdkdc_ik.follow
%   R = test_push_sim('RR')   uses Member C  rdkdc_rr.follow
%   R = test_push_sim(mode, opt) to override any field of opt (see below)
%
% Path (pen tip, base_link):
%   home -> above(1) -> (1) -> push travel to (end) -> lift -> above(2)
%   -> (2) -> push back -> lift -> home
% (1) is the sample/taught start, (end) = (1) + travel*d,
% (2) = (end) + (cube width + gap)*d, d = push direction.
% Prints d_SO3 and d_R3 at (1) and (2), saves push_result_<mode>.mat
% RViz: add Marker /pen_gripper_marker and MarkerArray /push_scene
%
% IK: every waypoint is solved first, then sent as ONE smooth trajectory.
% RR: Member C rdkdc_rr.follow, closed loop on /joint_states.
% teach = true: freedrive the pen tip to (1) on the pendant before Enter
% (no ROS service needed).
%
% Sim:   ros2 launch rdkdc ur5_simulation.launch.py
% Robot: ros2 launch rdkdc ur5_interface.launch.py + External Control running

if nargin < 1 || isempty(mode)
    mode = upper(input('control mode IK or RR [IK]: ', 's'));
    if isempty(mode), mode = 'IK'; end
end
mode = upper(char(mode));

% ---------------- options ----------------
here = fileparts(mfilename('fullpath'));
repo = fileparts(fileparts(fileparts(here)));          % repo root
o.ikRoot   = fullfile(repo, 'members', 'member_b', 'ik');
o.penRoot  = fullfile(repo, 'members', 'member_b', 'pen_gripper');
o.rrRoot   = fullfile(fileparts(repo), 'rr_branch', 'members', 'member_c', 'rr');
o.ifaceDir = fullfile(getenv('HOME'), 'rdkdc_ws', 'src', 'rdkdc', 'ur5e_interface');
o.teach    = false;                % true: teach (1) with freedrive (real robot)
o.usePen   = true;                 % false: control tool0 directly
o.phi      = 0;                    % pen bracket angle about tool0 z (deg)
o.tip      = [-0.049; 0; 0.12228]; % pen tip in bracket frame (m)
% sample start (1): pen pointing down, from handout g_st1 position
o.start    = [0 -1 0 0.25; -1 0 0 0.60; 0 0 -1 0.10; 0 0 0 1];
o.pushDir  = [1; -1] / sqrt(2);    % push direction in base_link xy
o.cubeW    = 0.13;                 % cube width (m)
o.travel   = 0.03;                 % push distance (m)
o.gap      = 0.01;                 % clearance before touching the far side (m)
o.lift     = 0.18;                 % lift above push height, > cube height (m)
o.spacing  = 0.005;                % waypoint spacing (m)
o.vCart    = 0.02;                 % IK Cartesian speed (m/s)
o.vJoint   = 0.15;                 % max joint speed for IK and big moves (rad/s)
o.zMin     = 0.0;                  % table height in base_link (m)
o.showScene = true;                % table, board and cube in RViz (/push_scene)
if nargin >= 2
    f = fieldnames(opt);
    for k = 1:numel(f), o.(f{k}) = opt.(f{k}); end
end

% ---------------- paths ----------------
addpath(o.ifaceDir);
addpath(o.penRoot);
old = pwd; cd(o.ikRoot); setup_member_b; cd(old);
if strcmp(mode, 'RR')
    assert(exist(fullfile(o.rrRoot, '+rdkdc_rr'), 'dir') == 7, ...
        'RR code not found at %s (see README in push_test)', o.rrRoot);
    addpath(o.rrRoot);
end

% ---------------- tool: tool0 -> pen tip ----------------
if o.usePen
    c = cosd(o.phi); s = sind(o.phi);
    X = [c -s 0 0; s c 0 0; 0 0 1 0; 0 0 0 1] * [eye(3) o.tip; 0 0 0 1];
else
    X = eye(4);
end

% ---------------- robot ----------------
ur = ur5_interface();
pause(2);
io.read = @() reshape(ur.get_current_joints(), 6, 1);
io.move = @(q, dt) ur.move_joints(q, dt);
io.wait = @(dt) pause(dt + 0.1);
io.stop = @() ur.move_joints(reshape(ur.get_current_joints(), 6, 1), 0.5);

% ---------------- start (1) ----------------
taught = false;
if o.teach
    % handout: switch to pendant, freedrive, read joints, switch back
    try
        ur.switch_to_pendant_control();
        input('TEACH (1): hold Freedrive, put the pen tip at (1), then press Enter: ', 's');
        q1 = io.read();
        ur.switch_to_ros_control();
        pause(2);
    catch err
        % service not available: do the same by hand on the pendant
        fprintf('switch service failed (%s)\n', err.message);
        disp('  1. pendant: stop External Control, hold Freedrive, put the pen tip at (1)');
        disp('  2. pendant: play External Control again');
        input('  3. press Enter here: ', 's');
    end
    q1 = io.read();
    g1 = rdkdc_ik.model(q1) * X;
    taught = true;
    [~, ~, P1] = rdkdc_ik.model(q1);
    fprintf('taught q = [%s]\n', sprintf('%.2f ', q1));
    fprintf('pen axis z = %.2f (want about -1, pen down)  |sin q3| = %.2f  |sin q5| = %.2f\n', ...
        g1(3, 3), abs(sin(q1(3))), abs(sin(q1(5))));
    assert(abs(sin(q1(5))) > 0.1, ['wrist singular (q5 near 0 or pi). ' ...
        'Teach again: turn the wrist so the pen points DOWN.']);
    assert(abs(sin(q1(3))) > 0.1, 'elbow almost straight. Teach (1) closer to the robot.');
    assert(min(P1(3, :)) > o.zMin + 0.02, 'a joint is below the table margin. Teach again higher.');
    if g1(3, 3) > -0.7
        warning('pen is not pointing down (axis z = %.2f). Better teach again.', g1(3, 3));
    end
else
    g1 = o.start;
end

% ---------------- key poses ----------------
d = [o.pushDir(:) / norm(o.pushDir); 0];
up = [0; 0; o.lift];
gEnd = shift(g1, o.travel * d);
g2 = shift(gEnd, (o.cubeW + o.gap) * d);
gBack = shift(g2, -(o.travel + o.gap) * d);
fprintf('push dir (base_link) = [%.3f %.3f]\n', d(1), d(2));
fprintf('(1)   = [%.3f %.3f %.3f]\n', g1(1:3, 4));
fprintf('(end) = [%.3f %.3f %.3f]\n', gEnd(1:3, 4));
fprintf('(2)   = [%.3f %.3f %.3f]\n', g2(1:3, 4));

% show frames and pen in RViz, wait for a check
f1 = tf_frame('base_link', 'push_1', g1);
fe = tf_frame('base_link', 'push_end', gEnd);
f2 = tf_frame('base_link', 'push_2', g2);
if o.usePen, show_pen_gripper(o.phi); end
yaw = atan2(d(2), d(1));
c0 = g1(1:3, 4) + (o.cubeW / 2) * d;          % cube center, left face at (1)
c0(3) = o.zMin + 0.005 + o.cubeW / 2;          % sits on the white board
if o.showScene, push_scene(c0, yaw, o.cubeW, o.zMin); end
input('Check push_1, push_end, push_2 in RViz. Enter to move, Ctrl+C to stop: ', 's');

% ---------------- controller settings ----------------
lim = repmat([-2*pi 2*pi], 6, 1);
lim(3, :) = [-pi pi];
safe = @(qa, qb, dt) tableSafe(qb, X, o.zMin);
if strcmp(mode, 'IK')
    runPath = @(W) ikTraj(W, X, ur, io, o);
else
    cfg = struct('model', @rdkdc_ik.model, 'tool', X, 'jointLimits', lim, ...
        'maxSpeed', 0.2*ones(6,1), 'dt', 0.2, 'gain', 3, 'maxStep', 0.03, ...
        'positionTolerance', 0.002, 'angleTolerance', 0.01, 'rotationScale', 0.2, ...
        'damping', 1e-4, 'sigmaStop', 1e-3, 'maxIterations', 60, 'segmentSafe', safe);
    runPath = @(targets) rdkdc_rr.follow(targets, cfg, io);
end

% ---------------- go to above (1) ----------------
qHome = reshape(ur.home, 6, 1);
if taught
    disp('lift from (1) and go home');
    r = ikTraj(segment(g1, shift(g1, up), o.spacing), X, ur, io, o);
    assert(r.success, 'lift from the taught pose failed: %s', r.status);
    moveSlow(ur, qHome, o.vJoint);
end
disp('go to above (1)');
qA = bestIK(shift(g1, up), X, io.read(), o.zMin);
moveSlow(ur, qA, o.vJoint);

% ---------------- run the push ----------------
R = struct('mode', mode, 'g1', g1, 'gEnd', gEnd, 'g2', g2, 'tool', X);
% A: above(1) -> (1)
disp('A: down to (1)');
R.segA = runPath(segment(shift(g1, up), g1, o.spacing));
R.err1 = poseError(io.read(), X, g1);
report('(1)', R.segA, R.err1);
% B: push to (end), lift, cross, descend to (2)
wB = cat(3, segment(g1, gEnd, o.spacing), segment(gEnd, shift(gEnd, up), o.spacing), ...
    segment(shift(gEnd, up), shift(g2, up), o.spacing), segment(shift(g2, up), g2, o.spacing));
if R.segA.success
    disp('B: push 3 cm, lift, move over the cube, down to (2)');
    R.segB = runPath(wB);
    R.err2 = poseError(io.read(), X, g2);
    report('(2)', R.segB, R.err2);
    if o.showScene, push_scene(c0 + o.travel * d, yaw, o.cubeW, o.zMin); end
end
% C: push back, lift
if isfield(R, 'segB') && R.segB.success
    disp('C: push back, lift');
    R.segC = runPath(cat(3, segment(g2, gBack, o.spacing), segment(gBack, shift(gBack, up), o.spacing)));
    fprintf('push back: %s\n', R.segC.status);
    if o.showScene && R.segC.success, push_scene(c0, yaw, o.cubeW, o.zMin); end
end

% ---------------- home ----------------
disp('go home');
moveSlow(ur, qHome, o.vJoint);
save(fullfile(here, ['push_result_' mode '.mat']), 'R');
fprintf('saved %s\n', fullfile(here, ['push_result_' mode '.mat']));
end


function g = shift(g, dp)
% translate a pose by dp in base_link
g(1:3, 4) = g(1:3, 4) + dp(:);
end

function W = segment(ga, gb, h)
% dense straight-line waypoints from ga to gb (same orientation), excludes ga
n = max(1, ceil(norm(gb(1:3, 4) - ga(1:3, 4)) / h));
W = zeros(4, 4, n);
for k = 1:n
    W(:, :, k) = gb;
    W(1:3, 4, k) = ga(1:3, 4) + (k / n) * (gb(1:3, 4) - ga(1:3, 4));
end
end

function ok = tableSafe(q, X, zMin)
% every joint origin and the controlled point stay above the table
[T, ~, P] = rdkdc_ik.model(q);
tip = T * X;
ok = all(P(3, :) > zMin + 0.02) && tip(3, 4) > zMin + 0.003;
end

function q = bestIK(g, X, qNow, zMin)
% IK for a pen pose: keep solutions above the table, pick the closest to qNow
gt = g / X;
Q = rdkdc_ik.inverse(gt, 'ur5');
best = inf; q = [];
for j = 1:8
    x = real(Q(:, j));
    x = qNow + atan2(sin(x - qNow), cos(x - qNow));   % nearest equivalent angles
    [T, ~, P] = rdkdc_ik.model(x);
    if norm(T - gt, 'fro') > 1e-6 || any(P(3, :) < zMin + 0.05) || abs(sin(x(5))) < 0.05
        continue
    end
    cost = norm(x - qNow);
    if cost < best, best = cost; q = x; end
end
assert(~isempty(q), 'no safe IK solution for the approach pose');
end

function moveSlow(ur, q, v)
% big joint move at <= v rad/s
q0 = reshape(ur.get_current_joints(), 6, 1);
T = max(4, max(abs(q - q0)) / v);
ur.move_joints(q, T);
pause(T + 1);
end

function r = ikTraj(W, X, ur, io, o)
% IK control: solve every waypoint, pick the branch closest to the last one,
% check table and singularity, then send all points as one trajectory
r = struct('success', false, 'status', '', 'waypointsReached', 0);
n = size(W, 3);
q = io.read();
Q = zeros(6, n); dt = zeros(1, n);
p = rdkdc_ik.model(q) * X; p = p(1:3, 4);
for k = 1:n
    gt = W(:, :, k) / X;
    S = rdkdc_ik.inverse(gt, 'ur5');
    best = inf; qk = [];
    for j = 1:8
        x = real(S(:, j));
        x = q + atan2(sin(x - q), cos(x - q));
        if norm(rdkdc_ik.model(x) - gt, 'fro') > 1e-6 || ~tableSafe(x, X, o.zMin) ...
                || abs(sin(x(5))) < 0.05 || abs(sin(x(3))) < 0.05
            continue
        end
        if max(abs(x - q)) < best, best = max(abs(x - q)); qk = x; end
    end
    if isempty(qk) || best > 0.3
        r.status = sprintf(['no safe IK at waypoint %d of %d (needs pen above table, ' ...
            '|sin q3| and |sin q5| > 0.05, joints above table)'], k, n);
        return
    end
    pk = W(1:3, 4, k);
    dt(k) = max([0.05, norm(pk - p) / o.vCart, best / o.vJoint]);
    Q(:, k) = qk; q = qk; p = pk;
end
ur.move_joints(Q, dt);
pause(sum(dt) + 1);
e = poseError(io.read(), X, W(:, :, n));
r.success = e.dR3 < 0.005;
r.status = 'reached';
if ~r.success, r.status = sprintf('end error %.1f mm', 1000 * e.dR3); end
r.waypointsReached = n;
end

function e = poseError(q, X, gd)
% handout errors: d_SO3 = ||R - Rd||_F, d_R3 = ||r - rd||
g = rdkdc_ik.model(q) * X;
e.dSO3 = sqrt(trace((g(1:3,1:3) - gd(1:3,1:3)) * (g(1:3,1:3) - gd(1:3,1:3))'));
e.dR3 = norm(g(1:3, 4) - gd(1:3, 4));
e.g = g;
end

function report(name, r, e)
fprintf('%-4s status %-10s  d_SO3 = %.3e   d_R3 = %.3e m\n', name, r.status, e.dSO3, e.dR3);
end
