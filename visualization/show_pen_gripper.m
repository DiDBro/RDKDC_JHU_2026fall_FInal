function show_pen_gripper(phi_deg)
% Show pen gripper mesh and pen_tip frame in RViz
% phi_deg: bracket angle about tool0 z
if nargin < 1
    phi_deg = 0;
end
phi = deg2rad(phi_deg);

g_mount = [cos(phi) -sin(phi) 0 0;
           sin(phi)  cos(phi) 0 0;
           0         0        1 0;
           0         0        0 1];

% pen tip in bracket frame (m)
g_tip = [eye(3) [-0.049; 0; 0.12228]; 0 0 0 1];

% tf frames
mountFrame = tf_frame('tool0', 'pen_mount', g_mount);
tipFrame = tf_frame('pen_mount', 'pen_tip', g_tip);

here = fileparts(mfilename('fullpath'));
% mesh marker
node = tf_frame.get_node_handle();
pub = ros2publisher(node, '/pen_gripper_marker', 'visualization_msgs/Marker');
msg = ros2message(pub);
msg.header.frame_id = 'pen_mount';
msg.ns = 'pen_gripper';
msg.id = int32(0);
msg.type = int32(10);
msg.action = int32(0);
msg.pose.orientation.w = 1;
msg.scale.x = 1; msg.scale.y = 1; msg.scale.z = 1;
msg.color.r = single(0.9); msg.color.g = single(0.85);
msg.color.b = single(0.7); msg.color.a = single(1);
msg.frame_locked = true;
msg.mesh_resource = ['file://' fullfile(here, 'pen_gripper_tool0.stl')];

% republish every 1 s
t = timerfindall('Tag', 'pen_gripper');
if ~isempty(t)
    stop(t); delete(t);
end
t = timer('Tag', 'pen_gripper', 'ExecutionMode', 'fixedRate', 'Period', 1, ...
          'TimerFcn', @(~, ~) send(pub, msg));
start(t);

t.UserData = {mountFrame, tipFrame, pub};
end
