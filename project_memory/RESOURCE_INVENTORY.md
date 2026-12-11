# Resource Inventory (`TASK-005`)

- **Last Updated**: 2026-12-11 14:27 CST (+0800)
- **Session**: S007
- **Authorized Read-Only Inspection Scope**: `/home/ubuntu/DDBRO/RDKDC/` (including newly added `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab1/`) and `/home/ubuntu/rdkdc_ws/` (`VER-009`, `VER-010`).
- **Writable Workspace**: `/home/ubuntu/DDBRO/RDKDC/Final_project/` only.
- **Integrity Guarantee**: Zero existing lab, homework, or ROS 2 source files were modified, moved, or duplicated.
- **Important Caveat**: Resources listed as **Not found under `/home/ubuntu/DDBRO/RDKDC/` or `/home/ubuntu/rdkdc_ws/`** may still exist elsewhere (e.g., teammate machines, Canvas/Gradescope downloads, `~/Downloads`, or a JHU lab workstation). Do **not** assume they do not exist globally.

---

## 1. Verified Existing Resources

### 1.1 UR5 / UR5e Robot & ROS 2 Interfaces

| Resource / Function | Exact Path(s) | Known Purpose | Dependencies | Robot Compatibility | Observed Verification Status |
| --- | --- | --- | --- | --- | --- |
| `ur5_interface.m` (`classdef ur5_interface`) | `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/ur5_interface.m` *(byte-identical copies in `Lab1_Work/Lab1_Code/` and `Lab2_Work/Lab2_Code/`)* | Instructor-provided MATLAB ROS 2 API for UR joint state feedback, TF query, position/velocity commands, freedrive, and pendant/ROS control switching (`switch_to_pendant_control`, `switch_to_ros_control`, `get_current_joints`, `move_joints`, `move_joints_vel`, `activate_pos_control`, `activate_vel_control`, `get_current_transformation`) | MATLAB ROS Toolbox (`ros2node`, `ros2subscriber`, `ros2publisher`, `ros2svcclient`), running `rdkdc` ROS 2 launch stack | **Both UR5 and UR5e** (standard 6 UR joint names & `rdkdc` bridge topics) | **Verified in simulation (Lab 2)** via `lab2_2.m` + `ur5e_simulation.launch.py` (`Lab2_Written/RESULTS_SUMMARY.json`); hardware pendant/ROS switching **unverified on physical robot** |
| `tf_frame.m` (`classdef tf_frame`) | `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/tf_frame.m` *(course version)*;<br>`/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/tf_frame.m` *(modified in Lab 2 — differs from course version)* | Publish/manage named TF frames from MATLAB via `matlab_frame` topic (Lab 2 variant adds direct-TF mode to avoid 1.5 s bridge frame-dropping per `Lab2_Work/REVIEW_CHECKLIST.md`) | MATLAB ROS Toolbox, `frame_publisher_node` (or `/tf`) | **Generic / Both UR5 & UR5e** | **Verified in simulation (Lab 2)** (`screwvis.m` & `lab2_2.m`, 121 `/tf` poses observed); difference between course and Lab 2 copies noted |
| `rdkdc` ROS 2 Package (`frame_publisher_node`, `ur_mid_control_node`) | `/home/ubuntu/rdkdc_ws/src/rdkdc/` (built in `/home/ubuntu/rdkdc_ws/install/rdkdc/`) | C++ bridge between MATLAB ROS 2 topics and UR ROS 2 controllers + TF frame broadcasting | ROS 2 Jazzy, `ur_robot_driver`, `tf2_ros`, `controller_manager_msgs`, `std_srvs` | **Both UR5 and UR5e** (dedicated launch files for each) | **Built & verified in Lab 2 simulation** (`build_2026-12-02_11-14-29`) |
| Simulation Launch Files | `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/ur5_simulation.launch.py`<br>`/home/ubuntu/rdkdc_ws/src/rdkdc/launch/ur5e_simulation.launch.py` | Launches fake-hardware (`use_fake_hardware: True`) UR5 or UR5e with `rviz2`, `frame_publisher_node`, and `ur_mid_control_node` | ROS 2 Jazzy, `ur_robot_driver`, `ur_description`, `rviz2`, `rdkdc` | `ur5_simulation`: **UR5**; `ur5e_simulation`: **UR5e** | `ur5e_simulation`: **Verified in Lab 2**; `ur5_simulation`: **Available, unverified** |
| Hardware Launch Files | `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/ur5_interface.launch.py`<br>`/home/ubuntu/rdkdc_ws/src/rdkdc/launch/ur5e_interface.launch.py` | Launches real-hardware (`use_fake_hardware: False`, `headless_mode: true`) driver with `robot_ip` | Physical UR5/UR5e + lab network + safety procedure | `ur5_interface`: **UR5**; `ur5e_interface`: **UR5e** | **Available on disk; UNVERIFIED & STUDENT-ONLY (hardware safety)** |
| ROS 2 Config & RViz Files | `/home/ubuntu/rdkdc_ws/src/rdkdc/config/{ur5e_calibration.yaml,ur_controllers.yaml}`<br>`/home/ubuntu/rdkdc_ws/src/rdkdc/rviz/view_robot.rviz`<br>`/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/{lab2_preview.rviz,screwvis.rviz}` | Controller parameters, UR5e calibration, and RViz display configurations | ROS 2 Jazzy, `rviz2`, `ur_controllers` | `ur5e_calibration.yaml`: **UR5e**; RViz configs: **Both** | `view_robot.rviz` & Lab 2 RViz files **verified in Lab 2** |

