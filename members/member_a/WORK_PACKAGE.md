# Member A Work Package — Project Lead and System Integration

- **Assigned Member**: **Di Xiao (DX)** — Owner-approved proposed assignment *(owner acknowledged; cross-team acknowledgement pending)*
- **Designation**: **Repository Owner & Designated Project Lead**
- **Assigned Feature Branch**: `feature/integration` *(plus PR review/integration into `main`)*
- **Agent Prompt**: [`prompts/MEMBER_A_AGENT.md`](../../prompts/MEMBER_A_AGENT.md) · **Review Prompt**: [`prompts/INTEGRATION_REVIEW.md`](../../prompts/INTEGRATION_REVIEW.md)
- **Last Updated**: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0`

---

## 1. Existing Task IDs & Ownership

- **Primary Owner (Sole Owner)**:
  - `TASK-007` — Resolve specification ambiguities (`AMB-01`–`AMB-10`) and record team/hardware/demo decisions.
  - `TASK-009` — Design & implement $SE(3)$ push-and-place orchestration, `ur_project.m` entry point (IK/RR selector), and `ur5_interface` freedrive teaching workflow (`REQ-OBJ-01`–`06`, `REQ-SW-01`–`03`).
  - `TASK-010` — Design & implement integrated safety checks (table surface $z_{\min}$, joint limits, `speed_limit`, singularity abort gate) across all control modes (`REQ-SAFE-01`–`02`).
  - `TASK-014` — Coordinate student-supervised physical UR5(e) testing and live demonstration (`REQ-DEMO-01`, `REQ-DL-03`).
  - `TASK-018` — Owner-approved team allocation, Lab 3 consolidation, work packages, prompts, and parallel launch (completed in this session).
- **Supporting Contributor**:
  - `TASK-008` (frame/tool-offset agreement in `INTERFACES.md`), `TASK-013` (integration support for RViz runs), `TASK-015` (standalone ZIP packaging dry-run & single-submitter check).
- **Deferred Extra Credit (`TASK-016`)**: Strictly out of scope until ALL mandatory tasks (`TASK-007`–`TASK-015`) are verified and instructor/TA safety approval is obtained.

---

## 2. Primary Responsibilities

1. **Governance, Onboarding & TA Clarifications**: Collect teammate acknowledgements, record official `TEAM#` and demo slot, resolve `AMB-01`–`AMB-10` with instructor/TAs, and obtain missing official IK/test files (`ISS-004`).
2. **Interface Freeze & PR Review**: Lead human sign-off on `project_memory/INTERFACES.md`, review and merge PRs from `feature/kinematics`, `feature/rr-control`, and `feature/verification` into `main`, and maintain global `project_memory/{STATE,TASKS,HANDOFF,TEAM_STATUS,CONTRIBUTION_MATRIX}.md` + `ai_records/SESSION_INDEX.md`.
3. **System Integration (`ur_project.m`)**: Independently build the main entry script (`ur_project.m`) connecting Member B's kinematics/IK modules, Member C's differential-kinematics/RR modules, `ur5_interface` freedrive pose teaching (`(1)` → `(end)` → computed `(2)` → return push), and safety checks.
4. **Hardware Safety Gate & Live Demo**: Coordinate lab access (without assuming availability), physical workbench/cube/pen measurements, supervised dry-runs, and live demo.

---

## 3. Available Resources vs. Missing Dependencies

- **Available (Verified)**:
  - Ubuntu 24.04.5 LTS, MATLAB R2025b Update 6 (`toolbox/ros`, `toolbox/robotics`), ROS 2 Jazzy, `rviz2`, `/home/ubuntu/rdkdc_ws` (`ur5_simulation.launch.py`, `ur5e_simulation.launch.py`, hardware launches, `ur5_interface.m`, `tf_frame.m`).
  - `ur5_interface.m` verified methods: `switch_to_pendant_control()`, `switch_to_ros_control()`, `get_current_joints()`, `move_joints()`, `move_joints_vel()`, `activate_pos_control()`, `activate_vel_control()`, `enable_freedrive()`, `home`, `speed_limit = 0.25`.
  - Git-ignored `Lab1/` and `Lab3/` local reference folders (`VER-010`, `VER-013`).
- **Missing / Blocking Dependencies**:
  - `ISS-004`: Official `urInvKin.m` (or `ur5InvKin.m`), instructor FK-vs-IK Test Function, Lab 3 official handout, Keating `[1]`.
  - `ISS-006`: TA answers to `AMB-01` (2 vs. 3 algorithm cases), `AMB-04` (bare `tool0` vs. pen gripper), `AMB-06` (`ur5` vs. `ur5e`), `AMB-08` (`TEAM#`, demo slot), `AMB-10` (AI PDF bundling).
  - `INTERFACES.md`: Human sign-off by Members A, B, C, D.
  - Physical measurements: workbench table height $z_{\min}$, foam cube dimensions (`~13 cm` nominal), whiteboard height, pen gripper length (`122.28 mm` marked `SHOULD MEASURE` in Fig. 4a) if used.

