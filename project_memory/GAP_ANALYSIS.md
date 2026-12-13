# Requirement Coverage and Gap Analysis

- **Last Updated**: 2026-12-12T10:32:00+08:00
- **Session**: `OWNER-20261212T103200+0800-02811af0` (updated after consolidating local `Lab3/rdkdclab3/` audit, `VER-013`)
- **Inputs**: `project_memory/REQUIREMENTS.md` (`VER-004`), `project_memory/RESOURCE_INVENTORY.md` (`VER-009`, `VER-010`, `VER-013`), `environment/ENVIRONMENT_STATUS.md` (`VER-008`).
- **Academic Integrity Notice**: This analysis identifies coverage gaps and conceptual study/implementation topics only; it does **not** supply assignment-specific solution algorithms, pseudocode, or code (`AGENTS.md` Section 2).

---

## Classification Key

- **`AVAILABLE`**: Supporting tools/resources exist and are verified ready for use.
- **`AVAILABLE_BUT_UNVERIFIED`**: Supporting resources exist on disk, but have not yet been verified for this project's target configuration/hardware/revision.
- **`PARTIALLY_AVAILABLE`**: Some building blocks exist, while key required components remain absent, unverified, or unimplemented.
- **`MISSING`**: Required instructor-provided files or student implementations are not present under `/home/ubuntu/DDBRO/RDKDC/` or `/home/ubuntu/rdkdc_ws/` (may exist elsewhere).
- **`BLOCKED`**: Cannot be finalized until an external ambiguity, TA/instructor decision, human approval, or missing resource is resolved.

---

## 1. Requirement-by-Requirement Coverage Matrix (Updated Post-Lab 3 Consolidation)

