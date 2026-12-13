# Member A — UR5 Integrated Push-and-Place (`ur_project.m` & `+rdkdc_int`)

Integrated UR5 Position-Mode push-and-place workspace combining:
- **Member A (`ur_project.m`, `members/member_a/integration/+rdkdc_int/`)**: Top-level entry point (`REQ-SW-01`), UR5 `DEC-011` config, non-singular team `"home"` (`RB-03`), full-segment UR5+Pen safety verifier (`segmentSafe`), bounded Position-Mode ROS 2 `io` adapter (`createRosIo`), offline mock (`createMockIo`), and `REQ-ERR-01` error reporter.
- **Member B (`members/member_b/{ik,pen_gripper,push_test}/`)**: Verified UR5 FK/Body Jacobian (`@rdkdc_ik.model`), 2-arg UR5 IK (`@rdkdc_ik.inverse` + `deps/ur5InvKin.m`), constrained IK selector/follower (`@rdkdc_ik.follow`), Pen Gripper STL & pivot calibration, with **`RB-01` fixed** (`state.m` decouples fixed shoulder `O_1` from moving-link `zMin`).
- **Member C (`members/member_c/rr/`)**: UR5 Resolved-Rate controller (`@rdkdc_rr.follow`, `@rdkdc_rr.kinematicsUR5`), with **`ISS-011` fixed** (`follow.m` saves `finalJoints` before `step()`).

> **Provenance (`DEC-009`)**: Member A integration code (`ur_project.m`, `+rdkdc_int/*`, `run_integration_tests.m`) and targeted `RB-01` / `ISS-011` fixes were AI-assisted under Di Xiao's owner authorization (`DEC-009`, session `MA-20261213T224411+0800-7a3e91c4`).

---

## 1. Run Offline Verification (No ROS / RViz / Hardware)

```matlab
cd('/home/ubuntu/DDBRO/RDKDC/RDKDC_JHU_2026fall_FInal-feature-kinematics/members/member_a/integration');
s = run_integration_tests();
```

## 2. Run Live UR5 RViz Simulation (`ur_project.m`)

1. **Terminal 1** (deactivate Conda so ROS 2 Jazzy uses system Python 3.12):
   ```bash
   conda deactivate 2>/dev/null || true
   export PATH="/usr/bin:/bin:$PATH"
   source /opt/ros/jazzy/setup.bash
   source /home/ubuntu/rdkdc_ws/install/setup.bash
   ros2 launch rdkdc ur5_simulation.launch.py
   ```
2. **MATLAB** (interactive window; in RViz add `/push_scene` `MarkerArray` and `/pen_gripper_marker` `Marker`):
   ```matlab
   cd('/home/ubuntu/DDBRO/RDKDC/RDKDC_JHU_2026fall_FInal-feature-kinematics');

   % Default: UR5 + Pen Gripper + Position Mode + 20% of 0.25 rad/s (0.05 rad/s)
   R_ik = ur_project('IK');
   R_rr = ur_project('RR');

   % Faster RViz preview (still strictly <= 0.25 rad/s, 1.5x spline peak <= 0.24 rad/s):
   opt = struct('maxJointSpeed', 0.15, 'waypointSpacing', 0.005, 'dt', 0.25);
   R_ik_fast = ur_project('IK', opt);
   R_rr_fast = ur_project('RR', opt);
   ```

## 3. Physical UR5 Pre-Flight Checklist (Hardware Safety Gate H1 — Mandatory)

Do **NOT** run on physical UR5 hardware until all items below are measured and human-approved:
1. Measure mounted Pen Gripper transform `g_tool0_pen` via `rdkdc_ik.pivot(...)` and pass `opt.tool = X_measured`, `opt.toolMeasured = true`.
2. Measure lab workbench surface `zMin` in `base_link`, cube width `cubeWidth`, and pass `opt.zMin`, `opt.tableMeasured = true`.
3. Verify lab workstation `ur5_calibration.yaml`, active controller config (`joint_trajectory_controller` vs. `scaled_joint_trajectory_controller`), and Position-Mode stop behavior (`ISS-013`).
4. For physical teaching (`REQ-SW-03`), set `opt.teachMode = 'freedrive'` under TA supervision with physical E-stop ready.
