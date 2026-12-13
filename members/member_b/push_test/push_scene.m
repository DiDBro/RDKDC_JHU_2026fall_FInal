function push_scene(cubeCenter, yaw, W, zTable)
% PUSH_SCENE  show table, white board and foam cube in RViz (topic /push_scene)
% cubeCenter: 3x1 cube center in base_link (m)
% yaw:        cube rotation about z (rad), faces aligned with the push direction
% W:          cube edge length (m), e.g. 0.13
% zTable:     table top height in base_link (m)
% Call again with a new cubeCenter to move the cube.
% RViz: Add -> By topic -> /push_scene (MarkerArray)

persistent pub tmr
if isempty(pub) || ~isvalid(tmr)
    pub = ros2publisher(tf_frame.get_node_handle(), '/push_scene', 'visualization_msgs/MarkerArray');
end

% table plate, top surface at zTable
table = box(0, [cubeCenter(1:2); zTable - 0.01], yaw, [1.2 1.2 0.02], [0.55 0.4 0.25 0.6]);
% white board 45 x 30 cm, 5 mm thick
board = box(1, [cubeCenter(1:2); zTable + 0.0025], yaw, [0.45 0.30 0.005], [1 1 1 1]);
% foam cube
cube = box(2, cubeCenter, yaw, [W W W], [0.85 0.85 0.9 0.9]);

msg = ros2message(pub);
msg.markers = [table board cube];

% keep publishing so RViz always shows the latest scene
if ~isempty(tmr) && isvalid(tmr)
    stop(tmr); delete(tmr);
end
tmr = timer('ExecutionMode', 'fixedRate', 'Period', 1, 'TimerFcn', @(~, ~) send(pub, msg));
start(tmr);
send(pub, msg);
end


function m = box(id, c, yaw, s, rgba)
% one CUBE marker in base_link
m = ros2message('visualization_msgs/Marker');
m.header.frame_id = 'base_link';
m.ns = 'push_scene';
m.id = int32(id);
m.type = int32(1);                    % CUBE
m.action = int32(0);                  % ADD
m.pose.position.x = c(1);
m.pose.position.y = c(2);
m.pose.position.z = c(3);
m.pose.orientation.w = cos(yaw / 2);
m.pose.orientation.z = sin(yaw / 2);
m.scale.x = s(1); m.scale.y = s(2); m.scale.z = s(3);
m.color.r = single(rgba(1)); m.color.g = single(rgba(2));
m.color.b = single(rgba(3)); m.color.a = single(rgba(4));
end