| Req ID | Requirement Summary | Primary Owner | Status | Supporting Resources Present | Remaining Gap / Blocker |
| --- | --- | --- | --- | --- | --- |
| `REQ-DL-01`–`03` | Deadlines (due Wed 12/16/2026 midnight ET; live demo presumably 12/16/2026) | Member A | **`BLOCKED`** | Official dates recorded in `REQUIREMENTS.md` | Exact demo time slot and official `TEAM#` unconfirmed (`AMB-08`) |
| `REQ-AI-01`–`02` | Copyright protection & submit all AI prompts/answers as PDF | Member D | **`PARTIALLY_AVAILABLE`** | `.gitignore` blocks PDFs, `Lab1/`, `Lab3/`, and transcripts; local `ai_records/` logged | Need complete client exports across all 4 members, Turn 4 (`S004`) revoked-token redaction, and TA confirmation on PDF bundling (`AMB-10`, `ISS-005`) |
| `REQ-OBJ-01`–`05` | Push-and-place task: teach `(1)`, push ~3 cm to `(end)`, compute `(2)` from `(end)`, return push, start/end at `"home"` in $SE(3)$ | Member A | **`PARTIALLY_AVAILABLE`** | `ur5_interface.m` (`home`, freedrive/ROS methods), Lab 1–3 $SE(3)$ utilities (`urFwdKin.m`, `FINV.m`, `getXi.m`, `EXPCF.m`, etc.) | Student must independently implement `ur_project.m` workflow, `(end)→(2)` computation, and workbench/cube geometry (`AMB-02`, `AMB-03`, `AMB-09`); resolve twist-ordering & helper shadowing (`ISS-009`) |
| `REQ-OBJ-06` & `REQ-FRM-04` | End-effector choice & `tool0` ↔ `pen_tip` rigid-body transform | Member B (with A) | **`BLOCKED`** | Fig. 4a nominal dimensions (`[49]`, `[46]`, `[122.28] mm SHOULD MEASURE`); `FINV.m`, `ROTX/Y/Z.m` | Confirm bare `tool0` vs. pen gripper (`AMB-04`); if pen gripper is used, physically measure exact tip offset in lab and implement transform compounding |
| `REQ-CTL-01` | Support both RR and IK control modes selectable in `ur_project.m` | Member A | **`PARTIALLY_AVAILABLE`** | `ur5_interface.m` (`move_joints`, `move_joints_vel`, `activate_*_control`), `Lab3` `urRRcontrol.m` baseline | `ur_project.m` not yet implemented; IK mode blocked on missing `urInvKin.m`; clarify `AMB-01` (2 vs. 3 algorithm cases) |
| `REQ-CTL-02` | Resolved-Rate (RR) control using differential kinematics & Jacobian inverse | Member C | **`AVAILABLE_BUT_UNVERIFIED`** | **Recovered in `Lab3`**: `urBodyJacobian.m` (`[v; w]`), `getXi.m` (`[v; w]`), `manipulability.m`, `urRRcontrol.m`, `urFwdKin.m`, `FINV.m`, `SKEW3.m` | **Hazards (`ISS-009`)**: UR5e hardcoded & `type` unused; `urRRcontrol.m` returns `finalerr` in cm vs. `hist` in m; no table/joint-limit safety checks; historical log has line-number drift; needs independent verification & multi-waypoint push-and-place adaptation. *(Note: separate Spatial Jacobian not mandatory if Body Jacobian is approved consistently.)* |
| `REQ-CTL-03` & `REQ-SW-04` | Inverse Kinematics (IK) control via `urInvKin.m` (`6 x 8` output) + "best" solution selection | Member B | **`MISSING`** | `ur5_interface.m`, `Lab3` `urFwdKin.m` | **HARD BLOCKER (`ISS-004`)**: Official instructor-provided **`urInvKin.m`** (or `ur5InvKin.m`, `AMB-05`) is NOT present locally; student must also implement & justify the best-solution selector |
| `REQ-SW-01` | Main script `ur_project.m` for ROS 2 environment | Member A | **`MISSING`** | MATLAB R2025b + ROS Toolbox + `rdkdc_ws` (`VER-008`) | Student must independently implement `ur_project.m` after `INTERFACES.md` approval |
| `REQ-SW-02`–`03` | Use `ur_interface` API & pendant ↔ ROS freedrive teaching workflow | Member A | **`AVAILABLE_BUT_UNVERIFIED`** | `ur5_interface.m` implements `switch_to_pendant_control()`, `get_current_joints()`, `switch_to_ros_control()`, `enable_freedrive()` | Actual class name is `ur5_interface` (not `ur_interface`); physical pendant/freedrive services unverified on real hardware |
| `REQ-SW-06` & `REQ-FRM-01`–`03` | `base_link`→`tool0` frame alignment (Keating `[1]` D-H), UR5 vs. UR5e dimensions (Lab 3), FK-vs-IK Test Function | Member B | **`PARTIALLY_AVAILABLE`** | **Recovered in `Lab3`**: `urFwdKin.m` (UR5e link lengths match `ur5e/default_kinematics.yaml` magnitude; commented UR5 lengths match `ur5` magnitude); PDF Fig. 5a UR5 dimensions | Still **MISSING (`ISS-004`)**: official instructor FK-vs-IK Test Function, official Lab 3 handout, and Keating `[1]`; `urFwdKin.m` ignores `type` (`ISS-009`); physical model unconfirmed (`AMB-06`) |
| `REQ-SIM-01`–`02` | Mandatory RViz simulation testing prior to real robot (sample frames `gst1`, `gst2`) | Member D | **`AVAILABLE_BUT_UNVERIFIED`** | ROS 2 Jazzy, `rviz2`, `ur5_simulation.launch.py`, `ur5e_simulation.launch.py`, `view_robot.rviz`, MATLAB R2025b + ROS Toolbox | `ur5e_simulation` verified in Lab 2; `ur5_simulation` unverified; final project push-and-place RViz tests not yet run; note Conda Python 3.13 vs. ROS 2 Python 3.12 (`ISS-009`) |
| `REQ-SAFE-01`–`03` | Safety checks (table surface, joint limits, singularities, etc.), pendant switching, TA approval for 3rd-party libs | Member A (with B, C) | **`PARTIALLY_AVAILABLE`** | `ur5_interface.m` (`speed_limit = 0.25`), `Lab3` `manipulability.m` (`sigmamin`) | No integrated table-height ($z_{\min}$) or joint-limit safety checker exists yet; numeric limits unmeasured/unapproved (`AMB-07`, `INTERFACES.md`) |
| `REQ-ERR-01` | Report simulation pose errors $d_{SO(3)}$ and $d_{\mathbb{R}^3}$ for start & target locations | Member D | **`PARTIALLY_AVAILABLE`** | Exact formulas recorded in `REQUIREMENTS.md`; `results/` ready | Student must implement & run actual RViz logging for all required modes (clarify `AMB-01` "three algorithm cases") |
| `REQ-DEMO-01` | Supervised live physical UR5(e) demonstration showing final outcome | Member A (All participate) | **`BLOCKED`** | Hardware launch files exist (`ur5_interface.launch.py`, `ur5e_interface.launch.py`) | Blocked on RViz verification (`TASK-013`), robot model (`AMB-06`), lab access/demo slot (`AMB-08`), physical measurements, and Hardware Safety Gate H1 |
| `REQ-SUB-01`–`04` | Gradescope ZIP (`FinalProject_TEAM#_MemberInitials`) + PDF Report (`FinalProjectReport_TEAM#_MemberInitials`), single submitter | Member D (with A) | **`BLOCKED`** | `report/`, `results/`, `CONTRIBUTION_MATRIX.md` ready | Blocked on `TEAM#` (`AMB-08`), completed code/results, verified workload shares, and redacted AI PDF (`AMB-10`) |
| `REQ-EC-01` | Optional extra credit after main task (with TA/instructor safety approval) | Unassigned | **`BLOCKED`** | Not applicable | Strictly deferred until all mandatory tasks are complete and verified |

