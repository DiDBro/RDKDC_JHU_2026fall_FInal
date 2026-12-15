# UR5 Push-and-Place — Final Project

EN.530.646 Robot Devices, Kinematics, Dynamics and Control (Fall 2026).

Main entry point: `ur_project.m`. Supports both inverse kinematics (`IK`) and
resolved-rate (`RR`) control in Position Mode on the nominal **UR5** model
using SI units (`m`, `rad`, `s`) and the Pen Gripper by default (or bare
`tool0` via `opt.usePen = false`).

## Directory Structure

| Folder | Function |
| --- | --- |
| `ur_project.m` | Main script: mode selection, teaching, planning, control, error report |
| `core/` | `+rdkdc_int`: default settings, path setup, push path planner, IK path planner (`ikPlan`), safety check, home and approach moves (`safeIK`, `moveToPose`, `goHome`), robot I/O, pose error |
| `ik/` | `+rdkdc_ik`: UR5 forward kinematics and Jacobian, IK solution selection, pen-tip calibration |
| `rr/` | `+rdkdc_rr`: resolved-rate controller and SE(3) log |
| `visualization/` | RViz pen gripper mesh (`show_pen_gripper.m`) and table/board/cube scene (`push_scene.m`) |
| `course_files/` | Course-supplied files, unmodified: `ur5_interface.m`, `tf_frame.m`, `ur5InvKin.m`, `DH.m`, `test_ur5InvKin.m`, plus `ROTX.m`, `ROTZ.m` |
| `extra/` | Extra task: `write_text.m` writes letters on the board with the pen (IK) |
| `tests/` | Offline tests: `run_integration_tests.m`, `run_ik_tests.m`, `run_rr_tests.m` |
| `results/` | Saved run results and test outputs |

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
addpath(fullfile(pwd, 'tests'));
summary = run_integration_tests();
```

Test outputs are written to `results/`.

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
result = ur_project('IKtraj');   % or 'IKstep', 'RR' (omit argument for prompt)
```

3. In RViz, add TF and Marker displays for `/pen_gripper_marker` and
   `/push_scene`.

For physical freedrive teaching of start pose `(1)`, set
`opt.teachMode = 'freedrive'` (switches to pendant control via
`ur.switch_to_pendant_control()`, records joint angles on Enter, and returns
to ROS control via `ur.switch_to_ros_control()`). Additional overrides
(`usePen`, `tool`, `zMin`, `startPose`, `pushDir`, `maxJointSpeed`,
`ifaceDir`) are defined in
`core/+rdkdc_int/defaultConfig.m`.

Optional UR5 URDF kinematic consistency check (after running the offline suite):

```bash
PATH=/usr/bin:/bin:$PATH bash tests/ik/replay_tf.sh --headless
```

## Control Modes

`ur_project(mode)` with `mode` = `'IKtraj'` (same as `'IK'`), `'IKstep'` or `'RR'`
(or no argument: prompt).

- `IKtraj`: every waypoint of a segment is solved with `ur5InvKin` (solution
  closest to the previous one), each step is checked with `segmentSafe`, then the
  segment is sent in one `move_joints` call (smooth, pen speed `opt.ikCartSpeed`).
- `IKstep`: waypoint by waypoint with `rdkdc_ik.follow`, checked after each step.
- `RR`: resolved-rate control, waypoint by waypoint (`opt.rrGain`, `opt.rrSpeed`, `opt.rrSpacing`).

## Extra Task: Writing

`extra/write_text.m` uses the same settings, home, teaching, IK planner
(`rdkdc_int.ikPlan`) and safety check as `ur_project.m`. After the main task
works, and with TA approval:

```matlab
addpath extra
R = write_text('JHU');                                     % simulation (sample start)
R = write_text('JHU', struct('teachMode', 'freedrive'));   % real robot: pen tip on the board
```

Add `/write_path` (MarkerArray) in RViz to see the planned letters. Letters: J H U. Settings: `letterHeight`, `penUp`, `writeStart` in `defaultConfig.m`.

## Notes Before Physical Execution

- Nominal pen offset `[-0.049; 0; 0.12228]` m and table height `zMin = 0` m
  are simulation defaults; measure the physical pen tip (or calibrate with
  `rdkdc_ik.pivot`) and workbench height before running on the real UR5.
- Default joint speed limits are `0.05 rad/s` for Cartesian segments and
  `0.12 rad/s` for home/approach moves, capped at `0.25 rad/s`.
- Ensure the robot controller is in Position Mode before starting `ur_project`.
