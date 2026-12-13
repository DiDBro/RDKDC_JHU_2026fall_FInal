# Resource Inventory (`TASK-005` + Lab 3 Audit Consolidation)

- **Last Updated**: 2026-12-12T10:32:00+08:00
- **Session**: `OWNER-20261212T103200+0800-02811af0` (consolidating verified Lab 3 read-only audit from `OWNER-20261212T095305+0800-2b791994`)
- **Authorized Read-Only Inspection Scope**: `/home/ubuntu/DDBRO/RDKDC/` (including Git-ignored `Final_project/Lab1/` and `Final_project/Lab3/rdkdclab3/`) and `/home/ubuntu/rdkdc_ws/` (`VER-009`, `VER-010`, `VER-013`).
- **Writable Workspace**: `/home/ubuntu/DDBRO/RDKDC/Final_project/` only.
- **Integrity Guarantee**: Zero existing laboratory, homework, or ROS 2 source files were modified, moved, duplicated, or committed to Git. Restricted course materials and historical lab directories (`Lab1/`, `Lab3/`, `FinalProject_RDKDC_2026F.pdf`) remain strictly Git-ignored.
- **Important Caveat**: Resources listed in Section 2 as **Still Missing** may exist elsewhere (Canvas/Gradescope, instructor/TA handout folders, teammate laptops, or lab workstations). Do **not** assume they do not exist globally.

---

## 1. Verified Existing Resources

### 1.1 UR5 / UR5e Robot & ROS 2 Interfaces

| Resource / Function | Exact Path(s) | Known Purpose | Dependencies | Robot Compatibility | Observed Verification Status |
| --- | --- | --- | --- | --- | --- |
| `ur5_interface.m` (`classdef ur5_interface`) | `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/ur5_interface.m` *(SHA-256 / byte-identical copies in `Lab1_Work`, `Lab2_Work`, `Lab3/rdkdclab3/{Lab1_Code,Lab3_Code}`)* | Instructor-provided MATLAB ROS 2 API for UR joint state feedback, TF query, position/velocity commands, freedrive, and pendant/ROS control switching (`switch_to_pendant_control`, `switch_to_ros_control`, `get_current_joints`, `move_joints`, `move_joints_vel`, `activate_pos_control`, `activate_vel_control`, `enable_freedrive`, `home`, `speed_limit = 0.25`) | MATLAB ROS Toolbox, running `rdkdc` ROS 2 launch stack | **Both UR5 and UR5e** (standard 6 UR joint names; model selected by launch stack) | **Verified in Lab 2 mock-UR5e simulation**; physical pendant/ROS switching **unverified on physical hardware** |
| `tf_frame.m` (`classdef tf_frame`) | `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/tf_frame.m` *(matches `Lab3` copy)*;<br>`/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/tf_frame.m` *(differs — Lab 2 direct-TF variant)* | Publish/manage named TF frames from MATLAB (`matlab_frame` topic; Lab 2 variant adds direct-TF mode to avoid 1.5 s bridge frame dropping) | MATLAB ROS Toolbox, `frame_publisher_node` (or `/tf`) | **Generic / Both UR5 & UR5e** | **Verified in Lab 2 simulation**; **PATH-SHADOWING HAZARD (`ISS-009`)** due to differing copies |
| `rdkdc` ROS 2 Package | `/home/ubuntu/rdkdc_ws/src/rdkdc/` (built in `/home/ubuntu/rdkdc_ws/install/rdkdc/`) | C++ bridge (`frame_publisher_node`, `ur_mid_control_node`) between MATLAB ROS 2 topics and UR controllers | ROS 2 Jazzy, `ur_robot_driver`, `tf2_ros`, `controller_manager_msgs`, `std_srvs` | **Both UR5 and UR5e** | **Built & verified in Lab 2 simulation** (`build_2026-12-02`) |
| Simulation & Hardware Launch Files | `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/{ur5,ur5e}_simulation.launch.py` (`use_fake_hardware: True`);<br>`/home/ubuntu/rdkdc_ws/src/rdkdc/launch/{ur5,ur5e}_interface.launch.py` (`use_fake_hardware: False`, **student-only**) | RViz fake-hardware simulation vs. real-hardware driver launchers | ROS 2 Jazzy, `ur_robot_driver`, `ur_description`, `rviz2`, `rdkdc` | Dedicated `ur5` and `ur5e` launch files | `ur5e_simulation`: **Verified in Lab 2**; `ur5_simulation` & both hardware launches: **UNVERIFIED** |
| ROS 2 Config & RViz Files | `/home/ubuntu/rdkdc_ws/src/rdkdc/config/{ur5e_calibration.yaml,ur_controllers.yaml}`<br>`/home/ubuntu/rdkdc_ws/src/rdkdc/rviz/view_robot.rviz`<br>`/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/{lab2_preview.rviz,screwvis.rviz}` | Controller settings, UR5e calibration, and RViz views | ROS 2 Jazzy, `rviz2`, `ur_controllers` | `ur5e_calibration.yaml`: UR5e; RViz configs: Both | Verified in Lab 2 |

