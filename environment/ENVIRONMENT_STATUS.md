# Development Environment Status (`TASK-004`)

- **Last Updated**: 2026-12-11 14:18 CST (+0800)
- **Session**: S006
- **Inspection Method**: Strictly read-only, non-motion diagnostic commands (`VER-008`). No robot controllers were launched, no ROS 2 motion commands were published, no packages were installed, and no system configurations were altered.

---

## 1. Verified Environment Summary

| Component | Verified Observation | Status |
| --- | --- | --- |
| **Operating System** | **Ubuntu 24.04.5 LTS (Noble Numbat)** (`ID=ubuntu`, `VERSION_ID="24.04"`, Wayland session `wayland-0`, `XDG_SESSION_TYPE=wayland`) | **VERIFIED** |
| **MATLAB Installation** | `/home/ubuntu/DDBRO/RDKDC/MAT/bin/matlab` — **MATLAB R2025b Update 6** (`25.2.0.3312555`, date `Jun 30 2026`, verified in `VersionInfo.xml`) | **VERIFIED** |
| **MATLAB ROS Toolbox** | Present on disk at `/home/ubuntu/DDBRO/RDKDC/MAT/toolbox/ros` (contains `mlros2`, `slros2`, `ros`, `rosgraphapp`, `visualizationapp`, `utilities`) | **VERIFIED ON DISK** *(live license check not invoked in read-only pass; previously verified working in Lab 2)* |
| **MATLAB Robotics System Toolbox** | Present on disk at `/home/ubuntu/DDBRO/RDKDC/MAT/toolbox/robotics` (contains `robotmanip`, `robotmodels`, `ikdesigner`, `manipfcn`, `robotsimulink`) | **VERIFIED ON DISK** *(previously verified working in Lab 2 `lab2_robot_poses.m`)* |
| **Other MATLAB Toolboxes (Selected)** | `simulink`, `images`, `coder`, `matlabtest`, `stateflow`, `sl3d`, `physmod`, `rptgen` | **VERIFIED ON DISK** |
| **ROS 2 Distribution** | **ROS 2 Jazzy** installed at `/opt/ros/jazzy` (`ROS_DISTRO=jazzy`, `ROS_VERSION=2`, `ROS_PYTHON_VERSION=3`, `ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET`) | **VERIFIED** |
| **RViz** | `/opt/ros/jazzy/bin/rviz2` installed (`rviz2`, `rviz_common`, `rviz_default_plugins`, `rviz_rendering`, `rviz_ogre_vendor`) | **VERIFIED** |
| **ROS 2 Build Tool** | `/usr/bin/colcon` installed | **VERIFIED** |
| **Course ROS 2 Workspace** | `/home/ubuntu/rdkdc_ws` (sourced via `AMENT_PREFIX_PATH=/home/ubuntu/rdkdc_ws/install/rdkdc:/opt/ros/jazzy`, `COLCON_PREFIX_PATH=/home/ubuntu/rdkdc_ws/install`); contains built package `rdkdc` (`libframe_publisher.so`, `libur_mid_control.so`, rebuilt 2026-12-02) | **VERIFIED** |
| **UR ROS 2 Packages** | `ur_robot_driver`, `ur_description`, `ur_controllers`, `ur_msgs`, `ur_dashboard_msgs`, `ur_client_library`, `robot_state_publisher`, `joint_state_publisher`, `joint_state_publisher_gui`, `joint_state_broadcaster`, `tf2_ros`, `xacro`, `urdf`, `rdkdc` | **VERIFIED** (`ros2 pkg list`) |

---

## 2. Course ROS 2 Package & Simulation Resources (`/home/ubuntu/rdkdc_ws/src/rdkdc`)

Verified read-only contents of the `rdkdc` ROS 2 package (originally cloned from `rdkdc_jazzy` per `/home/ubuntu/DDBRO/RDKDC/ShellScripts/rdkdc_wyman.sh`):

- **Simulation Launch Files (`use_fake_hardware: True`, RViz enabled)**:
  - `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/ur5_simulation.launch.py` (`ur_type: ur5`, launches `rviz2 -d view_robot.rviz`, `frame_publisher_node`, `ur_mid_control_node`)
  - `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/ur5e_simulation.launch.py` (`ur_type: ur5e`, launches `rviz2 -d view_robot.rviz`, `frame_publisher_node`, `ur_mid_control_node`)
- **Physical Hardware Launch Files (`use_fake_hardware: False`, `headless_mode: true`) — STUDENT-ONLY UNDER LAB SAFETY PROCEDURE**:
  - `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/ur5_interface.launch.py` (`ur_type: ur5`, requires `robot_ip`)
  - `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/ur5e_interface.launch.py` (`ur_type: ur5e`, requires `robot_ip`)
