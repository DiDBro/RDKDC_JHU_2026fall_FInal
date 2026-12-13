# Shared Technical Interface Agreement

Status: **DRAFT — UNFILLED / UNAPPROVED** · Updated: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0`

> **Governance Rule (`AGENTS.md` Sec. 2, 3, 7)**: This agreement records **human-approved technical decisions**; AI-assisted proposals are permitted under the current AGENTS.md Section 2 / DEC-009 scope but are never automatically approved. No value in the approval tables below is approved until all affected human team members and the Project Lead (Di Xiao) explicitly review, fill in, and sign off. **Existing observations in Section 1 are verified evidence to consult — NOT adopted interface decisions.**

---

## 1. Verified Observations (Consult Only — NOT Approved Decisions)

These facts were directly observed during read-only inspections (`VER-004`, `VER-008`, `VER-009`, `VER-010`, `VER-013`) and must be reconciled by the human team before freezing Section 2–4:

1. **Robot Model & Geometry Observations**:
   - ROS 2 workspace `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/` includes both `ur5_simulation.launch.py` / `ur5_interface.launch.py` (`ur_type: ur5`) and `ur5e_simulation.launch.py` / `ur5e_interface.launch.py` (`ur_type: ur5e`).
   - `Lab3/rdkdclab3/Lab3_Code/{urFwdKin.m,urBodyJacobian.m}` declare `type` (`"ur5"` or `"ur5e"`), **but ignore `type` in executable statements** and hardcode UR5e link lengths `L = [0.1625 0.425 0.3922 0.1333 0.0997 0.0996]` m (matching magnitude of `/opt/ros/jazzy/share/ur_description/config/ur5e/default_kinematics.yaml`; commented UR5 lengths are inactive).
   - `FinalProject_RDKDC_2026F.pdf` Page 4 Fig. 5a shows UR5 dimensions and directs students to Lab 3 for UR5e dimensions; physical demo hardware (`ur5` vs. `ur5e`) is unconfirmed (`AMB-06`).
2. **Coordinate Frame & Tool Offset Observations**:
   - `FinalProject_RDKDC_2026F.pdf` Pages 4–5 state `urInvKin.m` expects `g06` (`base_link` → `tool0`, Keating `[1]` D-H convention), and `Lab3` `urFwdKin.m` documents `tool0` in `base_link`.
   - End-effector choice (bare `tool0` vs. pen gripper `pen_tip`) is unresolved (`AMB-04`); Fig. 4a nominal pen length `122.28 mm` is explicitly marked **`SHOULD MEASURE`**.
3. **Twist Ordering & Unit Conflicts (`ISS-009`)**:
   - `Lab3` `urBodyJacobian.m` and `getXi.m` pack twists as **`[v; w]`** (matching Murray–Li–Sastry).
   - `Lab1/` and `Lab2_Work/` `SKEW6.m` and `EXPCF.m` pack twists as **`[w; v]`** (opposite ordering!).
   - `Lab3` `urRRcontrol.m` returns `finalerr` in **cm** while storing history position error in **m**.
4. **Duplicate Helper Filenames & MATLAB Path-Shadowing Hazard (`ISS-009`)**:
   - `ur5_interface.m` (actual class name — PDF prints `ur_interface`) is byte-identical across `rdkdc_ws`, `Lab1_Work`, `Lab2_Work`, and `Lab3`.
   - `tf_frame.m` in `Lab3` matches `rdkdc_ws` but **differs** from `Lab2_Work` (direct-TF variant).
   - `SKEW3.m` and `FINV.m` in `Lab3` match `Final_project/Lab1` but differ bytewise from `Lab2_Work`; `EULERXYZ.m` in `Final_project/Lab1` differs in angle ordering from `Lab2_Work`.
5. **Interface & Environment Observations**:
   - `ur5_interface.m` joint order: `shoulder_pan_joint`, `shoulder_lift_joint`, `elbow_joint`, `wrist_1_joint`, `wrist_2_joint`, `wrist_3_joint`; `home = [0 -pi 0 -pi 0 0]'/2`; `speed_limit = 0.25`.
   - Default `python3` in `PATH` is Conda Python `3.13.11`, while ROS 2 Jazzy targets `/usr/bin/python3` (`3.12.3`).
   - Required simulation error metrics (`FinalProject_RDKDC_2026F.pdf` Page 6, `REQ-ERR-01`): $d_{SO(3)} = \sqrt{\operatorname{tr}((R - R_d)(R - R_d)^\top)}$ and $d_{\mathbb{R}^3} = \|\mathbf{r} - \mathbf{r}_d\|$ at start & target poses (Page 6 says *"all three algorithm cases"* vs. 2 methods on Pages 1/3/5 — `AMB-01`).

