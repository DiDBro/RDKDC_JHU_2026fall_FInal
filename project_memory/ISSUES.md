# Unresolved Issues, Ambiguities, and Blockers

> Record unresolved problems, missing information, and ambiguities here.
> Never assume missing frame definitions, robot dimensions, joint ordering, tool offsets, safety thresholds, or course rules.

---

## ISS-001 — Project Specification PDF Not Yet Parsed

- **Severity**: High
- **Status**: RESOLVED (2026-12-11, S002)
- **Resolution**: `FinalProject_RDKDC_2026F.pdf` (6 pages) was inspected locally (`VER-004`) via `pdfinfo`, `pdftotext`, and rendered PNG visual verification (in external scratch directory, never uploaded to external services). Extracted requirements and ambiguities are documented in `project_memory/REQUIREMENTS.md`.

---

## ISS-002 — No Git Repository Initialized

- **Severity**: Medium
- **Status**: RESOLVED (2026-12-11, S002)
- **Resolution**: Student authorized local Git initialization in Phase 1. Verified no parent repo, created `.gitignore` excluding restricted course materials, credentials, private AI transcripts, and temp/build files, and recorded initial checkpoint commit `c98c178` with zero remotes configured (`VER-003`, `DEC-002`).

---

## ISS-003 — MATLAB, ROS 2, RViz, and UR5(e) Environment Uninspected

- **Severity**: High
- **Status**: RESOLVED (2026-12-11, S006)
- **Resolution**: Read-only environment inspection completed (`VER-008`) and documented in `environment/ENVIRONMENT_STATUS.md`: Ubuntu 24.04.5 LTS, MATLAB R2025b Update 6 with `toolbox/ros` and `toolbox/robotics`, ROS 2 Jazzy, `rviz2`, `colcon`, `ur_robot_driver`/`ur_description`/`ur_controllers`, and built `/home/ubuntu/rdkdc_ws` (`rdkdc` package with both `ur5` and `ur5e` sim/hardware launch files). Note Python Conda vs. system caution tracked in `ISS-009`.

---

## ISS-004 — Missing Lab 3, Analytical FK, `urInvKin.m`, Jacobians, Resolved-Rate Control & Keating `[1]`

- **Severity**: High (Hard blocker for RR & IK implementation)
- **Status**: OPEN (Exact gaps verified in S006)
- **Logged**: 2026-12-11 (S001); updated in S002, S006
- **Details**: Authorized read-only inspection of `/home/ubuntu/DDBRO/RDKDC/` and `/home/ubuntu/rdkdc_ws/` (`VER-009`, `project_memory/RESOURCE_INVENTORY.md`) confirmed that Lab 1, Lab 2, `ur5_interface.m`, `tf_frame.m`, and `rdkdc` ROS 2 launch stacks **ARE available**, while `course_codes/` is empty and the following critical resources are **NOT present** under `/home/ubuntu/DDBRO/RDKDC/` or `/home/ubuntu/rdkdc_ws/`:
  - `Lab3_Work` / Lab 3 handout (UR5e link dimensions, referenced PDF Page 4)
  - Instructor-provided `urInvKin.m` / `ur5InvKin.m` (referenced Pages 3–5)
  - Instructor-provided FK-vs-IK Test Function (referenced Page 4)
  - Analytical Forward Kinematics (`ur5FwdKin.m` / `urFwdKin.m`)
  - Spatial & Body Jacobians (`ur5BodyJacobian.m` / `urSpatialJacobian.m`)
  - Prior Resolved-Rate Control implementation (`ur5RRcontrol.m`, referenced Page 1)
  - Ryan Keating (2014) UR5 Inverse Kinematics paper `[1]` (referenced Pages 4, 6)
  - *Note*: Do NOT assume these files do not exist elsewhere (check Canvas/Gradescope, teammates, `~/Downloads`, or JHU lab workstations).
- **Next Action**: Student to locate/retrieve these files (keeping unauthorized instructor files Git-ignored) and confirm their paths for Phase 2 (`TASK-008`).

---

## ISS-005 — Platform-Level Transcript Export Confirmation Pending for S001 & S002

- **Severity**: Medium (Required for PDF report submission per `REQ-AI-02`)
- **Status**: OPEN
- **Logged**: 2026-12-11 (S001); expanded in S002
- **Details**: `FinalProject_RDKDC_2026F.pdf` Page 1 explicitly requires submitting **all AI prompts and AI answers as a PDF** in the project report submission (`REQ-AI-02`). `ai_records/S001_2026-12-11.md` and `ai_records/S002_2026-12-11.md` record verbatim prompts, tool logs, and modified files, but the rendered final agent response of each turn requires student verification or client UI export before archival can be marked 100% complete.
- **Next Action**: Student to verify/append final agent responses or export full chat transcripts into `ai_records/` and update `ai_records/SESSION_INDEX.md`.

