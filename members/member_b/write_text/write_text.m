function R = write_text(txt, opt)
% WRITE_TEXT  extra task: write letters on the white board with the pen (IK control)
%   R = write_text()            writes 'JHU'
%   R = write_text('HUJ', opt)  any word made of the letters in font() below
%
% Steps:
%   1. teach: freedrive the pen tip onto the board, pen vertical (pointing down)
%      this point is the bottom-left corner of the first letter
%   2. preview: the planned strokes are drawn in RViz (/write_path, MarkerArray)
%   3. Enter: lift -> home -> write each stroke (pen down, draw, pen up) -> home
% Every waypoint is solved with ur5InvKin first (whole path checked before
% moving), then each stroke is sent as one smooth trajectory.
%
% Robot: ros2 launch rdkdc ur5_interface.launch.py (+ control program running)
% Sim:   ros2 launch rdkdc ur5_simulation.launch.py, use opt.teach = false

if nargin < 1 || isempty(txt), txt = 'JHU'; end
txt = upper(char(txt));

% ---------------- options ----------------
here = fileparts(mfilename('fullpath'));
repo = fileparts(fileparts(fileparts(here)));
o.ikRoot   = fullfile(repo, 'members', 'member_b', 'ik');
o.penRoot  = fullfile(repo, 'members', 'member_b', 'pen_gripper');
o.ifaceDir = fullfile(getenv('HOME'), 'rdkdc_ws', 'src', 'rdkdc', 'ur5e_interface');
o.teach    = true;                 % false: use o.start (simulation)
o.start    = [0 -1 0 0.35; -1 0 0 0.45; 0 0 -1 0.01; 0 0 0 1];  % pen down
o.phi      = 0;                    % pen bracket angle about tool0 z (deg)
o.tip      = [-0.049; 0; 0.12228]; % pen tip in bracket frame (m)
o.height   = 0.05;                 % letter height (m)
o.press    = 0.0;                  % push the pen this much below the taught point (m)
o.penUp    = 0.02;                 % pen-up height between strokes (m)
o.textDir  = [];                   % writing direction in base_link xy, [] = auto
o.spacing  = 0.002;                % waypoint spacing (m)
o.vCart    = 0.02;                 % pen speed (m/s)
o.vJoint   = 0.15;                 % max joint speed (rad/s)
o.showPath = true;                 % draw the planned strokes in RViz
if nargin >= 2
    f = fieldnames(opt);
    for k = 1:numel(f), o.(f{k}) = opt.(f{k}); end
end

% ---------------- paths and tool ----------------
addpath(o.ifaceDir);
addpath(o.penRoot);
old = pwd; cd(o.ikRoot); setup_member_b; cd(old);
c = cosd(o.phi); s = sind(o.phi);
X = [c -s 0 0; s c 0 0; 0 0 1 0; 0 0 0 1] * [eye(3) o.tip; 0 0 0 1];

% ---------------- robot ----------------
ur = ur5_interface();
pause(2);
io.read = @() reshape(ur.get_current_joints(), 6, 1);

% ---------------- teach the start point ----------------
if o.teach
    try
        ur.switch_to_pendant_control();
        input('TEACH: freedrive the pen tip onto the board (pen DOWN), then press Enter: ', 's');
        q0 = io.read();
        ur.switch_to_ros_control();
        pause(2);
    catch err
        fprintf('switch service failed (%s)\n', err.message);
        disp('  1. pendant: stop the program, hold Freedrive, put the pen tip on the board');
        disp('  2. pendant: play the program again');
        input('  3. press Enter here: ', 's');
    end
    q0 = io.read();
    g0 = rdkdc_ik.model(q0) * X;
    fprintf('taught q = [%s]\n', sprintf('%.2f ', q0));
    fprintf('pen axis z = %.2f (want about -1)  |sin q5| = %.2f\n', g0(3, 3), abs(sin(q0(5))));
    assert(g0(3, 3) < -0.9, 'pen is not vertical. Teach again with the pen pointing down.');
    assert(abs(sin(q0(5))) > 0.1, 'wrist singular. Teach again: turn the wrist.');
else
    g0 = o.start;
    q0 = [];
end

% ---------------- writing frame ----------------
p0 = g0(1:3, 4);
if isempty(o.textDir)
    % reader stands on the far side, facing the robot
    r = p0(1:2) / norm(p0(1:2));
    o.textDir = [-r(2); r(1)];
end
ex = [o.textDir(:) / norm(o.textDir); 0];        % along the text
ey = [-ex(2); ex(1); 0];                          % letter up
zMin = p0(3) - o.press - 0.01;                    % pen tip may not go lower