---

## 2. Concise Human Approval Checklist (Complete & Freeze Before Parallel Coding)

All four team members (Di Xiao, Chuhan Zhang, Zixuan Chen, Ruihan Zhang) must explicitly decide and check off every item below before marking this agreement `APPROVED`:

- [ ] **1. Target Robot Model (`AMB-06`)**: Confirm `"ur5"` vs. `"ur5e"` for both RViz simulation and physical lab demo; confirm whether FK/Jacobian must branch on `type` or target one confirmed model.
- [ ] **2. Coordinate-Frame Definitions (`REQ-FRM-01`–`04`, `AMB-04`)**: Confirm `base_link` → `tool0` convention (matching official `urInvKin.m` / Keating `[1]`), whether bare `tool0` or pen gripper (`pen_tip`) is used, and record physically measured $g_{\text{tool0},\text{pen\_tip}}$ if pen gripper is used.
- [ ] **3. Twist Ordering (`ISS-009`)**: Freeze ONE team-wide twist convention (`[v; w]` as in Lab 3 & Murray–Li–Sastry, OR `[w; v]` as in Lab 1–2) and ban mixing incompatible helpers.
- [ ] **4. Canonical MATLAB Helper Resources (`ISS-009`)**: Designate ONE canonical helper directory/set for `ur5_interface.m`, `tf_frame.m`, `SKEW3.m`, `FINV.m`, `ROTX/Y/Z.m`, etc. so MATLAB path shadowing cannot occur.
- [ ] **5. Cross-Module Function Interfaces**: Approve exact filenames, input/output types, shapes, units, coordinate frames, and failure returns for `ur_project.m`, FK, IK + selector, Jacobian, RR control, trajectory/safety, and error logging.
- [ ] **6. Units & Joint Ordering**: Freeze consistent SI units across all functions (meters `m`, radians `rad`, seconds `s` — resolving `urRRcontrol.m` cm-vs-m mismatch) and confirm `6x1` joint vector ordering matching `ur5_interface.joint_names`.
- [ ] **7. Approved Safety Constraints (`REQ-SAFE-01`, `AMB-07`)**: Record human-approved / lab-measured table height $z_{\min}$ in `base_link`, joint angle limits, joint velocity cap (`<= ur5_interface.speed_limit`), singularity threshold ($\sigma_{\min}(J)$), home pose $q_{\text{home}}$, and abort/stop behavior.
- [ ] **8. Verification Requirements (`REQ-SIM-01`, `REQ-ERR-01`, `AMB-01`)**: Confirm control modes required (`AMB-01`), official FK-vs-IK Test Function acceptance tolerance, RViz test pose set (`gst1`, `gst2` + workbench poses), `results/` logging format, and Hardware Safety Gate H1 criteria (acknowledging RViz ≠ physical collision safety).

---

## 3. Conventions & Assumptions Table (Unfilled — Pending Human Decisions)

| Agreement Topic | Human-Approved Value | Source / Evidence | Responsible Human | Approval / Revision |
| --- | --- | --- | --- | --- |
| Robot model (`ur5` / `ur5e`) and applicable geometry | `TBD` | `TBD` (confirm `AMB-06`, Lab 3 / Keating `[1]`) | Member A, B | Pending |
| Coordinate-frame definitions (`base_link`, `tool0`, `S`, `T`) | `TBD` | `TBD` | Member B | Pending |
| Transformation direction & composition notation | `TBD` | `TBD` | Member B, C | Pending |
| Twist component ordering (`[v; w]` vs. `[w; v]`) | `TBD` | `TBD` (resolve `ISS-009`) | Member B, C | Pending |
| Jacobian convention (Body $J_b$ vs. Spatial $J_s$) & frame | `TBD` | `TBD` | Member C | Pending |
| Canonical MATLAB helper set & path policy | `TBD` | `TBD` (resolve `ISS-009`) | Member A, B, C | Pending |
| Joint ordering, vector shape & zero reference | `TBD` | `TBD` | Member A, B, C | Pending |
| Linear, angular, and time units (SI `m`, `rad`, `s`) | `TBD` | `TBD` (resolve `urRRcontrol` cm vs. m) | All | Pending |
| Tool configuration (bare `tool0` vs. `pen_tip`) & measured offsets | `TBD` | `TBD` (confirm `AMB-04`, physically measure) | Member A, B | Pending |
| Control algorithm scope (RR + IK vs. 3rd case) | `TBD` | `TBD` (confirm `AMB-01` with TAs) | Member A, C | Pending |
| Safety assumptions, limits ($z_{\min}$, joints, speed, singularity) & abort rule | `TBD` | `TBD` (measure lab workbench) | Member A, B, C | Pending |
| Simulation / hardware boundary & Hardware Safety Gate H1 | `TBD` | `TBD` (`AGENTS.md` Sec. 8; RViz ≠ physical safety) | Member A, D | Pending |
| Verification criteria, `results/` schema & acceptance authority | `TBD` | `TBD` (`REQ-ERR-01`) | Member D, A | Pending |

