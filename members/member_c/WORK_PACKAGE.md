# Member C Work Package — Differential Kinematics and Resolved-Rate Control

- **Assigned Member**: **Zixuan Chen (ZC)** — Owner-approved proposed assignment *(pending Member C acknowledgement)*
- **Role**: Differential Kinematics and Resolved-Rate Control
- **Assigned Feature Branch**: `feature/rr-control` *(work strictly in an independent clone or isolated Git worktree)*
- **Agent Prompt**: [`prompts/MEMBER_C_AGENT.md`](../../prompts/MEMBER_C_AGENT.md)
- **Last Updated**: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0`

---

## 1. Existing Task IDs & Ownership

- **Primary Owner (Sole Owner)**:
  - `TASK-011` — Verify/adapt differential kinematics (Body/Spatial Jacobian), twist-error computation, singularity handling, and Resolved-Rate (RR) control module for push-and-place (`REQ-CTL-01`, `REQ-CTL-02`, `REQ-MATH-02`).
- **Supporting Contributor**:
  - `TASK-008` (reconciling `[v; w]` vs. `[w; v]` twist ordering and canonical helper path with Member B), `TASK-010` (singularity proximity, joint-speed cap, and abort behavior with Member A), `TASK-013` (tuning/debugging RR convergence in RViz with Member D), `TASK-015` (contributing RR control & singularity write-up to Member D's report).
- **Deferred Extra Credit (`TASK-016`)**: Strictly out of scope until all mandatory tasks are verified.

---

## 2. Primary Responsibilities

1. **Jacobian & Twist Convention Consistency**: Audit recovered local `Lab3/rdkdclab3/Lab3_Code/{urBodyJacobian.m,getXi.m,manipulability.m}` against Member B's aligned FK so both use the exact same target robot geometry (`ur5` vs. `ur5e`), frame conventions, and twist ordering (`[v; w]` vs. `[w; v]`).
2. **Resolved-Rate Control Adaptation (`TASK-011`)**: Independently adapt/develop the student-authored RR control module for multi-waypoint $SE(3)$ push-and-place trajectories (starting from `Lab3` baseline `urRRcontrol.m`, fixing unit mismatches such as cm vs. m, honoring `ur5_interface.speed_limit`, and cleanly integrating Member A's safety checks and optional `pen_tip` frame).
3. **Singularity & Convergence Robustness**: Define and validate singularity-handling criteria (e.g., $\sigma_{\min}(J)$ / manipulability) and step/gain stability across varied workbench poses.

---

## 3. Available Resources vs. Missing Dependencies

- **Available (Verified Locally — Git-Ignored)**:
  - `Lab3/rdkdclab3/Lab3_Code/urBodyJacobian.m` (`J = urBodyJacobian(q, type)`): 6×6 body Jacobian, columns `[v; w]`; **WARNINGS (`ISS-009`)**: hardcodes UR5e link lengths and ignores `type`.
  - `Lab3/rdkdclab3/Lab3_Code/getXi.m` (`xi = getXi(g)`): 6×1 unnormalized `[v; w]` twist with angle included (uses `SKEW3.m`).
  - `Lab3/rdkdclab3/Lab3_Code/manipulability.m` (`mu = manipulability(J, measure)`): computes `'sigmamin'`, `'detjac'`, or `'invcond'`.
  - `Lab3/rdkdclab3/Lab3_Code/urRRcontrol.m` (`[finalerr, hist] = urRRcontrol(gdesired, K, ur, type)`): pose-control baseline (`Tstep = 0.2`, `vth = 0.002`, `wth = 0.01`, `sth = 0.01`); **WARNINGS**: `finalerr` is in **cm** while history position error is in **m**, invokes `ur5_interface` motion commands directly (must NOT be run by agents), and lacks table-height/joint-limit safety checks.
  - Historical `Lab3/rdkdclab3/Lab3_Code/lab3_output.txt` & plots (`lab3_c.png`, `lab3_e.png`) — historical provenance only (warning line numbers differ from current files; must re-verify independently!).
- **Missing / Blocking Dependencies**:
  - **`ISS-006`**: TA clarification on `AMB-01` (2 control modes RR+IK vs. Page 6's "all three algorithm cases"), `AMB-04` (`tool0` vs. `pen_tip`), and `AMB-06` (`ur5` vs. `ur5e`).
  - **`INTERFACES.md`**: Human approval of robot model, twist ordering (`[v; w]` vs. `[w; v]`), Jacobian convention (Body vs. Spatial — note a separate Spatial Jacobian is NOT mandatory if Body Jacobian is approved consistently), canonical helper path, units (all SI meters/radians), and RR function signature.
  - Member B's verified FK & optional `tool0`↔`pen_tip` transform (`TASK-008`) and Member A's safety-check contract (`TASK-010`).

---

## 4. Authorized File Ownership

- **Writable on `feature/rr-control`**: `members/member_c/*`, `members/member_c/sessions/*`, `archive/member_c/*`, and student-authored differential-kinematics / Jacobian / RR-control MATLAB modules for the final project.
- **Do NOT directly modify**: Global `project_memory/{STATE,TASKS,HANDOFF,TEAM_STATUS}.md`, `ai_records/SESSION_INDEX.md`, or `members/member_{a,b,d}/`. Propose `INTERFACES.md` updates via PR for Member A (Di Xiao) and Member B review.
- **Restricted Exclusion**: Never commit `Lab1/`, `Lab3/`, `FinalProject_RDKDC_2026F.pdf`, or private transcripts.

---

## 5. Parallel Task Breakdown

- **Can Start Immediately (Dec. 12)**:
  - `MC-ONBOARD-001` / `MC-ONBOARD-002`: Clone or create isolated worktree on `feature/rr-control` and acknowledge assignment.
  - `MC-WP-001` (`TASK-011` audit): Review local `Lab3/rdkdclab3/Lab3_Code/{urBodyJacobian.m,getXi.m,manipulability.m,urRRcontrol.m}` to document exact unit behavior (cm vs. m), `type` handling gap, twist ordering `[v; w]`, and missing safety checks; propose RR interface rows in `INTERFACES.md`.
  - `MC-WP-002` (`TASK-011` numerical check): Independently perform offline numerical finite-difference verification of the Body Jacobian against `urFwdKin.m` (no robot motion!) and check `getXi` reconstruction near $\theta \approx 0$ and $\theta \approx \pi$.
- **Blocked Until Prerequisites Clear**:
  - `MC-WP-003` (`TASK-011`): Implement/adapt student-authored RR controller for push-and-place (consistent SI units, `pen_tip` support if selected, safety hooks, confirmed `ur5`/`ur5e` model, and 3rd algorithm check if `AMB-01` requires one) and submit PR to `main` (blocked on `INTERFACES.md` approval, `AMB-01`, `AMB-04`, `AMB-06`, and Member B's FK alignment).

---

## 6. Required Student-Performed Verification & Deliverables

- **Student-Performed Verification**:
  - Offline finite-difference Jacobian check against verified FK across non-singular random joint configurations; record actual max norm error.
  - Offline singularity-detection test verifying clean abort/handling near singular poses (e.g., elbow/wrist singularities) without issuing excessive joint speeds (`> speed_limit`).
  - RViz simulation convergence tests on `gst1`, `gst2`, and push-and-place trajectories (coordinated with Member D) recording actual $d_{SO(3)}$ and $d_{\mathbb{R}^3}$ errors.
- **Expected Deliverables**:
  - Human sign-off on `INTERFACES.md` Jacobian, twist-ordering, and RR-control rows.
  - Student-authored, well-commented Jacobian and RR-control MATLAB files on `feature/rr-control`, reviewed via PR into `main`.
  - Observed numerical Jacobian & RR verification logs and report write-up handed off to Member D.

---

## 7. Handoff Requirements & Completion Criteria

- **Handoff**: Use session ID `MC-YYYYMMDDTHHMMSS+0800-<8-hex>`, archive full interactions locally under `ai_records/<session-id>/`, write non-sensitive metadata at `members/member_c/sessions/<session-id>.md`, snapshot handoff at `archive/member_c/HANDOFF_<session-id>.md`, commit with `[Member C][<TASK-ID>] <Description>`, push ONLY to `origin/feature/rr-control`, and open a PR using `.github/PULL_REQUEST_TEMPLATE.md`.
- **Completion Criteria**: Jacobian numerically verified against approved FK; RR control runs cleanly in RViz across `gst1`, `gst2`, and push-and-place waypoints with safety/singularity checks; PR merged into `main`; RR section delivered for report.