% strokes in base_link, each 3 x n, pen tip at board height
S = {};
cursor = 0;
for ch = txt
    if ch == ' ', cursor = cursor + 0.6; continue, end
    L = font(ch);
    for k = 1:numel(L)
        uv = L{k};
        P = p0 + o.height * (ex * (uv(1, :) + cursor) + ey * uv(2, :));
        P(3, :) = p0(3) - o.press;
        S{end + 1} = densify(P, o.spacing); %#ok<AGROW>
    end
    cursor = cursor + 0.85;
end
fprintf('writing "%s": %d strokes, %.1f cm wide, %.1f cm high\n', txt, numel(S), ...
    100 * o.height * (cursor - 0.25), 100 * o.height);

% pose list: pen-up above start, down, draw, up
Rpen = g0(1:3, 1:3);
up = [0; 0; o.penUp];
W = cell(size(S));
for k = 1:numel(S)
    P = [S{k}(:, 1) + up, S{k}, S{k}(:, end) + up];
    W{k} = densifyPoses(P, Rpen, o.spacing);
end

% ---------------- preview ----------------
if o.showPath
    showPath(S);
    f0 = tf_frame('base_link', 'write_start', g0);
end
if isempty(q0), q0 = io.read(); end

% check the whole path with IK before moving
qA = bestIK(poseAt(Rpen, S{1}(:, 1) + up), X, reshape(ur.home, 6, 1), zMin);
Q = cell(size(W)); T = cell(size(W));
q = qA;
for k = 1:numel(W)
    [Q{k}, T{k}, msg] = ikSolve(W{k}, X, q, zMin, o);
    assert(isempty(msg), 'stroke %d: %s', k, msg);
    q = Q{k}(:, end);
end
fprintf('IK ok for all %d strokes, about %.0f s of writing\n', numel(W), sum(cellfun(@sum, T)));
input('Check /write_path in RViz. Enter to move, Ctrl+C to stop: ', 's');

% ---------------- move ----------------
if o.teach
    disp('lift from the board');
    [Ql, Tl, msg] = ikSolve(densifyPoses([p0, p0 + up + [0; 0; 0.03]], Rpen, o.spacing), X, q0, zMin, o);
    assert(isempty(msg), 'lift: %s', msg);
    send(ur, Ql, Tl);
end
disp('go home');
moveSlow(ur, reshape(ur.home, 6, 1), o.vJoint);
disp('go above the first stroke');
moveSlow(ur, qA, o.vJoint);

R = struct('text', txt, 'g0', g0, 'strokes', {S}, 'err', zeros(1, numel(W)));
for k = 1:numel(W)
    fprintf('stroke %d of %d\n', k, numel(W));
    % small joint move to the planned start of this stroke (pen up)
    qNow = io.read();
    if max(abs(Q{k}(:, 1) - qNow)) > 1e-3
        Tm = max(0.5, max(abs(Q{k}(:, 1) - qNow)) / o.vJoint);
        ur.move_joints(Q{k}(:, 1), Tm); pause(Tm + 0.5);
    end
    send(ur, Q{k}(:, 2:end), T{k}(2:end));
    g = rdkdc_ik.model(io.read()) * X;
    R.err(k) = norm(g(1:3, 4) - W{k}(1:3, 4, end));
end
fprintf('end-of-stroke position error: max %.2f mm\n', 1000 * max(R.err));

disp('go home');
moveSlow(ur, reshape(ur.home, 6, 1), o.vJoint);
save(fullfile(here, 'write_result.mat'), 'R');
end


% ================= letters =================
function L = font(ch)
% strokes of one letter, unit height, width 0.6, (u right, v up)
a = @(cx, cy, r, t0, t1) [cx + r * cosd(linspace(t0, t1, 19)); cy + r * sind(linspace(t0, t1, 19))];
switch ch
    case 'J'
        L = {[0.15 0.6; 1 1], [[0.45; 1], a(0.225, 0.3, 0.225, 0, -180)]};
    case 'H'
        L = {[0 0; 1 0], [0.6 0.6; 1 0], [0 0.6; 0.5 0.5]};
    case 'U'
        L = {[[0; 1], a(0.3, 0.3, 0.3, 180, 360), [0.6; 1]]};
    case 'L'
        L = {[0 0 0.6; 1 0 0]};
    case 'T'
        L = {[0 0.6; 1 1], [0.3 0.3; 1 0]};
    case 'E'
        L = {[0.6 0 0 0.6; 1 1 0 0], [0 0.45; 0.5 0.5]};
    case 'F'
        L = {[0.6 0 0; 1 1 0], [0 0.45; 0.5 0.5]};
    case 'I'
        L = {[0.3 0.3; 1 0]};
    otherwise
        error('letter %s is not in the font (J H U L T E F I)', ch);