---

## ISS-006 — Specification Ambiguities & Inconsistencies in `FinalProject_RDKDC_2026F.pdf`

- **Severity**: High (Affects control scope, hardware setup, and report formatting)
- **Status**: OPEN
- **Logged**: 2026-12-11 (S002)
- **Details**: Full list documented in `project_memory/REQUIREMENTS.md` Section 12 (`AMB-01` through `AMB-10`). Most urgent items requiring instructor/TA clarification or student decision:
  1. **`AMB-01`**: Pages 1, 3, 5 specify **two** control methods (RR and IK), whereas Page 6 states simulation errors apply to *"all **three** algorithm cases."*
  2. **`AMB-04`**: Page 1 says end-effector is optional (bare flange or pen gripper), whereas Page 5 states `pen_tip` frame *"is to be used in the project task"*, and Fig. 4a marks pen length `122.28 mm` as **`SHOULD MEASURE`**.
  3. **`AMB-03` & `AMB-02`**: Page 1 says teach `(1)` and compute `(2)` from `(end)` (and mentions legacy "pick-and-draw" / "second line"), whereas Page 3 mentions moving robot around to "start and target locations."
  4. **`AMB-05` & `AMB-06`**: `urInvKin.m` (Pages 3–4) vs. `ur5InvKin.m` (Page 5); `"ur5"` vs. `"ur5e"` lab robot; ROS vs. ROS 2 MATLAB bridge.
  5. **`AMB-07` & `AMB-09`**: No numeric thresholds given for $d_{SO(3)}$, $d_{\mathbb{R}^3}$, table $z_{\min}$, joint limits, or exact foam cube dimensions (`~13 cm` labeled).
  6. **`AMB-08` & `AMB-10`**: Exact demo time slot, team number/member initials/workload split, and whether the AI transcript PDF should be merged into `FinalProjectReport_TEAM#_MemberInitials.pdf` as an appendix.
- **Next Action**: Student to clarify `AMB-01`, `AMB-04`, `AMB-08`, and `AMB-10` with instructor/TAs and record approved decisions in `project_memory/DECISIONS.md`.

---

## ISS-007 — Local Git Author Identity Configuration

- **Severity**: Low
- **Status**: OPEN (Optional student preference)
- **Logged**: 2026-12-11 (S002); updated in S005
- **Details**: Phase 1 deliverables have now been committed and pushed (`VER-007`). Repo-local `git config user.name` / `user.email` remain unset inside the sandboxed view, so agent checkpoints have used neutral committer metadata (`RDKDC Project Local <local@rdkdc.local>`).
- **Next Action**: Student may optionally set repo-local `git config user.name` and `git config user.email` if desired for future commits.

---

## ISS-008 — GitHub Remote Visibility Unconfirmed & HTTPS Authentication Missing (`TASK-003` Stop-Gate)

- **Severity**: High
- **Status**: RESOLVED (2026-12-11, S005)
- **Resolution**: Student confirmed `DiDBro/RDKDC_JHU_2026fall_FInal` is **Private** and configured local HTTPS authentication via a repository-scoped PAT in Git's in-memory credential cache (no credentials exposed in chat, commands, or files). Authenticated `git ls-remote`, `git fetch origin`, non-destructive merge of initial remote `README.md` (`e2d6ca5` + `c98c178` → `f132de3`), Phase 1 + workflow commit (`3c42ee7`), and push to `origin/main` succeeded with verified matching local/remote hashes (`VER-007`).

---

## ISS-009 — Verified Technical Caveats: Naming (`ur5_interface`), Twist Ordering (`[omega; v]`), `tf_frame.m` Divergence & Conda Python

