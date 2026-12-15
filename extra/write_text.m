function result = write_text(txt, opt)
% Extra task: write letters (J, H, U) on the board with the pen, IK control
% txt: word, e.g. 'JHU'   opt: settings like ur_project   result: errors

if nargin < 1 || isempty(txt)
    txt = 'JHU';
end
if nargin < 2
    opt = struct();
end

% settings and paths
repoRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(repoRoot, 'core'), '-begin');
rdkdc_int.setupPaths(repoRoot, '', true);
cfg = rdkdc_int.defaultConfig(opt);

% robot
ur = ur5_interface();
pause(1.0);
io = rdkdc_int.createRosIo(ur, cfg);

% go to home first
rdkdc_int.moveJointsSafe(io, io.read(), cfg.qHome, cfg, true);

% teach the start point with freedrive (pen tip on the board), or use sample start
if strcmpi(cfg.teachMode, 'freedrive')
    ur.switch_to_pendant_control();
    backToRos = onCleanup(@() ur.switch_to_ros_control());
    input('Move the pen tip onto the board (pen down) in freedrive, then press Enter: ', 's');
    qTaught = io.read();
    clear backToRos
    pause(1.0);
    g0 = rdkdc_ik.model(qTaught) * cfg.tool;
    fprintf('pen axis z = %.2f, sin(q5) = %.2f\n', g0(3, 3), sin(qTaught(5)));
    assert(g0(3, 3) < -0.9, 'Pen not vertical, teach again with the pen down');
    assert(abs(sin(qTaught(5))) > 0.1, 'Wrist singular, teach again');
else
    g0 = cfg.writeStart;
end

% letter frame: x along the text, y up the letter, board = taught height
p0 = g0(1:3, 4);
r = p0(1:2) / norm(p0(1:2));
ex = [-r(2); r(1); 0];
ey = [-r(1); -r(2); 0];
cfg.zMin = p0(3) - 0.01;
up = [0; 0; cfg.penUp];

% strokes in base_link
S = {};
for i = 1:length(txt)
    L = letter(upper(txt(i)));
    for k = 1:length(L)
        S{end + 1} = p0 + cfg.letterHeight * (ex * (L{k}(1, :) + 0.85 * (i - 1)) + ey * L{k}(2, :)); %#ok<AGROW>
    end
end

% pen poses: up -> down -> draw -> up, then to the next stroke
R0 = g0(1:3, 1:3);
P = [];
for k = 1:length(S)
    P = [P, S{k}(:, 1) + up, S{k}, S{k}(:, end) + up]; %#ok<AGROW>
end
G = poses(P, R0, 0.002);

% check the whole path with IK before moving
q0 = rdkdc_int.safeIK(G(:, :, 1), cfg, cfg.qHome);
[~, t, status] = rdkdc_int.ikPlan(G, cfg, q0);
assert(strcmp(status, 'ok'), 'Writing path: %s', status);
fprintf('Writing "%s": %d strokes, about %.0f s\n', txt, length(S), sum(t));

% show the letters in RViz and wait
if cfg.showRviz
    showPath(S);
end
if cfg.confirmBeforeMove
    input('Check /write_path in RViz. Press Enter to run, Ctrl+C to abort: ', 's');
end

% lift the pen, move above the first stroke
if strcmpi(cfg.teachMode, 'freedrive')
    [Q, t, status] = rdkdc_int.ikPlan(poses([p0, p0 + up], R0, 0.002), cfg, io.read());
    assert(strcmp(status, 'ok'), 'Lift: %s', status);
    ur.move_joints(Q, t);
    pause(sum(t) + 0.5);
end
rdkdc_int.moveToPose(io, G(:, :, 1), cfg);

% write everything in one trajectory
[Q, t, status] = rdkdc_int.ikPlan(G, cfg, io.read());
assert(strcmp(status, 'ok'), 'Writing path: %s', status);
ur.move_joints(Q, t);
pause(sum(t) + 0.5);
e = rdkdc_int.computePoseError(io.read(), cfg.tool, G(:, :, end));
fprintf('End error: d_SO3=%.3e | d_R3=%.3e m\n', e.dSO3, e.dR3);

% back to home, then arm straight up
rdkdc_int.goHome(io, cfg);
result = struct('text', txt, 'start', g0, 'strokes', {S}, 'err', e);
end


function L = letter(ch)
% strokes of one letter, height 1, width 0.6 (u right, v up)
arc = @(cx, cy, r, a, b) [cx + r * cosd(linspace(a, b, 19)); cy + r * sind(linspace(a, b, 19))];
switch ch
    case 'J'
        L = {[0.15 0.6; 1 1], [[0.45; 1], arc(0.225, 0.3, 0.225, 0, -180)]};
    case 'H'
        L = {[0 0; 1 0], [0.6 0.6; 1 0], [0 0.6; 0.5 0.5]};
    case 'U'
        L = {[[0; 1], arc(0.3, 0.3, 0.3, 180, 360), [0.6; 1]]};
    otherwise
        error('Only J, H and U are defined');
end
end


function G = poses(P, R, h)
% pen poses every h meters along the points P, orientation R
pts = P(:, 1);
for i = 2:size(P, 2)
    n = max(1, ceil(norm(P(:, i) - P(:, i - 1)) / h));
    pts = [pts, P(:, i - 1) + (P(:, i) - P(:, i - 1)) * ((1:n) / n)]; %#ok<AGROW>
end
G = zeros(4, 4, size(pts, 2));
for i = 1:size(pts, 2)
    G(:, :, i) = [R pts(:, i); 0 0 0 1];
end
end


function showPath(S)
% red lines of the letters in RViz, topic /write_path
persistent pub tmr
if isempty(pub)
    pub = ros2publisher(tf_frame.get_node_handle(), '/write_path', 'visualization_msgs/MarkerArray');
end
msg = ros2message(pub);
for k = 1:length(S)
    m = ros2message('visualization_msgs/Marker');
    m.header.frame_id = 'base_link';
    m.id = int32(k);
    m.type = int32(4);
    m.pose.orientation.w = 1;
    m.scale.x = 0.003;
    m.color.r = single(1);
    m.color.a = single(1);
    pts = repmat(ros2message('geometry_msgs/Point'), 1, size(S{k}, 2));
    for i = 1:size(S{k}, 2)
        pts(i).x = S{k}(1, i);
        pts(i).y = S{k}(2, i);
        pts(i).z = S{k}(3, i);
    end
    m.points = pts;
    if k == 1
        msg.markers = m;
    else
        msg.markers(k) = m;
    end
end
if ~isempty(tmr) && isvalid(tmr)
    stop(tmr);
    delete(tmr);
end
tmr = timer('ExecutionMode', 'fixedRate', 'Period', 1, 'TimerFcn', @(~, ~) send(pub, msg));
start(tmr);
send(pub, msg);
end