---

### 1.2 SE(3) / SO(3) Transformations & Student MATLAB Math Utilities (Lab 1 & Lab 2)

*(Verified byte-identical between `/home/ubuntu/DDBRO/RDKDC/Lab1_Work/Lab1_Code/` and `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/`.)*

| Function | Exact Path (Canonical Latest Copy) | Known Purpose | Dependencies | Robot Compatibility | Observed Verification Status |
| --- | --- | --- | --- | --- | --- |
| `ROTX.m`, `ROTY.m`, `ROTZ.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/{ROTX,ROTY,ROTZ}.m` | Elementary $SO(3)$ rotation matrices about X, Y, Z axes | Core MATLAB | Generic $SO(3)$ | **Verified in Lab 1 & Lab 2** |
| `SKEW3.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/SKEW3.m` | 3×1 vector → 3×3 skew-symmetric matrix $\hat{\omega} \in \mathfrak{so}(3)$ | Core MATLAB | Generic $\mathfrak{so}(3)$ | **Verified in Lab 1 & Lab 2** |
| `SKEW6.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/SKEW6.m` | 6×1 twist vector $\xi \to 4\times 4$ matrix $\hat{\xi} \in \mathfrak{se}(3)$. **CONVENTION NOTE**: uses `omega = xi(1:3); v = xi(4:6)` (i.e., $[\omega; v]$, opposite of Murray–Li–Sastry's $[v; \omega]$ ordering!) | `SKEW3.m` | Generic $\mathfrak{se}(3)$ | **Verified in Lab 1 & Lab 2** — **must check twist ordering before reusing in FK/Jacobian/RR** |
| `EXPCR.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/EXPCR.m` | Rodrigues exponential map $\exp(\hat{\omega}\theta) \in SO(3)$ with input validation | `SKEW3.m` | Generic $SO(3)$ | **Verified in Lab 1 & Lab 2** |
| `EXPCF.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/EXPCF.m` | Closed-form twist exponential map $\exp(\hat{\xi}\theta) \in SE(3)$ (with small-angle Taylor branch; uses `xi = [omega; v]`) | `SKEW6.m`, `SKEW3.m` | Generic $SE(3)$ | **Verified in Lab 2** (`closed_form_vs_expm_max_error = 2.81e-15` in `RESULTS_SUMMARY.json`) |
| `FINV.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/FINV.m` | Rigid-body inverse $g^{-1} \in SE(3)$ with 4×4 matrix validation | Core MATLAB | Generic $SE(3)$ | **Verified in Lab 1 & Lab 2** |
| `EULERXYZ.m`, `EULERXYZINV.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/{EULERXYZ,EULERXYZINV}.m`<br>`/home/ubuntu/DDBRO/RDKDC/Final_project/Lab1/Lab1_Code/{EULERXYZ,EULERXYZINV}.m` *(newly added in S007)* | Euler XYZ rotation conversion & inverse. **DIFFERENCE OBSERVED (`VER-010`)**: `Final_project/Lab1` uses `ang = [a b c]` → `ROTX(a)*ROTY(b)*ROTZ(c)` matching its `EULERXYZINV.m`, whereas `Lab2_Work` uses reversed angle order `[psi theta phi]` → `ROTX(phi)*ROTY(theta)*ROTZ(psi)` | `ROTX.m`, `ROTY.m`, `ROTZ.m` | Generic $SO(3)$ | **Verified in Lab 1 & Lab 2** (prefer one canonical copy — do not mix both on MATLAB path) |
| Newly added `Final_project/Lab1/` package | `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab1/{Lab1_Code,Lab1_Written,metadata.yml}` | Alternate Lab 1 submission added by student in S007: clean implementations of `ROTX/Y/Z`, `SKEW3/6` (`[w; v]`), `EXPCR`, `EXPCF`, `FINV`, `EULERXYZ/INV`, instructor `plotf..plotv4`, `lab1_1.m` (UR5e RViz demo via `ur5_interface`), `lab1_2.m`, `lab1_2_test.m`, figures, `Lab1_Written.pdf` (Git-ignored), and `metadata.yml` | Core MATLAB (`lab1_1.m` adds `~/rdkdc_ws/src/rdkdc/ur5e_interface`) | `lab1_1.m`: **UR5e**; math helpers: generic $SO(3)$/$SE(3)$ | **Inspected read-only (`VER-010`)**; currently untracked in Git pending student decision on what to track vs. ignore (`metadata.yml`, `plot*.m`) |

---

### 1.3 Forward Kinematics, Visualization & Prior Lab Scripts

| Resource / Function | Exact Path | Known Purpose | Dependencies | Robot Compatibility | Observed Verification Status |
| --- | --- | --- | --- | --- | --- |
| `lab2_robot_poses.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/lab2_robot_poses.m` | Computes link-frame FK in `base_link` from a Robotics System Toolbox URDF `rigidBodyTree` (`getTransform`), **not** an analytical PoE/D-H FK function | MATLAB Robotics System Toolbox | URDF-dependent (used with UR5e in Lab 2) | **Verified in Lab 2** (`position_errors <= 2.54e-16`, `rotation_errors <= 7.14e-16` vs. mock robot) |
| `lab2_target_markers.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/lab2_target_markers.m` | Publishes RViz `visualization_msgs/Marker` target-frame skeleton in `base_link` | MATLAB ROS Toolbox | Both UR5 & UR5e | **Verified in Lab 2** |
| `lab2_1.m`, `lab2_2.m`, `screwvis.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/` | Lab 2 SE(3) MATLAB plotting, mock UR5e motion + TF arrival measurement, and screw-motion RViz visualization | `ur5_interface.m`, `tf_frame.m`, Lab 1–2 helpers, Robotics System Toolbox | `lab2_2.m`: UR5e mock; others: generic | **Verified in Lab 2** (evidence in `Lab2_Written/RESULTS_SUMMARY.json`, `REVIEW_CHECKLIST.md`, `Lab2_Report.pdf`) |
| `plotf.m`, `plotr.m`, `plotp3.m`, `plotp4.m`, `plotv3.m`, `plotv4.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/` *(also in `Lab1_Work/Lab1_Code/`)* | Instructor-provided MATLAB 3D frame/vector/point plotting utilities | Core MATLAB | Generic $SE(3)$ | **Verified in Lab 1 & Lab 2** |
| Setup Shell Scripts | `/home/ubuntu/DDBRO/RDKDC/ShellScripts/{rdkdc_laptop_jazzy.sh,rdkdc_laptop_with_ros_jazzy.sh,rdkdc_wyman.sh}` | Course environment installation & `rdkdc_ws` build reference scripts | Ubuntu + ROS 2 Jazzy | Both UR5 & UR5e | Reference only (do not execute without authorization) |

---

### 1.4 Course Documentation & Prior Verification Evidence

| Resource | Exact Path | Known Purpose | Observed Status |
| --- | --- | --- | --- |
| Final Project Specification | `/home/ubuntu/DDBRO/RDKDC/Final_project/FinalProject_RDKDC_2026F.pdf` | Official 6-page Fall 2026 final project handout (restricted, Git-ignored) | **Verified & extracted (`VER-004`, `REQUIREMENTS.md`)** |
| Lab 1 Specification & Written Work | `/home/ubuntu/DDBRO/RDKDC/Lab1_Work/Lab1_RDKDC_2026F.pdf`, `Lab1_Written/` | Prior lab handout and written results | Present on disk (not parsed; not needed unless referenced) |
| Lab 2 Verification Evidence | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Written/{RESULTS_SUMMARY.json,Lab2_Report.pdf,ANIMATION_REVIEW.md}` & `REVIEW_CHECKLIST.md` | Prior evidence that MATLAB R2025b + ROS Toolbox + ROS 2 Jazzy + `rdkdc` + RViz work end-to-end on this host for mock UR5e motion | **Verified read-only (`VER-009`)** |
| Empty Course Codes Folder | `/home/ubuntu/DDBRO/RDKDC/course_codes/` | Exists on disk but currently **empty** | Verified empty (`VER-009`) |

---

## 2. Critical Resources NOT Found Under `/home/ubuntu/DDBRO/RDKDC/` or `/home/ubuntu/rdkdc_ws/`

*(Do **not** assume these files do not exist elsewhere — check Canvas/Gradescope, teammate laptops, `~/Downloads`, or JHU lab workstations.)*

| Missing Resource Category | Referenced in `FinalProject_RDKDC_2026F.pdf` | Impact on Project |
| --- | --- | --- |
| **Lab 3 Directory & Files** (`Lab3_Work` absent) | Page 4: *"For the UR5e, the frames are defined the same but the link dimensions are different. Please refer back to Lab 3 for more."* | Needed for exact UR5e link dimensions, FK-vs-IK Test Function, and prior Lab 3 code |
| **Analytical Forward Kinematics** (`ur5FwdKin.m` / `urFwdKin.m` absent) | Page 4: student FK aligned to Keating `[1]` D-H convention (or with `0→S` and `6→T` constant transforms) | Required for both RR control and IK/FK consistency verification (`REQ-FRM-01`–`03`) |
| **Inverse Kinematics Function** (`urInvKin.m` / `ur5InvKin.m` absent) | Pages 3–5: instructor-provided `urInvKin.m` taking `(g06, "ur5"|"ur5e")` and returning `6 x 8` solutions | **Hard blocker** for IK control mode (`REQ-CTL-03`, `REQ-SW-04`) |
| **FK-vs-IK Test Function** | Page 4: *"There is also a Test Function included in the Lab files that will allow you to see the scale of the errors between your forward kinematic implementation and this inverse kinematic implementation."* | Needed to validate student FK vs. instructor IK (`REQ-SW-06`) |
| **Spatial & Body Jacobians** (`ur5BodyJacobian.m` / `urBodyJacobian.m` / `urSpatialJacobian.m` absent) | Page 3: Jacobian inverse required for Resolved-Rate Control | **Hard blocker** for RR control mode (`REQ-CTL-02`) |
| **Resolved-Rate Control Code** (`ur5RRcontrol.m` / `urRRcontrol.m` absent) | Page 1: *"You have already implemented code to drive the robot to a given position and orientation (pose) in Cartesian space using Resolved Rate Control."* | Needed as baseline for RR push-and-place mode (`REQ-CTL-02`) |
| **Ryan Keating (2014) UR5 IK Reference `[1]`** | Pages 4, 6: D-H convention and frame definitions (`base_link` to `tool0`) | Needed to verify exact D-H parameters and frame alignment (`REQ-FRM-01`–`02`) |
| **Main Project Script (`ur_project.m`)** | Page 5: main entry-point MATLAB script allowing user to choose IK-based or RR-based control | To be independently authored by the student (`TASK-009`–`TASK-012`) |