end
end


% ================= helpers =================
function P = densify(P, h)
% points every h along a polyline
out = P(:, 1);
for i = 2:size(P, 2)
    n = max(1, ceil(norm(P(:, i) - P(:, i - 1)) / h));
    t = (1:n) / n;
    out = [out, P(:, i - 1) + (P(:, i) - P(:, i - 1)) * t]; %#ok<AGROW>
end
P = out;
end

function W = densifyPoses(P, Rpen, h)
P = densify(P, h);
W = zeros(4, 4, size(P, 2));
for i = 1:size(P, 2), W(:, :, i) = poseAt(Rpen, P(:, i)); end
end

function g = poseAt(R, p)
g = [R p(:); 0 0 0 1];
end

function ok = tableSafe(q, X, zMin)
[T, ~, P] = rdkdc_ik.model(q);
tip = T * X;
ok = all(P(3, :) > zMin + 0.02) && tip(3, 4) > zMin + 0.003;
end

function [Q, dt, msg] = ikSolve(W, X, q, zMin, o)
% IK for every pose, branch closest to the previous one, table and singularity checked
n = size(W, 3); Q = zeros(6, n); dt = zeros(1, n); msg = '';
p = rdkdc_ik.model(q) * X; p = p(1:3, 4);
for k = 1:n
    gt = W(:, :, k) / X;
    Sol = rdkdc_ik.inverse(gt, 'ur5');
    best = inf; qk = [];
    for j = 1:8
        x = real(Sol(:, j));
        x = q + atan2(sin(x - q), cos(x - q));
        if norm(rdkdc_ik.model(x) - gt, 'fro') > 1e-6 || ~tableSafe(x, X, zMin) ...
                || abs(sin(x(5))) < 0.05 || abs(sin(x(3))) < 0.05
            continue
        end
        if max(abs(x - q)) < best, best = max(abs(x - q)); qk = x; end
    end
    if isempty(qk) || best > 0.3
        msg = sprintf('no safe IK at waypoint %d of %d', k, n); return
    end
    pk = W(1:3, 4, k);
    dt(k) = max([0.05, norm(pk - p) / o.vCart, best / o.vJoint]);
    Q(:, k) = qk; q = qk; p = pk;
end
end

function send(ur, Q, dt)
if isempty(Q), return, end
ur.move_joints(Q, dt);
pause(sum(dt) + 1);
end

function q = bestIK(g, X, qNow, zMin)
gt = g / X;
Sol = rdkdc_ik.inverse(gt, 'ur5');
best = inf; q = [];
for j = 1:8
    x = real(Sol(:, j));
    x = qNow + atan2(sin(x - qNow), cos(x - qNow));
    [T, ~, P] = rdkdc_ik.model(x);
    if norm(T - gt, 'fro') > 1e-6 || any(P(3, :) < zMin + 0.05) || abs(sin(x(5))) < 0.05
        continue
    end
    if norm(x - qNow) < best, best = norm(x - qNow); q = x; end
end
assert(~isempty(q), 'no safe IK solution above the first stroke');
end

function moveSlow(ur, q, v)
q0 = reshape(ur.get_current_joints(), 6, 1);
T = max(4, max(abs(q - q0)) / v);
ur.move_joints(q, T);
pause(T + 1);
end

function showPath(S)
% planned strokes as red lines in RViz, topic /write_path
persistent pub tmr
if isempty(pub)
    pub = ros2publisher(tf_frame.get_node_handle(), '/write_path', 'visualization_msgs/MarkerArray');
end
msg = ros2message(pub);
for k = 1:numel(S)
    m = ros2message('visualization_msgs/Marker');
    m.header.frame_id = 'base_link';
    m.ns = 'write_path'; m.id = int32(k);
    m.type = int32(4); m.action = int32(0);          % LINE_STRIP, ADD
    m.pose.orientation.w = 1;
    m.scale.x = 0.003;
    m.color.r = single(1); m.color.a = single(1);
    pt = ros2message('geometry_msgs/Point');
    pts = repmat(pt, 1, size(S{k}, 2));
    for i = 1:size(S{k}, 2)
        pts(i).x = S{k}(1, i); pts(i).y = S{k}(2, i); pts(i).z = S{k}(3, i);
    end
    m.points = pts;
    if k == 1, msg.markers = m; else, msg.markers(k) = m; end
end
if ~isempty(tmr) && isvalid(tmr), stop(tmr); delete(tmr); end
tmr = timer('ExecutionMode', 'fixedRate', 'Period', 1, 'TimerFcn', @(~, ~) send(pub, msg));
start(tmr);
send(pub, msg);
end