- **Severity**: Medium (Important integration hazards to avoid in Phase 2–4)
- **Status**: OPEN (Awareness / verification required during implementation)
- **Logged**: 2026-12-11 (S006)
- **Details**: Four concrete technical details observed during `VER-008` / `VER-009`:
  1. **Class Name**: PDF Page 3 refers to `ur_interface`, whereas the actual installed MATLAB class in `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/` is **`ur5_interface`** (`ur5_interface.m`).
  2. **Twist Ordering**: Lab 1–2 `SKEW6.m` and `EXPCF.m` pack twists as $\xi = [\omega; v]$ (`omega = xi(1:3); v = xi(4:6)`), whereas Murray–Li–Sastry typically uses $[v; \omega]$. Student must enforce one consistent convention across FK, Adjoint, and Jacobians.
  3. **`tf_frame.m` Divergence**: `Lab2_Work/Lab2_Code/tf_frame.m` differs from `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/tf_frame.m` (Lab 2 added direct-TF mode to avoid 1.5 s bridge frame dropping). Choose intentionally if visualizing frames in RViz.
  4. **Conda Python 3.13 vs. ROS 2 Jazzy Python 3.12**: Default `python3` in `PATH` is `/home/ubuntu/miniconda3/bin/python3` (`3.13.11`), while ROS 2 Jazzy targets `/usr/bin/python3` (`3.12.3`). Deactivate Conda (or pass `-DPython3_EXECUTABLE=/usr/bin/python3` to `colcon`) if ROS 2 Python issues occur.
- **Next Action**: Account for all four caveats during `TASK-008`–`TASK-013`.

---

## ISS-010 — Multi-Member Migration Follow-Ups Pending Project Owner / Team Action

- **Severity**: Medium (Required before parallel coding starts)
- **Status**: OPEN
- **Logged**: 2026-12-11 (S008)
- **Details**:
  1. **`README.md` Replacement of `9539412` Prompt Text**: Remote commit `9539412` (`origin/main`) contained the raw upgrade prompt text appended to `README.md`. Commit `9539412` was preserved verbatim via fast-forward merge, and `README.md` was then refactored into a clean team-facing collaboration README; project owner should review `README.md` before pushing.
  2. **Role-to-Member Mapping & `TEAM#` Unassigned**: `README.md` lists four names (`Chuhan Zhang`, `Di Xiao`, `Zixuan Chen`, `Ruihan Zhang`), but which individual corresponds to Member A, B, C, or D (and official `TEAM#`) has not been confirmed; left as `[TBD]` in `project_memory/TEAM_ASSIGNMENTS.md` and `CONTRIBUTION_MATRIX.md`.
  3. **`INTERFACES.md` Unfilled & Unapproved**: `project_memory/INTERFACES.md` is intentionally an unfilled template requiring human team agreement and sign-off before parallel coding (`TASK-008`–`TASK-012`).
  4. **Local Checkpoint & Feature Branches Pending Push Approval**: The S008 infrastructure checkpoint on `main` and the four feature branches (`feature/integration`, `feature/kinematics`, `feature/rr-control`, `feature/verification`) are prepared locally and held for the project owner's review before pushing to `origin`.
  5. **Historical `Lab1/` Folder Now Git-Ignored**: Adding `Lab1/` (and `Lab2/`, `Lab3/`, `metadata.yml`, etc.) to `.gitignore` cleanly shields the existing local `Final_project/Lab1/` directory from accidental distribution without modifying or deleting any file inside it.
- **Next Action**: Project owner to review the local S008 checkpoint (`main` + 4 feature branches), approve pushing them to `origin`, fill in `TEAM_ASSIGNMENTS.md`, and coordinate team sign-off on `INTERFACES.md`.




## ISS-010 — Current follow-up (OWNER-20261211T145338+0800-9b0cff9c)

- Status: OPEN — onboarding/interface approvals remain pending.
- Owner authorization to publish the infrastructure is now explicit; it is no longer an approval blocker. Actual remote publication still requires verification in `VER-012`.
- All names/roles/branch ownership and the lead designation are TBD. Earlier S008 mappings are proposals, not approved assignments.
- Required owner action: designate lead, approve four-member configuration and identities, assign branch/file scopes and initial tasks; humans then approve shared interfaces.
- Server-side branch protection is unverified and was not configured; no access controls changed. Owner may separately authorize a future enforcement review.
- `ISS-004`, `ISS-006`, `ISS-009` remain OPEN; this infrastructure change provides no evidence to close technical blockers. `ISS-005` remains OPEN pending complete transcript exports.


### ISS-010 publication update — 2026-12-11T15:02:12.236321+08:00

Infrastructure publication is resolved: `a473ff728255470f91f501ca76fcc6582db46311` verified on main and all four feature branches (`VER-012`). Remaining ISSUE status stays OPEN solely for owner onboarding/lead/branch assignments and human interface approvals. No additional push approval is required for this authorized bootstrap; future shared work follows PR review policy.
