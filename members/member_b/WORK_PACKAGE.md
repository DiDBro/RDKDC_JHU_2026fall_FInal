# Member B Work Package — Kinematics and Inverse Kinematics

- **Assigned Member**: **Chuhan Zhang (CZ)** — Owner-approved proposed assignment *(pending Member B acknowledgement)*
- **Role**: Kinematics and Inverse Kinematics
- **Assigned Feature Branch**: `feature/kinematics` *(work strictly in an independent clone or isolated Git worktree)*
- **Agent Prompt**: [`prompts/MEMBER_B_AGENT.md`](../../prompts/MEMBER_B_AGENT.md)
- **Last Updated**: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0`

---

## 1. Existing Task IDs & Ownership

- **Primary Owner (Sole Owner)**:
  - `TASK-008` — Verify coordinate-frame alignment (`base_link`, `tool0`, `S`, `T`, optional `pen_tip`), UR5 vs. UR5e geometric parameters, and FK-vs-IK consistency via the instructor Test Function (`REQ-FRM-01`–`04`, `REQ-SW-06`).
  - `TASK-012` — Integrate official `urInvKin.m` (`6 x 8` output), design and implement the IK "best" solution selector, and draft the IK selection rationale required in the report (`REQ-CTL-01`, `REQ-CTL-03`, `REQ-SW-04`).
- **Supporting Contributor**:
  - `TASK-009` / `TASK-010` (supplying verified FK/IK/tool-transform contracts to Member A), `TASK-013` (diagnosing IK pose errors in RViz), `TASK-015` (contributing FK/IK and tool-transform technical explanation to Member D's report).
- **Deferred Extra Credit (`TASK-016`)**: Strictly out of scope until all mandatory tasks are verified.

---

## 2. Primary Responsibilities

1. **Kinematics & Geometry Audit**: Review recovered local `Lab3/rdkdclab3/Lab3_Code/urFwdKin.m` against Keating `[1]` / Lab 3 UR5(e) geometry, ensuring the target robot model (`"ur5"` vs. `"ur5e"`) is actually honored rather than hardcoded.
2. **Coordinate-Frame & Tool-Offset Rigor**: Reconcile `base_link`→`tool0` with any `S`/`T` conventions and (if pen gripper is selected under `AMB-04`) derive and validate $g_{\text{tool0},\text{pen\_tip}}$ using physically measured lab dimensions (note Fig. 4a `122.28 mm` is marked **`SHOULD MEASURE`**).
3. **IK Integration & Branch Selection (`TASK-012`)**: Once official `urInvKin.m` is obtained, independently build the IK control / branch-selection module (filtering infeasible/out-of-limit/table-colliding branches and selecting a continuous, safe branch from the `6 x 8` solution set) and document the selection rationale for the final report (`REQ-CTL-03`).

---

## 3. Available Resources vs. Missing Dependencies

- **Available (Verified Locally — Git-Ignored)**:
  - `Lab3/rdkdclab3/Lab3_Code/urFwdKin.m` (`gst = urFwdKin(q, type)`): documented as `tool0` in `base_link`, `6x1` radians; **WARNINGS (`ISS-009`)**: hardcodes UR5e link lengths `[0.1625, 0.425, 0.3922, 0.1333, 0.0997, 0.0996]` m, ignores the `type` argument (commented UR5 values inactive), and duplicates `FINV.m`/`SKEW3.m` names found in `Lab1/` & `Lab2_Work/`.
  - `Lab1/Lab1_Code/` & `Lab2_Work/Lab2_Code/` $SO(3)$/$SE(3)$ helpers (`ROTX/Y/Z`, `SKEW3/6`, `EXPCR`, `EXPCF`, `FINV`, `EULERXYZ/INV` — note `Lab1` vs. `Lab2` `EULERXYZ.m` angle-order difference and `SKEW6`/`EXPCF` `[w; v]` vs. Lab 3 `[v; w]` twist ordering!).
  - Nominal UR5 geometry in `FinalProject_RDKDC_2026F.pdf` Fig. 5a and nominal pen-gripper drawing in Fig. 4a; installed ROS 2 URDF kinematics under `/opt/ros/jazzy/share/ur_description/config/`.
- **Missing / Blocking Dependencies**:
  - **`ISS-004` (Hard Blocker)**: Instructor-provided **`urInvKin.m`** (or `ur5InvKin.m`), instructor **FK-vs-IK Test Function**, official **Lab 3 handout**, and **Ryan Keating (2014) `[1]`**. Do **not** substitute unofficial IK code without instructor approval.
  - **`ISS-006`**: Confirmed robot model (`AMB-06`: UR5 vs. UR5e) and end-effector choice (`AMB-04`: bare `tool0` vs. pen gripper + physical measurement).
  - **`INTERFACES.md`**: Human approval of frame definitions, twist ordering, canonical helper path, and FK/IK function signatures.

---

## 4. Authorized File Ownership

- **Writable on `feature/kinematics`**: `members/member_b/*`, `members/member_b/sessions/*`, `archive/member_b/*`, and student-authored FK/IK/tool-transform MATLAB modules for the final project.
- **Do NOT directly modify**: Global `project_memory/{STATE,TASKS,HANDOFF,TEAM_STATUS}.md`, `ai_records/SESSION_INDEX.md`, or `members/member_{a,c,d}/`. Propose `INTERFACES.md` updates or global issues via PR for Member A (Di Xiao) and affected-owner review.
- **Restricted Exclusion**: Never commit `Lab1/`, `Lab3/`, `FinalProject_RDKDC_2026F.pdf`, Keating `[1]` PDF, or unauthorized instructor-provided source files.

---

## 5. Parallel Task Breakdown

- **Can Start Immediately (Dec. 12)**:
  - `MB-ONBOARD-001` / `MB-ONBOARD-002`: Clone or create isolated worktree on `feature/kinematics`, acknowledge assignment, and verify local MATLAB/ROS 2 environment notes.
  - `MB-WP-001` (`TASK-008` prep): Inspect local `Lab3/rdkdclab3/Lab3_Code/urFwdKin.m` and `ur_description` UR5/UR5e kinematics; check how `type` ("ur5" vs. "ur5e") should be handled and propose canonical helper & frame conventions for `INTERFACES.md` (with Member A & C).
  - `MB-WP-002` (`TASK-012` design): Independently design (conceptually, on paper/notes) the IK branch-filtering and "best" solution selection criteria (reachability/realness, joint limits, table clearance, joint-space continuity) and test plan against `gst1`/`gst2`.
- **Blocked Until Prerequisites Clear**:
  - `MB-WP-003` (`TASK-008`): Run official FK-vs-IK Test Function and verify exact `tool0`↔`pen_tip` transform (blocked on obtaining `urInvKin.m` & Test Function `ISS-004`, `AMB-04`, `AMB-06`, and physical measurement if pen gripper is used).
  - `MB-WP-004` (`TASK-012`): Implement and verify student-authored IK control & branch-selector module and open PR to `main` (blocked on `urInvKin.m` + signed `INTERFACES.md`).

---

## 6. Required Student-Performed Verification & Deliverables

- **Student-Performed Verification**:
  - Run instructor FK-vs-IK Test Function across random and sample poses (`gst1`, `gst2`) for the confirmed robot model; record actual position/orientation residuals (no fabricated numbers).
  - Verify `g_base_pen = g_base_tool0 * g_tool0_pen` and inverse conversion `g_base_tool0 = g_base_pen * FINV(g_tool0_pen)` round-trip to machine precision (if pen gripper is used).
  - Verify IK selector rejects NaN/complex, out-of-limit, and below-table solutions and chooses smooth joint-space branches across continuous waypoints.
- **Expected Deliverables**:
  - Human sign-off on `INTERFACES.md` kinematics/frame rows.
  - Student-authored, well-commented FK/IK/tool-transform MATLAB files on `feature/kinematics`, reviewed via PR into `main`.
  - Observed FK-vs-IK verification logs and written IK "best"-solution rationale handed off to Member D for the final report.

---

## 7. Handoff Requirements & Completion Criteria

- **Handoff**: Use session ID `MB-YYYYMMDDTHHMMSS+0800-<8-hex>`, archive full interactions locally under `ai_records/<session-id>/`, write non-sensitive metadata at `members/member_b/sessions/<session-id>.md`, snapshot handoff at `archive/member_b/HANDOFF_<session-id>.md`, commit with `[Member B][<TASK-ID>] <Description>`, push ONLY to `origin/feature/kinematics`, and open a PR using `.github/PULL_REQUEST_TEMPLATE.md`.
- **Completion Criteria**: Official `urInvKin.m` integrated; FK-vs-IK Test Function evidence recorded; IK mode & branch selector pass unit checks and Member D's RViz tests (`TASK-013`) and are merged into `main`; IK rationale delivered for report.
