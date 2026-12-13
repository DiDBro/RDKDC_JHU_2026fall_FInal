function show_pen_gripper(phi_deg)
% SHOW_PEN_GRIPPER  show the pen gripper mesh and pen_tip frame on tool0 in RViz
% phi_deg: mounting angle of the bracket about tool0 z (deg), default 0
%          0 means the pen sits at -x of tool0
%
% RViz: Add -> By topic -> /pen_gripper_marker (Marker)
% run first: ros2 launch rdkdc ur5_simulation.launch.py

if nargin < 1
    phi_deg = 0;
end
phi = deg2rad(phi_deg);

% tool0 -> pen_mount: rotation of the bracket about tool0 z
g_mount = [cos(phi) -sin(phi) 0 0;
           sin(phi)  cos(phi) 0 0;
           0         0        1 0;
           0         0        0 1];

% pen_mount -> pen_tip, from the STL: 49.0 mm sideways, 122.28 mm along z
g_tip = [eye(3) [-0.049; 0; 0.12228]; 0 0 0 1];

% frames follow tool0 because their parent is tool0
mountFrame = tf_frame('tool0', 'pen_mount', g_mount);
tipFrame = tf_frame('pen_mount', 'pen_tip', g_tip);

% mesh marker, STL already in pen_mount coordinates (meters)
here = fileparts(mfilename('fullpath'));
node = tf_frame.get_node_handle();
pub = ros2publisher(node, '/pen_gripper_marker', 'visualization_msgs/Marker');
msg = ros2message(pub);
msg.header.frame_id = 'pen_mount';
msg.ns = 'pen_gripper';
msg.id = int32(0);
msg.type = int32(10);                 % MESH_RESOURCE
msg.action = int32(0);                % ADD
msg.pose.orientation.w = 1;
msg.scale.x = 1; msg.scale.y = 1; msg.scale.z = 1;
msg.color.r = single(0.9); msg.color.g = single(0.85);
msg.color.b = single(0.7); msg.color.a = single(1);
msg.frame_locked = true;              % move with tool0
msg.mesh_resource = ['file://' fullfile(here, 'pen_gripper_tool0.stl')];

% keep publishing so RViz always has it
t = timerfindall('Tag', 'pen_gripper');
if ~isempty(t)
    stop(t); delete(t);
end
t = timer('Tag', 'pen_gripper', 'ExecutionMode', 'fixedRate', 'Period', 1, ...
          'TimerFcn', @(~, ~) send(pub, msg));
start(t);

% keep the frame objects alive with the timer
t.UserData = {mountFrame, tipFrame, pub};
fprintf('pen gripper shown at phi = %g deg (stop: stop(timerfindall(''Tag'',''pen_gripper'')))\n', phi_deg);
end