---

### 1.2 Newly Consolidated Lab 3 Resources (`Final_project/Lab3/rdkdclab3/Lab3_Code/`, Git-Ignored)

*Consolidated from read-only audit `OWNER-20261212T095305+0800-2b791994` (`VER-013`). Treat numerical functions as user-supplied prior lab code (source/authorship not independently verified); original files remain untouched and Git-ignored (note nested `Lab3/rdkdclab3/.git` inside the ignored folder).*

| Resource / Function | Exact Path | Signature & Known Purpose | Dependencies | Robot Compatibility & Warnings (`ISS-009`) | Observed Verification Status |
| --- | --- | --- | --- | --- | --- |
| `urFwdKin.m` | `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab3/rdkdclab3/Lab3_Code/urFwdKin.m` | `gst = urFwdKin(q, type)` — Analytical FK, documented `tool0` in `base_link`, `6x1` rad → `4x4` SE(3) | `SKEW3.m`, MATLAB `expm` | **UR5e hardcoded** (`L = [0.1625 0.425 0.3922 0.1333 0.0997 0.0996]` m, matching magnitude of installed `ur5e/default_kinematics.yaml`); **WARNING: accepts `type` but ignores it** (commented UR5 lengths inactive) | **Available, UNVERIFIED for final project** (historical `lab3_output.txt` compares FK vs. TF, NOT instructor IK; provenance unlinked to current source revision) |
| `urBodyJacobian.m` | `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab3/rdkdclab3/Lab3_Code/urBodyJacobian.m` | `J = urBodyJacobian(q, type)` — `6x6` Body Jacobian, columns ordered **`[v; w]`** | `SKEW3.m`, MATLAB `expm` | **UR5e hardcoded**; **WARNING: ignores `type`**; **TWIST ORDER WARNING**: uses **`[v; w]`** (opposite of Lab 1–2 `SKEW6`/`EXPCF` `[w; v]`) | **Available, UNVERIFIED for final project** (must be numerically verified by Member C against aligned FK) |
| `urRRcontrol.m` | `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab3/rdkdclab3/Lab3_Code/urRRcontrol.m` | `[finalerr, hist] = urRRcontrol(gdesired, K, ur, type)` — Single-goal Resolved-Rate pose-control baseline (`Tstep=0.2`, `vth=0.002`, `wth=0.01`, `sth=0.01`, returns `-1` on failure/singularity) | `urFwdKin`, `urBodyJacobian`, `getXi`, `FINV`, `manipulability`, `ur5_interface`, live ROS 2 stack | UR5e via dependencies; `[v; w]`; **UNIT WARNING**: `finalerr` in **cm** while `hist` position error in **m**; lacks table/joint-limit safety checks; commands motion (**NOT executed by agent**) | **Available, UNVERIFIED for final project** (supplied `lab3_output.txt` has warning line-number drift vs. current source) |
| `getXi.m` | `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab3/rdkdclab3/Lab3_Code/getXi.m` | `xi = getXi(g)` — SE(3) logarithm returning `6x1` unnormalized twist **`[v; w]`** (angle already included, handles small angles & near-$\pi$) | `SKEW3.m`, MATLAB core | Generic SE(3); **TWIST ORDER WARNING**: outputs **`[v; w]`** (incompatible with Lab 1–2 `EXPCF`/`SKEW6` `[w; v]` without conversion!) | **Available, UNVERIFIED for final project** |
| `manipulability.m` | `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab3/rdkdclab3/Lab3_Code/manipulability.m` | `mu = manipulability(J, measure)` — Computes `'sigmamin'`, `'detjac'`, or `'invcond'` via `svd`/`det` | MATLAB core (`svd`, `det`) | Generic; scaling depends on Jacobian units/convention | **Available, UNVERIFIED for final project** |
| `FINV.m`, `SKEW3.m` (Lab 3 copies) | `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab3/rdkdclab3/Lab3_Code/{FINV,SKEW3}.m` | Rigid-transform inverse & 3-vector skew matrix | MATLAB core | Generic SE(3)/so(3); **DUPLICATE / PATH-SHADOWING WARNING (`ISS-009`)**: match `Final_project/Lab1` copies but differ bytewise from `Lab2_Work` copies | Available; designate ONE canonical copy in `INTERFACES.md` |
| `lab3.m`, `lab3_output.txt`, `lab3_c.png`, `lab3_e.png` | `/home/ubuntu/DDBRO/RDKDC/Final_project/Lab3/rdkdclab3/Lab3_Code/` | Prior Lab 3 test script (FK-vs-TF, Jacobian, helpers, RR test), historical text log & plots | All Lab 3 files + ROS 2 simulation | Declared UR5e; `lab3.m` commands robot motion (**NOT executed by agent**); **NOT** the instructor FK-vs-IK Test Function | **Historical log only** (warning line numbers differ from current files; cannot certify current code or physical safety) |