- **C++ Bridge Nodes**:
  - `src/frame_publisher.cpp`, `src/frame_publisher_node.cpp` (publishes MATLAB `tf_frame` transforms to ROS 2 `/tf`)
  - `src/ur_mid_control.cpp`, `src/ur_mid_control_node.cpp` (bridges MATLAB `rdkdc/joint_pos_msg` and `rdkdc/joint_vel_msg` to UR controllers)
- **Configuration & RViz Files**:
  - `config/ur5e_calibration.yaml`, `config/ur_controllers.yaml`
  - `rviz/view_robot.rviz` (plus Lab 2 custom RViz views at `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/{lab2_preview.rviz,screwvis.rviz}`)
- **MATLAB Interface Files in Package**:
  - `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/ur5_interface.m`
  - `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/tf_frame.m`

---

## 3. Verified `ur5_interface.m` Robot API Details

- **Actual Class / File Name**: `ur5_interface` (`ur5_interface.m`), whereas `FinalProject_RDKDC_2026F.pdf` Page 3 refers to it generically as `ur_interface`.
- **ROS 2 Topics & Services Used**:
  - Node: `/ur5_interface`
  - Joint feedback subscriber: `/joint_states` (`sensor_msgs/JointState`, ordered as `shoulder_pan_joint`, `shoulder_lift_joint`, `elbow_joint`, `wrist_1_joint`, `wrist_2_joint`, `wrist_3_joint`)
  - Joint position publisher: `rdkdc/joint_pos_msg` (`trajectory_msgs/JointTrajectory`)
  - Joint velocity publisher: `rdkdc/joint_vel_msg` (`std_msgs/Float64MultiArray`)
  - Pendant control service: `/io_and_status_controller/hand_back_control` (`std_srvs/Trigger`)
  - ROS control service: `/io_and_status_controller/resend_robot_program` (`std_srvs/Trigger`)
- **Verified Public Methods**:
  - `get_current_control_mode()`, `get_current_joints()`, `get_current_transformation(target, source)`
  - `move_joints(joint_goal, time_interval)`, `move_joints_vel(joint_vel_goal)`
  - `switch_to_pendant_control()`, `switch_to_ros_control()`, `enable_freedrive()`
  - `activate_pos_control()`, `activate_vel_control()`
- **Immutable Properties Observed**:
  - `home = [0 -pi 0 -pi 0 0]'/2` (rad)
  - `speed_limit = 0.25` (checked against `max(abs(joint_v))` and `max(abs(joint_vel_goal))`)

---

## 4. Environment Caveats, Dependencies & Unverified Items

1. **Conda Python vs. ROS 2 Jazzy System Python (VERIFIED CAUTION)**:
   - Default `python3` on `PATH` resolves to `/home/ubuntu/miniconda3/bin/python3` (**Python 3.13.11**), while ROS 2 Jazzy packages target `/usr/bin/python3` (**Python 3.12.3**) via `PYTHONPATH=/opt/ros/jazzy/lib/python3.12/site-packages`.
   - When building `rdkdc_ws` with `colcon` (as seen in `ShellScripts/rdkdc_wyman.sh`), `-DPython3_EXECUTABLE=/usr/bin/python3` is required; when running ROS 2 Python tools/launch files, deactivate Conda if Python import conflicts occur.
2. **Wayland Display Session**:
   - Desktop session uses Wayland (`WAYLAND_DISPLAY=wayland-0`, `XDG_SESSION_TYPE=wayland`) with Xwayland active; verify RViz/MATLAB rendering in interactive sessions if OpenGL issues appear.
3. **Unverified Runtime Items (Not Tested in Read-Only Inspection)**:
   - Live MATLAB license checkout and live `ros2node` round-trip were **not** executed during this read-only pass (though Lab 2 `RESULTS_SUMMARY.json` and `REVIEW_CHECKLIST.md` provide prior observed evidence of successful MATLAB R2025b + ROS 2 Jazzy + `ur5e_simulation.launch.py` execution on this machine).
   - Physical UR5/UR5e network connectivity, `robot_ip`, lab firewall/subnet configuration, and hardware controller firmware status are **unverified** and must be checked only by the student in the lab under approved safety procedures.
   - **Safety Reminder (`AGENTS.md` Section 8)**: `ur5_simulation.launch.py` / `ur5e_simulation.launch.py` use `use_fake_hardware: True` and RViz visualization; simulation success does **not** prove physical collision safety or real-hardware precision.