---

## 4. Cross-Module Function Interface Agreement (Unfilled)

| Module / Function Signature | Primary Owner | Input Types, Shapes, Units, Frames | Output Types, Shapes, Units, Frames | Failure Behavior | Dependencies | Verification Evidence | Approval |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `ur_project.m` (`REQ-SW-01`) | Member A (Di Xiao) | `TBD` | `TBD` | `TBD` | `TBD` | `TBD` | Pending |
| Analytical FK (`TBD`) | Member B (Chuhan Zhang) | `TBD` | `TBD` | `TBD` | `TBD` | `TBD` | Pending |
| IK Wrapper & "Best" Selector (`TBD`) | Member B (Chuhan Zhang) | `TBD` | `TBD` | `TBD` | Official `urInvKin.m` | `TBD` | Pending |
| Tool Transform Helper (`TBD`, if pen gripper used) | Member B (Chuhan Zhang) | `TBD` | `TBD` | `TBD` | `TBD` | `TBD` | Pending |
| Jacobian (`TBD`) | Member C (Zixuan Chen) | `TBD` | `TBD` | `TBD` | `TBD` | `TBD` | Pending |
| Resolved-Rate Controller (`TBD`) | Member C (Zixuan Chen) | `TBD` | `TBD` | `TBD` | `TBD` | `TBD` | Pending |
| Push-and-Place Trajectory & Safety Checker (`TBD`) | Member A (Di Xiao) | `TBD` | `TBD` | `TBD` | `TBD` | `TBD` | Pending |
| Pose Error & Results Logger (`TBD`) | Member D (Ruihan Zhang) | `TBD` | `TBD` | `TBD` | `TBD` | `TBD` | Pending |

---

## 5. Human Approval & Change Record

| Role | Assigned Member | Sign-Off Status | Date | Revision / PR Ref |
| --- | --- | --- | --- | --- |
| **Member A (Project Lead & Integration)** | Di Xiao | `PENDING` | `TBD` | `TBD` |
| **Member B (Kinematics & IK)** | Chuhan Zhang | `PENDING` | `TBD` | `TBD` |
| **Member C (Diff. Kin. & RR Control)** | Zixuan Chen | `PENDING` | `TBD` | `TBD` |
| **Member D (Simulation, Verification & Docs)** | Ruihan Zhang | `PENDING` | `TBD` | `TBD` |

Coordinate every interface revision through a Pull Request before implementation; adoption requires approval from the Project Lead (Di Xiao) and all affected human owners.

## 6. Phase 2 Review Queue — MA-20261212T110459+0800-ebecba78

**Status remains DRAFT / UNAPPROVED.** This section classifies evidence and proposals; it does not fill the agreement tables or check any approval boxes.

| Classification | Current record | Required next action / human owner |
| --- | --- | --- |
| Verified existing resource conventions (VER-013) | Lab 3 FK/Jacobian use fixed UR5e geometry despite a type argument; FK documents tool0 in base_link; Body Jacobian/getXi use [v; omega]. These observations do not establish final-project correctness. | B/C reuse the audit, document intended applicability and supply revision-bound verification. |
| Conflicting existing conventions (ISS-009) | Lab 1–2 twist ordering differs; RR finalerr is cm while history position error is m; duplicate helper names include differing implementations. | B/C reconcile contracts; A/B/C review canonical paths; D reviews logging units. No helpers/path changed here. |
| Human-reported model confirmation | Di Xiao answered UR5e and then “TA confirmed” during this session. This is owner-reported TA confirmation, not independently inspected TA correspondence; separate simulation/hardware scope was not explicit. | A records applicable simulation/demo scope; B/C verify geometry/frame applicability. Tool choice remains unanswered. |
| Owner-approved candidates, awaiting team approval | Di Xiao explicitly agreed to propose [v; omega] and m/rad/s for B/C/D review. Approval covers submitting the proposal only. | B/C/D review and acknowledge; record row-specific human sign-off before adoption. |
| Proposals still to be supplied by humans | Exact transformation/frame notation, Jacobian representation, joint shape/order/zero reference, function contracts/failures, canonical helper paths, verification tolerances and safety constraints. | Assigned module owners prepare proposals; A coordinates cross-module review. No agent-assigned values. |
| Missing instructor clarification/resources | Official IK/test/reference materials; two-vs-three method ambiguity; tool requirement; teaching wording; acceptance authority; team/demo details and transcript packaging. | A sends the prepared questions in members/member_a/HANDOFF.md §3. |