---

### 1.3 Lab 1 & Lab 2 SE(3) / SO(3) Math Utilities & Visualization Helpers

| Function | Exact Path(s) | Known Purpose | Dependencies | Warnings / Notes (`ISS-009`) | Observed Verification Status |
| --- | --- | --- | --- | --- | --- |
| `ROTX.m`, `ROTY.m`, `ROTZ.m`, `EXPCR.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/` *(identical to `Lab1_Work`)*;<br>`/home/ubuntu/DDBRO/RDKDC/Final_project/Lab1/Lab1_Code/` *(Git-ignored)* | Elementary rotations & Rodrigues exponential map | Core MATLAB (`SKEW3.m`) | Duplicate names across folders — pick ONE canonical helper directory | Verified in Lab 1 & Lab 2 |
| `SKEW6.m`, `EXPCF.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/` & `Final_project/Lab1/Lab1_Code/` | 6×1 twist → $\mathfrak{se}(3)$ & closed-form SE(3) exponential | `SKEW3.m`, `EXPCR.m` | **TWIST ORDER WARNING**: use **`xi = [w; v]`** — opposite of `Lab3` `urBodyJacobian`/`getXi` (`[v; w]`)! | Verified in Lab 2 (`EXPCF` vs `expm` error `2.81e-15`) |
| `EULERXYZ.m`, `EULERXYZINV.m` | `Lab2_Work/Lab2_Code/` vs. `Final_project/Lab1/Lab1_Code/` | Euler XYZ conversion & inverse | `ROTX/Y/Z.m` | **DIFFERENCE**: `Final_project/Lab1` uses `[a b c]` → `Rx(a)Ry(b)Rz(c)`; `Lab2_Work` reverses `[psi theta phi]` → `Rx(phi)Ry(theta)Rz(psi)` | Do NOT mix on MATLAB path |
| `lab2_robot_poses.m`, `lab2_target_markers.m`, `plotf..plotv4.m` | `/home/ubuntu/DDBRO/RDKDC/Lab2_Work/Lab2_Code/` | URDF-based FK (`rigidBodyTree`), RViz target markers, instructor 3D frame plotting | Robotics System Toolbox / ROS Toolbox / Core MATLAB | `lab2_robot_poses.m` is URDF-based, not analytical DH/PoE FK | Verified in Lab 2 (`RESULTS_SUMMARY.json`) |

---

### 1.4 Course Documentation & Setup References

- `/home/ubuntu/DDBRO/RDKDC/Final_project/FinalProject_RDKDC_2026F.pdf` — Official 6-page Fall 2026 final project handout (restricted, Git-ignored; extracted in `project_memory/REQUIREMENTS.md`, `VER-004`).
- `/home/ubuntu/DDBRO/RDKDC/ShellScripts/{rdkdc_laptop_jazzy,rdkdc_laptop_with_ros_jazzy,rdkdc_wyman}.sh` — Course environment setup references (read-only).
- `/home/ubuntu/DDBRO/RDKDC/course_codes/` — Verified empty (`VER-009`).

---

## 2. Resources STILL MISSING (Not Found Under `/home/ubuntu/DDBRO/RDKDC/` or `/home/ubuntu/rdkdc_ws/`)

*(Updated after Lab 3 consolidation — `urFwdKin.m`, `urBodyJacobian.m`, `urRRcontrol.m`, `getXi.m`, and `manipulability.m` have been recovered locally above; a separate Spatial Jacobian file is NOT automatically mandatory if the team approves Body Jacobian consistently.)*

