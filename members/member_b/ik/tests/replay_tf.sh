#!/usr/bin/env bash
# Visualization only. Independent state publisher, no driver or controller.
set -e
cd "$(dirname "$0")/.."
source /opt/ros/jazzy/setup.bash
export ROS_DOMAIN_ID=88 ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST
export QT_QPA_PLATFORM=xcb LIBGL_ALWAYS_SOFTWARE=1
tmp=$(mktemp -d)
xacro /opt/ros/jazzy/share/ur_description/urdf/ur.urdf.xacro ur_type:=ur5 name:=ur5 force_abs_paths:=true -o "$tmp/model.urdf"
remap=(--ros-args -r /tf:=/mb_fixture/tf -r /tf_static:=/mb_fixture/tf_static)
pids=()
cleanup() {
    for pid in "${pids[@]}"; do kill -TERM "$pid" 2>/dev/null || true; done
    wait || true
    rm -f "$tmp/model.urdf"
    rmdir "$tmp"
}
trap cleanup EXIT
/opt/ros/jazzy/lib/robot_state_publisher/robot_state_publisher "$tmp/model.urdf" "${remap[@]}" -r joint_states:=/mb_fixture/states > results/state_publisher.txt 2>&1 &
pids+=($!)
if [[ "${1:-}" != "--headless" ]]; then
    rviz2 -d /opt/ros/jazzy/share/ur_description/rviz/view_robot.rviz "${remap[@]}" > results/rviz.txt 2>&1 &
    pids+=($!)
    sleep 4
fi
python3 tests/replay_tf.py > results/tf_summary.txt
cat results/tf_summary.txt
for pid in "${pids[@]}"; do kill -0 "$pid"; done