---

## 4. Authorized File Ownership

- **Writable on `feature/integration`**: `members/member_a/*`, `members/member_a/sessions/*`, `archive/member_a/*`, and accurately attributed human/AI-assisted integration/orchestration/safety MATLAB files (`ur_project.m` and agreed integration helpers).
- **Writable as Project Lead (reviewed integration)**: Global `project_memory/{STATE,TASKS,HANDOFF,TEAM_STATUS,CONTRIBUTION_MATRIX,DECISIONS,ISSUES,VERIFICATION,WORKLOG}.md`, `ai_records/SESSION_INDEX.md`, `archive/HANDOFF_*.md`.
- **Do NOT directly modify**: `members/member_{b,c,d}/` or other members' feature branches. Keep `Lab1/`, `Lab3/`, `FinalProject_RDKDC_2026F.pdf`, and `ai_records/<session-id>/` excluded from Git.

---

## 5. Parallel Task Breakdown

- **Can Start Immediately (Dec. 12)**:
  - `MA-WP-001` (`TASK-007`): Send concise TA/instructor questions (`AMB-01`, `AMB-04`, `AMB-06`, `AMB-08`, `AMB-10`), retrieve official `urInvKin.m` + FK-vs-IK Test Function, and confirm `TEAM#` + member acknowledgements.
  - `MA-WP-002` (`INTERFACES.md`): Convene Members B, C, D to fill in and sign off the Human Approval Checklist in `project_memory/INTERFACES.md` (especially canonical MATLAB helper folder, twist ordering, robot model, and function signatures).
  - `MA-WP-003` (`TASK-009` prep): Draft the state-machine / workflow architecture and interface expectations for `ur_project.m` (AI algorithm and corresponding MATLAB source assistance permitted under AGENTS.md Section 2 / DEC-009; human review and provenance required).
- **Blocked Until Prerequisites Clear**:
  - `MA-WP-004` (`TASK-009`, `TASK-010`): Finalize `ur_project.m` and safety-check integration (blocked on `INTERFACES.md` approval + Member B PR on `feature/kinematics` + Member C PR on `feature/rr-control`).
  - `MA-WP-005` (`TASK-014`): Supervised physical UR5(e) testing and live demo (blocked on Member D's RViz verification `TASK-013`, lab access confirmation, physical measurements, and Hardware Safety Gate H1).

---

## 6. Required Student-Performed Verification & Deliverables

- **Student-Performed Verification**:
  - Offline MATLAB unit tests of safety-check rejection (table $z < z_{\min}$, out-of-range joint angles, excessive joint speed, near-singular Jacobian).
  - Integrated RViz dry-runs of `ur_project.m` switching between IK and RR modes (coordinated with Member D).
  - Student-operated physical lab air-test (elevated safe $z$) and live foam-cube push-and-place demo under TA/instructor supervision (**RViz alone never proves physical collision safety**).
  - Clean-path dry-run of unzipped `FinalProject_TEAM#_MemberInitials.zip` before Gradescope upload.
- **Expected Deliverables**:
  - Updated `TEAM_ASSIGNMENTS.md`, `DECISIONS.md`, and human-signed `INTERFACES.md`.
  - Student-authored, documented `ur_project.m` and safety-check/orchestration helpers merged cleanly into `main`.
  - Verified standalone submission ZIP (`FinalProject_TEAM#_MemberInitials.zip`) ready for single-member Gradescope upload.

---

## 7. Handoff Requirements & Completion Criteria

- **Handoff**: Use session ID `MA-YYYYMMDDTHHMMSS+0800-<8-hex>`, save local private archive under `ai_records/<session-id>/`, write non-sensitive metadata at `members/member_a/sessions/<session-id>.md`, archive handoff at `archive/member_a/HANDOFF_<session-id>.md`, commit with `[Member A][<TASK-ID>] <Description>`, and push only permitted files.
- **Completion Criteria**: All four members acknowledged; `INTERFACES.md` signed by all humans; `ur_project.m` runs both IK and RR modes safely in RViz and supervised physical demo; all PRs reviewed and merged cleanly into `main`; Gradescope ZIP verified standalone.

---

## 8. Proposed `TASK-008` FK Sub-Requirement Takeover (2026-12-13 — Pending Member B Coordination)

- **Proposed Member A scope**: `TASK-008a` FK qualification (`VERIFIED` offline), `TASK-008b` UR5e geometric model (`VERIFIED` nominal), `TASK-008c` DH-to-POE alignment w/ `theta1 + pi` (`VERIFIED`), `TASK-008d` canonical MATLAB dependency audit (`VERIFIED`), `TASK-008e` FK integration readiness (`PARTIALLY_VERIFIED`).
- **Retained by Member B**: UR5e-compatible IK, IK control/selector, final FK-vs-IK verification, optional `g_tool0_pen`, and `TASK-012`.