| Still-Missing Resource | Referenced in `FinalProject_RDKDC_2026F.pdf` | Impact & Owner |
| --- | --- | --- |
| **Official `urInvKin.m` (or `ur5InvKin.m`)** | Pages 3–5: instructor-provided IK taking `(g06, "ur5"|"ur5e")` → `6 x 8` joint solutions | **HARD BLOCKER** for `TASK-012` (IK mode) — Members A & B to obtain from Canvas/instructor/TAs (do NOT substitute unofficial IK without approval) |
| **Instructor FK-vs-IK Test Function** | Page 4: *"Test Function included in the Lab files that will allow you to see the scale of the errors between your forward kinematic implementation and this inverse kinematic implementation."* | Required for `TASK-008` (`REQ-SW-06`) — Members A & B to obtain |
| **Official Lab 3 Handout PDF** | Page 4: *"For the UR5e, the frames are defined the same but the link dimensions are different. Please refer back to Lab 3 for more."* | Needed to cross-check exact instructor-specified UR5e parameters & Fig. 2 referenced in `urFwdKin.m` |
| **Ryan Keating (2014), *UR5 Inverse Kinematics* `[1]`** | Pages 4, 6: D-H convention and `base_link` → `tool0` frame definitions | Needed to confirm exact D-H alignment (`REQ-FRM-01`–`02`) |
| **Student-Authored Final Project Code (`ur_project.m` & project modules)** | Page 5: main ROS 2 script selecting IK or RR + modular helpers | To be independently authored by Members A, B, C, D after `INTERFACES.md` approval |

## Lab 3 qualification update — 2026-12-13 (VER-015)

Qualification status per [LAB3_QUALIFICATION_AUDIT.md](LAB3_QUALIFICATION_AUDIT.md): getXi, FINV, SKEW3, manipulability QUALIFIED (function level); urFwdKin, urBodyJacobian, ur5_interface PARTIALLY_QUALIFIED; urRRcontrol, tf_frame UNVERIFIED; official urInvKin/ur5InvKin/FK-vs-IK Test Function re-searched in /home/ubuntu/DDBRO and /home/ubuntu/rdkdc_ws — still missing. Member C's kinematicsUR5e is numerically identical to Lab 3 FK/Jacobian.

## IK resource recovery update — 2026-12-13 (VER-017)

- Recovered locally (Git-ignored `ur5InvKin/ur5InvKin/`): `ur5InvKin.m` (1-arg, UR5 hardcoded, Long Qian / Jakub Piwowarczyk 2023-12-05 — **`FAILED` for UR5e**, `PARTIALLY_QUALIFIED` for UR5), `DH.m` (`QUALIFIED`, requires `ROTX`/`ROTZ`), `test_ur5InvKin.m` (`PARTIALLY_QUALIFIED`, offline). Full audit in [IK_QUALIFICATION_AUDIT.md](IK_QUALIFICATION_AUDIT.md).
- Still missing locally: 2-arg UR5e-capable `urInvKin(g06, "ur5"|"ur5e")` (per `REQ-SW-04`), `UR5_Inverse_Kinematics.pdf` (Keating `[1]`), and official Lab 3 handout.

## Member B Local Delivery Update — 2026-12-13 (`VER-021`, `DEC-011` UR5 Target)

- **Received locally (untracked, kept out of public Git)**: `member_b_ik/` (39 files; combined manifest SHA-256 `2fbb72042f33bd732295aded5df8a026229f9de8c3cd3c696958ca49cb8d5a83`; full inventory & review in [REVIEW_MEMBER_B_2026-12-13.md](REVIEW_MEMBER_B_2026-12-13.md)).
- **Core modules (`+rdkdc_ik/`, **`CONDITIONALLY_ACCEPTED`**)**: `model.m` (UR5 nominal FK + `[v; ω]` Body Jacobian + DH origins — reusable by A/B/C), `inverse.m` (2-arg UR5 wrapper over bundled 2023 `ur5InvKin.m`), `select.m`, `plan.m`, `follow.m`, `state.m`, `tool0.m`, `pivot.m`, `checkConfig.m`, `pose.m`, `jointOrder.m`, plus `ur5FwdKin.m`, `setup_member_b.m`, `README.md`, `INTERFACE.md`, `METHOD.md`, offline tests (`run_member_b_tests.m`, `tests/*.m`), and isolated UR5 URDF TF replay (`tests/replay_tf.{py,sh}`).
- **Bundled dependencies (`member_b_ik/deps/`)**: `ur5InvKin.m`, `DH.m`, `test_ur5InvKin.m` are byte-identical to Git-ignored `ur5InvKin/ur5InvKin/*`; `ROTX.m`/`ROTZ.m` are 4-line mathematically equivalent copies (3rd bytewise variant). **Do NOT commit `member_b_ik/` to public Git.**
- **Still missing locally**: `UR5_Inverse_Kinematics.pdf` (Keating `[1]`), official Lab 3 handout, official Fall 2026 TA confirmation of 2023 `ur5InvKin.m` (`ISS-004`), sibling `member_b_handoff/lab` referenced by `check_team_integration.m`, physical Pen Gripper/workbench measurements, and student-authored `ur_project.m` + Position-Mode `io` adapter.