---

## 2. Key Technical Topics for Independent Student Study & Implementation

*(Conceptual areas aligned with Murray, Li, and Sastry — no assignment solutions, pseudocode, or code provided.)*

1. **Twist Ordering & Path Hygiene (`ISS-009`)**:
   - Reconciling `Lab3` (`[v; w]` in `urBodyJacobian.m` / `getXi.m`) vs. `Lab1`/`Lab2` (`[w; v]` in `SKEW6.m` / `EXPCF.m`), fixing unit consistency (all SI meters/radians vs. `urRRcontrol.m` cm output), and selecting ONE canonical MATLAB helper folder to prevent silent path shadowing (`SKEW3.m`, `FINV.m`, `tf_frame.m`, `EULERXYZ.m`).
2. **Coordinate-Frame Alignment & Model Selection (`TASK-008`)**:
   - Verifying `base_link`→`tool0` alignment against Keating `[1]` and official `urInvKin.m`, ensuring the `"ur5"` vs. `"ur5e"` parameter is genuinely applied (fixing `Lab3`'s unused `type` argument), and compounding/inverting $g_{\text{tool0},\text{pen\_tip}} \in SE(3)$ if the pen gripper is used.
3. **Inverse Kinematics Branch Selection (`TASK-012`)**:
   - Filtering the `6 x 8` analytic solutions from `urInvKin.m` for realness, joint limits, table clearance, and configuration continuity, and writing a clear justification for the report (`REQ-CTL-03`).
4. **Differential Kinematics & Resolved-Rate Control (`TASK-011`)**:
   - Numerically validating the Body Jacobian $J_b(\theta)$ against aligned FK, formulating $SE(3)$ pose errors across sequential push-and-place waypoints, monitoring manipulability / $\sigma_{\min}(J)$ near singularities, and matching `ur5_interface` velocity/position limits.
5. **Cartesian $SE(3)$ Push-and-Place Orchestration & Safety (`TASK-009`, `TASK-010`)**:
   - Coordinating freedrive teaching of `(1)`, computing `(2)` from `(end)`, enforcing table clearance ($z_{\min}$), joint limits, speed caps, and singularity aborts prior to every motion step.
6. **Simulation Verification & Error Metrics (`TASK-013`)**:
   - Evaluating $d_{SO(3)} = \sqrt{\operatorname{tr}((R - R_d)(R - R_d)^\top)}$ and $d_{\mathbb{R}^3} = \|\mathbf{r} - \mathbf{r}_d\|$ in consistent SI units across `gst1`, `gst2`, and varied workbench poses in RViz before any supervised physical lab test.

## Update — 2026-12-13 Lab 3 qualification (VER-015)

- REQ-CTL-02 / REQ-MATH-02: math helpers verified offline (Jacobian FD 1.1e-9, log/exp 7.2e-14); remaining gap is C module integration/runtime evidence.
- REQ-FRM-01/02: FK SE(3)-valid and UR5e lengths match ur_description; `type` ignored confirmed; official FK-vs-IK still MISSING (ISS-004). REQ-OBJ-06 tool offset not in Lab 3 code.
- REQ-SAFE-01: singularity detection verified; joint-limit/table/stop checks still MISSING.

## Update — 2026-12-13 IK resource qualification (VER-017)

- `REQ-FRM-01`–`03`: `base_link`→`tool0` frame alignment between Lab 3 `urFwdKin.m` and instructor `ur5InvKin.m`/`DH.m` is now **VERIFIED** (`1.39e-15` with UR5e lengths).
- `REQ-SW-04`, `REQ-SW-06`, `REQ-CTL-03`: Legacy 2023 UR5-only `ur5InvKin.m` and `test_ur5InvKin.m` recovered, but **UR5e-capable `urInvKin.m`** (or TA approval to update the 6 DH lengths) is still **MISSING** (6.12 cm error on `gst1`/`gst2`). IK selector must also guard against `ur5InvKin.m` silent `real()` truncation on unreachable poses and `/sin(t5)` NaNs.

## Update — 2026-12-13 Confirmed UR5 Scope (`DEC-011`) & Member B Acceptance (`VER-021`)

- `REQ-FRM-01`–`03` & `REQ-SW-06` (**UR5 FK, Frame Alignment & FK-vs-IK**): Upgraded to **`AVAILABLE` (offline + URDF TF verified)** via Member B's `member_b_ik/+rdkdc_ik/model.m` & `ur5FwdKin.m` (`test_ur5InvKin` 1,000 samples `≤1.92e-14 rad`; Body Jacobian FD `4.08e-10`; ROS 2 Jazzy UR5 URDF TF replay `≤5.06e-11 m` over 793 states). Remaining gap: official Fall 2026 TA confirmation of 2023 `ur5InvKin.m` (`ISS-004`) and live `ur5_simulation.launch.py` RViz check (`TASK-013`).
- `REQ-OBJ-06` & `REQ-FRM-04` (**Pen Gripper**): Upgraded from `BLOCKED` to **`PARTIALLY_AVAILABLE`** — Pen Gripper confirmed (`DEC-011`); `tool0.m`, adjoint Jacobian (`state.m`), and `pivot.m` calibration implemented & offline-verified (`VER-021`), while physical measurement of $g_{\text{tool0},\text{pen\_tip}}$ remains **UNMEASURED**.
- `REQ-CTL-03` & `REQ-SW-04` (**IK Control & Selector**): Upgraded from `MISSING` to **`AVAILABLE_BUT_UNVERIFIED`** (offline verified, **`CONDITIONALLY_ACCEPTED`**) — `inverse.m`, `select.m`, `plan.m`, `follow.m`, and `METHOD.md` rationale delivered and reproduced (`VER-021`, 22/22 guards + 3 mock paths); remaining gaps: `ISS-014` (`RB-01`–`RB-06`), `ISS-004` confirmation, live UR5 RViz execution, and `feature/kinematics` PR.
- `REQ-CTL-02` (**RR Control**): Unblocked for **UR5** via shared `cfg.model = @rdkdc_ik.model`; Member C must switch off `kinematicsUR5e.m`, fix `ISS-011` (`finalJoints`), and open PR.
- `REQ-SW-01`, `REQ-SAFE-01`, `REQ-SIM-01`, `REQ-DEMO-01`: Still require student-authored `ur_project.m` (non-singular `"home"` per `RB-03`), bounded Position-Mode `io` adapter + full-segment `segmentSafe`, live `ur5_simulation.launch.py` RViz testing (`TASK-013`), physical lab measurements & calibration check (`ISS-013`), and Hardware Safety Gate H1 (`TASK-014`).
