# UR5 Push-and-Place — Final Project

EN.530.646 Robot Devices, Kinematics, Dynamics and Control (Fall 2026).

Main entry point: `ur_project.m`. Supports both inverse kinematics (`IK`) and
resolved-rate (`RR`) control in Position Mode on the nominal **UR5** model
using SI units (`m`, `rad`, `s`) and the Pen Gripper by default (or bare
`tool0` via `opt.usePen = false`).

## Directory Structure

| Path | Description |
| --- | --- |
| `ur_project.m` | Main push-and-place script (mode selection, teaching, planning, safety, error reporting) |
| `members/member_a/integration/` | Configuration (`defaultConfig`), path setup, push planner, safety checks, ROS/mock I/O adapters, and `run_integration_tests.m` |
| `members/member_b/ik/` | UR5 analytical FK/Body Jacobian (`+rdkdc_ik`), IK branch selection, tool/pivot utilities, supplied IK dependencies (`deps/`), and tests |
| `members/member_b/pen_gripper/` | Pen gripper STL mesh and RViz marker helper (`show_pen_gripper.m`) |
| `members/member_b/push_test/` | RViz table/whiteboard/cube scene helper (`push_scene.m`) |
| `members/member_c/rr/` | UR5 resolved-rate controller (`+rdkdc_rr`), SE(3) pose logarithm, and tests |
| `dependencies/ur5e_interface/` | Course-supplied MATLAB ROS 2 interface classes (`ur5_interface.m`, `tf_frame.m`) |

Course-supplied files (`dependencies/ur5e_interface/{ur5_interface,tf_frame}.m`
and `members/member_b/ik/deps/{ur5InvKin,DH,test_ur5InvKin}.m`) are included
unmodified alongside reused rotation helpers (`ROTX.m`, `ROTZ.m`).

## Offline Run & Integration Tests

Tested on MATLAB R2025b Update 6. From the repository root:

```matlab
restoredefaultpath;
opt = struct('offline', true, 'confirmBeforeMove', false, 'saveResults', false);
ik = ur_project('IK', opt);
rr = ur_project('RR', opt);
assert(ik.success && rr.success);
```

Run the full offline integration test suite:

```matlab
restoredefaultpath;
addpath(fullfile(pwd, 'members', 'member_a', 'integration'));
summary = run_integration_tests();
```

Test outputs are written to `results/`, `members/member_b/ik/results/`, and
`members/member_c/rr/test_results.json`.

## ROS 2 / RViz Simulation & Freedrive

Requires MATLAB ROS Toolbox, Robotics System Toolbox, ROS 2 Jazzy, the course
`rdkdc` ROS 2 workspace, and UR description/driver packages.

1. Launch the UR5 simulation (using system Python 3.12):

```bash
ros2 launch rdkdc ur5_simulation.launch.py
```

2. In MATLAB (from this folder), run:

```matlab
restoredefaultpath;
result = ur_project('IK');   % or 'RR' (omit argument for interactive prompt)
```

3. In RViz, add TF and Marker displays for `/pen_gripper_marker` and
   `/push_scene`.

For physical freedrive teaching of start pose `(1)`, set
`opt.teachMode = 'freedrive'` (switches to pendant control via
`ur.switch_to_pendant_control()`, records joint angles on Enter, and returns
to ROS control via `ur.switch_to_ros_control()`). Additional overrides
(`usePen`, `tool`, `zMin`, `startPose`, `pushDir`, `maxJointSpeed`,
`ifaceDir`) are defined in
`members/member_a/integration/+rdkdc_int/defaultConfig.m`.

Optional UR5 URDF kinematic consistency check (after running the offline suite):

```bash
PATH=/usr/bin:/bin:$PATH bash members/member_b/ik/tests/replay_tf.sh --headless
```

## Notes Before Physical Execution

- Nominal pen offset `[-0.049; 0; 0.12228]` m and table height `zMin = 0` m
  are simulation defaults; measure the physical pen tip (or calibrate with
  `rdkdc_ik.pivot`) and workbench height before running on the real UR5.
- Default joint speed limits are `0.05 rad/s` for Cartesian segments and
  `0.12 rad/s` for home/approach moves, capped at `0.25 rad/s`.
- Ensure the robot controller is in Position Mode before starting `ur_project`.