**Interactive approval process:** owner answers are recorded with scope/source in DECISIONS; affected owners propose rows in their own notes/PRs; A and affected humans explicitly approve each row with date/revision; all required sign-offs precede full agreement approval. Silence, resource defaults and prior test logs do not count as approval. Independent preparation and explicitly scoped offline checks may proceed while approval is pending; shared implementation contracts must not be silently adopted.

## 7. Additional Verified Observations (`VER-015`–`VER-018`, Consult Only — NOT Approved)

- **DH-to-POE convention (`VER-017`/`VER-018`)**: `DH.m` with `alpha = [pi/2, 0, 0, pi/2, -pi/2, 0]` and **`theta1 + pi` adjustment** matches Lab 3 `urFwdKin.m` and Member C `kinematicsUR5e` to `1.387e-15` (UR5e lengths). Unadjusted DH is not equivalent.
- **Canonical helpers (`VER-016`/`VER-018`)**: `ROTX`/`ROTZ`/`SKEW3` are mathematically identical between `Final_project/Lab1` and `Lab1_Work`; `rdkdc_ws` `ur5_interface.m` and `tf_frame.m` match `Lab3_Code` byte-for-byte. Still requires human selection of ONE canonical folder.
- **ROS 2 bridge & RViz (`VER-016`/`VER-018`)**: `ur_mid_control` position mode has no deadman/cancel/`enforce_command_limits: false`; velocity mode has 1 s deadman + `MAX_ACCEL=0.5`. `ur5e_interface.launch.py` loads `ur5e_calibration.yaml` (~0.3–0.7 mm delta vs nominal sim). `frame_publisher` rebroadcasts `/tf` every 1500 ms.
- **IK hazard (`VER-017`)**: Legacy `ur5InvKin.m` is UR5-only (`FAILED` for UR5e), truncates imaginary outputs via `real()`, and produces NaNs at `theta5=0`.
- **Driver & Freedrive Boundaries (`VER-019`)**: `ur_control.launch.py` omits `urscript_interface`/`dashboard_client`/`controller_stopper` in mock-hardware simulation (`ur_project.m` needs sim-vs-hw teaching switch). `ur5e_interface.launch.py` passes `controller_config_file` (ignored by Jazzy `ur_control.launch.py`'s `controllers_file`), leaving default JTC `0.2/0.1 rad` tolerances and `enforce_command_limits: false`. `ur5_interface` constructor requires `velocity_control:=true`.
- **`rdkdc_rr` Contract Alignment (`VER-019`)**: `step.m` handles `cfg.tool` for both FK & body Jacobian and computes `rotationErrorFro` matching `REQ-ERR-01` $d_{SO(3)}$. Member A's adapter must enforce `cfg.maxSpeed <= 0.25`, `io.read()` timeout/freshness, full-segment $z_{\min}$ in `cfg.segmentSafe`, and position-mode `io.stop()` semantics.

## 8. Confirmed Owner Decisions (`DEC-011`) & `VER-020` Updates (Awaiting All-Member Sign-Off — Agreement Remains DRAFT)

> **Governance Reminder**: `DEC-011` records owner decisions from Di Xiao (Project Lead) superseding earlier conflicting assumptions (`DEC-008`). Section 2 checklist boxes and Sections 3–5 agreement tables remain **DRAFT / UNAPPROVED** until all affected human owners (Members A, B, C, D) review and sign off.

- **Confirmed Owner Scope (`DEC-011`)**:
  - **Robot Model**: **UR5** (NOT UR5e) for RViz simulation and physical demonstration; canonical nominal kinematics from `/opt/ros/jazzy/share/ur_description/config/ur5/default_kinematics.yaml` (`L = [0.089159, 0.425, 0.39225, 0.10915, 0.09465, 0.0823]` m, matching `ur5InvKin.m`; do NOT use PDF Fig. 5a rounded values).
  - **End-Effector**: **Pen Gripper** (`pen_tip` frame); `g_tool0_pen` must be physically measured (`122.28 mm` is provisional drawing nominal only); Member B IK wrapper inverts `g_tool0_pen` before `ur5InvKin`, Member C RR applies `cfg.tool` to FK and Body Jacobian.
  - **Control Methods & Command Mode**: **RR and IK**, both in **Position Mode** (`ur5_interface.move_joints` → `rdkdc/joint_pos_msg` → `joint_trajectory_controller/joint_trajectory`); Page 6 third algorithm case (`AMB-01`) remains pending TA clarification.
  - **Requested Speed Scaling**: **20% (`0.20`)**, subject to strict non-override of `ur5_interface.speed_limit = 0.25 rad/s` and stricter lab limits (`ISS-013`).
- **Verified UR5 Driver & Parameter Qualification Evidence (`VER-020`, [UR5_PARAMETER_QUALIFICATION.md](UR5_PARAMETER_QUALIFICATION.md))**:
  - UR5 `controller_manager` rate is **125 Hz** (`ur5_update_rate.yaml`); `ur_macro.xacro:278–286` confirms fixed `rpy="0 0 pi"` `base_link`→`base_link_inertia` explaining `theta1+pi` DH-to-POE alignment.
  - `rdkdc` UR5 launches run **unscaled** `joint_trajectory_controller` (`enforce_command_limits: false`, `trajectory: 0.2 / goal: 0.1 rad`); Jazzy JTC discards empty topic trajectories (`#902`); Position-Mode stop, cancel, timeout, and completion semantics remain **UNVERIFIED**.
  - Unmodified Lab 3 `urFwdKin.m`, `urBodyJacobian.m`, and Member C `kinematicsUR5e.m` are **INCOMPATIBLE** with UR5 and require UR5 models before integration.
- **Required Human Sign-Off Actions**: Members B, C, and D review `DEC-011` and `UR5_PARAMETER_QUALIFICATION.md`, propose exact function signatures / canonical helper path / UR5 tolerances in their PRs, and complete the 8-item Human Approval Checklist (Section 2) before freezing Sections 3–5.

## 9. Member B Deliverable Interface Observations (`VER-021`, Consult Only — Agreement Remains DRAFT)

- **Shared UR5 Kinematics Candidate (`+rdkdc_ik/model.m`, verified `VER-021`)**: `[T, Jb, points] = rdkdc_ik.model(q)` provides nominal UR5 FK (`base_link`←`tool0`, `default_kinematics.yaml` exact 6-digit match, `ur_macro.xacro` `theta1+pi`, `≤5.06e-11 m` vs. Jazzy UR5 URDF across 793 poses, `≤1.92e-14 rad` vs. `test_ur5InvKin`) and `[v; ω]` Body Jacobian (`4.08e-10` vs. central FD). Directly drop-in compatible with Member C's `+rdkdc_rr` (`cfg.model = @rdkdc_ik.model`), eliminating duplicate UR5 models.
- **Unified Position-Mode Callback & Tool Contract**: Both Member B (`rdkdc_ik.follow(targets, cfg, io)`) and Member C (`rdkdc_rr.follow(targets, cfg, io)`) use the identical 4-callback `io = struct('read','move','wait','stop')`, `cfg.segmentSafe(qFrom, qTo, dt)`, `cfg.tool` (`tool0`←`pen_tip`), SI units (`m`, `rad`, `s`), and `ur5_interface.joint_names` ordering (helper `rdkdc_ik.jointOrder` reusable in Member A's `io.read()`). Both log `REQ-ERR-01` `positionErrorM` and `rotationErrorFro` for Member D.
- **Interface Caveats Requiring Human Alignment Before Freeze (`ISS-014`)**: (1) `RB-01` fixed shoulder `O_1` height (`0.089159 m`) coupled to scalar `zMin` in `state.m:14`; (2) `RB-02` dense single-point `follow` vs. multi-waypoint `plan` smoothness/spline peak speed on `ur5_interface.move_joints`; (3) `RB-03` non-singular team `"home"` (cannot start from singular `ur5_interface.home`); (4) `RB-04` realistic RViz/hardware tolerances (not `1e-5 m`); (5) idempotent `io.stop()` when idle (`RB-07`); (6) canonical `ROTX`/`ROTZ` path selection (`deps/{ROTX,ROTZ}.m` is a 3rd bytewise copy). Sections 2–5 remain **DRAFT / UNAPPROVED** pending all-member human sign-off (`ISS-010`).
