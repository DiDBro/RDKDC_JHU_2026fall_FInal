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

## ISS-004 — Missing Official `urInvKin.m`, FK-vs-IK Test Function, Lab 3 Handout & Keating `[1]`

- **Severity**: High (Hard blocker for IK control `TASK-012` & FK-vs-IK test `TASK-008`)
- **Status**: PARTIALLY RESOLVED — Resource Presence Only (2026-12-12, `OWNER-20261212T103200+0800-02811af0`)
- **Logged**: 2026-12-11 (S001); updated in S002, S006, 2026-12-12 (`VER-013`)
- **Details**:
  - **Recovered Locally (Git-Ignored under `Lab3/rdkdclab3/Lab3_Code/`, audited in `OWNER-20261212T095305+0800-2b791994`)**: `urFwdKin.m`, `urBodyJacobian.m`, `urRRcontrol.m`, `getXi.m`, `manipulability.m`, `FINV.m`, `SKEW3.m`, `tf_frame.m`, `ur5_interface.m`, and historical `lab3.m`/`lab3_output.txt`/plots. *(Historical log provenance is unlinked to current source revision; must be independently validated by Members B & C. Separate Spatial Jacobian file is not automatically mandatory if Body Jacobian is approved consistently.)*
  - **STILL MISSING (Not found under `/home/ubuntu/DDBRO/RDKDC/` or `/home/ubuntu/rdkdc_ws/`)**:
    - Instructor-provided **`urInvKin.m`** / **`ur5InvKin.m`** (Pages 3–5) — **hard blocker** for `TASK-012`; do NOT substitute unofficial IK without instructor approval.
    - Instructor-provided **FK-vs-IK Test Function** (Page 4) — required for `TASK-008`.
    - Official **Lab 3 handout PDF** (Page 4, referenced for UR5e link dimensions & Fig. 2).
    - **Ryan Keating (2014) UR5 Inverse Kinematics paper `[1]`** (Pages 4, 6).
- **Next Action**: Members A (Di Xiao) & B (Chuhan Zhang) to obtain official `urInvKin.m`, FK-vs-IK Test Function, Lab 3 handout, and Keating `[1]` from Canvas/instructor/TAs immediately on Dec. 12 (keeping restricted/instructor files Git-ignored).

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

## ISS-009 — Verified Integration Hazards: UR5e Hardcoding, Unused `type`, Twist Ordering, Duplicate Helpers / Path Shadowing, Units & Conda Python

- **Severity**: High (Direct correctness & integration risks across Members A, B, C, D)
- **Status**: OPEN (Consolidated with Lab 3 audit findings on 2026-12-12, `VER-013`)
- **Logged**: 2026-12-11 (S006); expanded 2026-12-12 (`OWNER-20261212T103200+0800-02811af0`)
- **Details**: Six verified technical hazards documented across `VER-008`, `VER-009`, `VER-010`, and `VER-013`:
  1. **UR5e-Specific Hardcoded Geometry & Unused `type` Argument**: `Lab3/rdkdclab3/Lab3_Code/{urFwdKin.m,urBodyJacobian.m}` accept `type` (`"ur5"` or `"ur5e"`) but **do not use `type` in executable statements** — both hardcode UR5e link lengths `L = [0.1625 0.425 0.3922 0.1333 0.0997 0.0996]` m even if callers pass `"ur5"` (commented UR5 values are inactive).
  2. **Inconsistent Twist Ordering (`[v; w]` vs. `[w; v]`)**: `Lab3` `urBodyJacobian.m` and `getXi.m` use **`[v; w]`** (Murray–Li–Sastry convention), whereas `Lab1/` and `Lab2_Work/` `SKEW6.m` and `EXPCF.m` use **`[w; v]`** (`omega = xi(1:3); v = xi(4:6)`).
  3. **Unit Mismatch in `Lab3` `urRRcontrol.m`**: Returns `finalerr` in **cm** while storing history position error in **m**; historical `lab3_output.txt` also exhibits warning line-number drift relative to current source files.
  4. **Duplicate MATLAB Function Names & Path-Shadowing Hazard**: Multiple copies of `ur5_interface.m`, `tf_frame.m` (`Lab3`/`rdkdc_ws` vs. `Lab2_Work` direct-TF variant), `SKEW3.m` & `FINV.m` (`Lab3`/`Lab1` vs. `Lab2_Work` bytewise differences), and `EULERXYZ.m` (`Lab1` vs. `Lab2_Work` reversed angle ordering) exist across local folders and will shadow one another if combined on the MATLAB path.
  5. **Class Naming**: PDF Page 3 refers to `ur_interface`, whereas the actual installed MATLAB class is **`ur5_interface`** (`ur5_interface.m`).
  6. **Conda Python 3.13 vs. ROS 2 Jazzy Python 3.12**: Default `python3` in `PATH` is `/home/ubuntu/miniconda3/bin/python3` (`3.13.11`), while ROS 2 Jazzy targets `/usr/bin/python3` (`3.12.3`). Deactivate Conda (or pass `-DPython3_EXECUTABLE=/usr/bin/python3` to `colcon`) if ROS 2 Python issues occur.
- **Next Action**: Resolve items 1–5 explicitly in the Human Approval Checklist of `project_memory/INTERFACES.md` before parallel coding; observe item 6 during RViz runs (`TASK-013`).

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

### ISS-010 team allocation update — 2026-12-12T10:32:00+08:00 (`OWNER-20261212T103200+0800-02811af0`)

- Owner (Di Xiao) formally designated Member A (Di Xiao) as Project Lead (`feature/integration`) and approved proposed assignments for Member B (Chuhan Zhang, `feature/kinematics`), Member C (Zixuan Chen, `feature/rr-control`), and Member D (Ruihan Zhang, `feature/verification`) (`DEC-007`).
- Status remains **OPEN** solely for: (1) individual acknowledgements by Members B, C, and D, (2) recording official `TEAM#`, and (3) human team sign-off of the 8-item checklist in `project_memory/INTERFACES.md`.
- Note: Server-side branch protection remains unverified and unconfigured; PR review is enforced by repository protocol.

## ISS-011 — C finalJoints may not preserve latest feedback on step/model exception

- Status: OPEN. Priority P2; owner Member C; integration reviewers A/D. Report date 2026-12-13.
- Static evidence: member_c_handoff/+rdkdc_rr/follow.m lines 25–27 reads q, invokes step, then stores finalJoints. If step/model throws, catch/abort returns without that assignment. INTERFACE.md line 52 promises last-read feedback.
- Impact: stale/NaN diagnostic feedback on this exception path; no claim of incorrect motion command. Existing tests do not check this field under model exceptions.
- Next: C resolves behavior/contract and supplies targeted evidence on its branch; A/D review. No automatic repair or new reproduction test performed in this review. Reference RC-01 in REVIEW_MEMBER_C_2026-12-13.md and VER-014.

## ISS-012 — Remote repository appears PUBLIC; push halted — 2026-12-13 (MA-20261213T040450+0800-b3c91d7a)

- Status: OPEN, P0 (privacy/distribution). Owner: Di Xiao (repo settings; the agent cannot and did not change access controls).
- Evidence: unauthenticated `GET api.github.com/repos/DiDBro/RDKDC_JHU_2026fall_FInal/pulls?state=all` returned HTTP 200 with `[]` (a private repo returns 404 anonymously). This contradicts the earlier "private visibility verified" note; only the unauthenticated response was observed, not the settings page. Visibility should be confirmed by the owner.
- Action: push of local faff2c8 (3 commits ahead of 70b1756) NOT performed. Remote refs checked via ls-remote: B/C/D branches and main all still 64bc8ff; no PRs exist.
- Exposure review (owner): already-published commits (up to 70b1756) contain management Markdown only; owner decides whether to make the repo private. Unpushed diff contains Markdown only, no .m/PDF/ai_records/member_c_handoff, no credential-pattern hits except doc text about a "revoked token" redaction rule.
- Next: owner sets repo private (or explicitly authorizes publishing management docs publicly), then `git push origin feature/integration` (fast-forward).

## ISS-011 addendum — C acceptance checklist (issue text for Member C)

Issue: `follow.m:25–27` assigns `result.finalJoints` only after step success; on read-OK/step-throws, field is stale/NaN vs. INTERFACE.md:52 ("last-read feedback").
Checklist (C provides evidence on rr-control branch; A/D review): [ ] fix or revised contract for finalJoints; [ ] targeted test asserting the field on model/step exception; [ ] results bound to commit hash + MATLAB version; [ ] twist [v; omega], m/rad/s confirmed against approved INTERFACES rows; [ ] robot model (UR5e) consistency vs. B's official FK/IK evidence; [ ] error/status/failure codes mapped to D's log schema; [ ] I/O, feedback freshness, timeout, stop and safety-callback contract agreed with A (limits human-approved); [ ] gst1/gst2 + multi-pose RViz run recorded by D; [ ] own memory updated, PR opened, provenance recorded.

### ISS-012 — CLOSED 2026-12-13T04:10+08:00
- Resolution: visibility was an intentional owner decision (DEC-010); policy updated in AGENTS.md, README.md, COLLABORATION_PROTOCOL.md. Not a blocker; reopen only for an actual content-security finding.

### ISS-004 / ISS-009 update — 2026-12-13 (VER-015, MA-20261213T042032+0800-c41f6a2e)
- ISS-004 remains OPEN/BLOCKED: official urInvKin/ur5InvKin, FK-vs-IK Test Function, Lab 3 handout, Keating [1] not found in authorized local paths.
- ISS-009: `type` ignored now numerically confirmed (FK "ur5" ≡ "ur5e"). urRRcontrol: −1 return conflates singularity/non-convergence; σ_min threshold mixes m and rad columns. Member C model equals Lab 3 model, so it gives no independent model check (RG-02 unchanged).

### ISS-009 update — 2026-12-13 (VER-016, MA-20261213T043040+0800-9f1a3c52)
- MATLAB default path is clean (1 empty user folder); ROS Toolbox 25.2 & Robotics System Toolbox 25.2 verified. Duplicate helper SHA-256 matrix recorded in VER-016 (`tf_frame.m` in `rdkdc_ws`==`Lab3_Code`!=`Lab2_Work`; `FINV`/`SKEW3` in `Lab1`==`Lab3_Code`!=`Lab1_Work`/`Lab2_Work`). Never `addpath(genpath(...))`.
- `ur_mid_control` safety asymmetry: position mode (`move_joints`, targeted by C's `rdkdc_rr`) has no deadman switch, no acceleration cap, no cancel service, and `enforce_command_limits: false` in `ur_controllers.yaml`. Velocity mode has a 1 s deadman and `MAX_ACCEL=0.5`.
- Hardware calibration delta: `ur5e_interface.launch.py` loads `ur5e_calibration.yaml` (~0.3–0.7 mm vs nominal `default_kinematics.yaml` used in sim & Lab 3 FK).

### ISS-004 / ISS-009 update — 2026-12-13 (VER-017, MA-20261213T044035+0800-a7e3b912)
- `ISS-004` partially resolved, remains **OPEN/BLOCKED**: `ur5InvKin.m` (2023 UR5-only), `DH.m`, and `test_ur5InvKin.m` recovered locally (Git-ignored `ur5InvKin/`); **still missing**: UR5e-capable `urInvKin(g06, "ur5e")` (or TA authorization to update the 6 DH parameters) and `UR5_Inverse_Kinematics.pdf` (not found in `/home/ubuntu/DDBRO/RDKDC/`).
- `ISS-009`: `base_link`→`tool0` frame convention between Lab 3 `urFwdKin.m` and `ur5InvKin.m`/`DH.m` is verified identical (`1.39e-15`). New IK hazards logged: `ur5InvKin.m` hardcodes UR5 (6.12 cm error on UR5e `gst1`/`gst2`), calls `theta=real(theta)` silently on unreachable poses (1.09 m bogus solutions), and produces NaNs on `theta5=0`.

### ISS-004 / ISS-009 update — 2026-12-13T04:50+08:00 (`VER-018`, `MA-20261213T044726+0800-e52d8b41`)
- **`ISS-004` (Legacy UR5 IK Blocker)**: `ur5InvKin/ur5InvKin/ur5InvKin.m` is a **legacy UR5-only implementation** (`FAILED` for UR5e; do not modify without TA clarification). Keating PDF (`UR5_Inverse_Kinematics.pdf`) is available to the owner, not yet located in `/home/ubuntu/DDBRO/RDKDC/`. Concise 3-part TA request prepared in `members/member_a/HANDOFF.md`.
- **`ISS-009` (Clarifications)**: (1) DH-to-POE alignment (`1.39e-15`) holds **with `theta1 + pi` adjustment**, not unadjusted. (2) `ROTX`/`ROTZ`/`SKEW3` in `Final_project/Lab1` vs `Lab1_Work` are mathematically identical; `FINV` differs only in input validation; `rdkdc_ws/tf_frame.m` == `Lab3_Code/tf_frame.m` != `Lab2_Work/tf_frame.m`. (3) `frame_publisher` rebroadcasts `/tf` every 1500 ms (Member D wait timing).

### ISS-009 update — 2026-12-13T06:20+08:00 (`VER-019`, `MA-20261213T061520+0800-4c9b7e10`)
- **Sim vs. Hardware Freedrive Divergence**: `ur_control.launch.py` disables `urscript_interface`, `dashboard_client_node`, `robot_state_helper_node`, and `controller_stopper_node` when `use_mock_hardware:=true`. `ur.enable_freedrive()` is a no-op in RViz simulation; `ur_project.m` needs distinct simulation pose input vs. hardware freedrive teaching (`REQ-SW-03`).
- **`ur5e_interface.launch.py` Controller Arg Mismatch**: Passes `controller_config_file` instead of Jazzy `ur_control.launch.py`'s `controllers_file`; effective config falls back to default `ur_controllers.yaml` (`enforce_command_limits: false`, tighter JTC `trajectory: 0.2 / goal: 0.1 rad` vs. `rdkdc`'s `0.5 / 0.3 rad` freedrive-relaxed tolerances). Do NOT edit controller configs without authorization; verify on lab machine prior to hardware runs (`TASK-014`).
- **`frame_publisher.cpp` Update Latency & Re-Stamping**: Updating an existing `tf_frame` name waits up to 1500 ms to rebroadcast and re-stamps cached poses with `now()`. Never treat `tf_frame` timestamps as proof of fresh robot feedback (`TASK-013`).

### `ISS-004` / `ISS-006` / `ISS-009` / `ISS-011` update — 2026-12-13T06:45+08:00 (`DEC-011`, `VER-020`, `MA-20261213T064157+0800-8f3c2d91`)
- **`ISS-004` (UR5 IK Blocker Narrowed)**: With **UR5** confirmed (`DEC-011`), recovered 2023 `ur5InvKin.m` exact-matches ROS 2 `ur_description/config/ur5/default_kinematics.yaml` (`VER-017`/`VER-020`), lifting the UR5e DH-mismatch blocker. Remains **OPEN** solely to confirm with instructor/TA that recovered `ur5InvKin.m` is the authorized Fall 2026 UR5 IK resource and to place `UR5_Inverse_Kinematics.pdf` in local `references/` if needed.
- **`ISS-006` (Ambiguities Narrowed)**: Owner decisions (`DEC-011`) resolve `AMB-06` (**UR5**) and `AMB-04` tool choice (**Pen Gripper**, physical measurement still required). Remains **OPEN** for `AMB-01` (3rd algorithm case on Page 6), `AMB-08` (`TEAM#`/demo slot), `AMB-10` (AI PDF bundling), and `AMB-07`/`AMB-09` physical measurements.
- **`ISS-009` (UR5 Model Mismatch Reversed)**: Unmodified Lab 3 `urFwdKin.m`, `urBodyJacobian.m`, and Member C `+rdkdc_rr/kinematicsUR5e.m` hardcode **UR5e** lengths and therefore **FAIL / are INCOMPATIBLE** for the confirmed **UR5** target (`6.12 cm` error on `gst1`/`gst2`); all FK/Jacobian/RR modules must adopt UR5 `default_kinematics.yaml` lengths `[0.089159, 0.425, 0.39225, 0.10915, 0.09465, 0.0823]` m (not PDF Fig. 5a rounded values).
- **`ISS-011` (Member C Acceptance Checklist Update)**: Update UR5e checklist item to confirmed **UR5** model (`kinematicsUR5` matching `ur5InvKin.m` & `default_kinematics.yaml`), Pen Gripper `cfg.tool`, Position Mode, and realistic UR5 tolerances (mock `1e-5 m` is 10× tighter than UR5 `±0.1 mm` repeatability).

---

## ISS-013 — Speed Scaling (20%) vs. Unscaled `joint_trajectory_controller`, Unverified Position-Mode Stop/Timeouts & Missing UR5 Lab Measurements

- **Severity**: High (Direct control/safety integration blocker for `TASK-009`, `TASK-010`, `TASK-013`, `TASK-014`)
- **Status**: OPEN (Logged 2026-12-13T06:45+08:00, `MA-20261213T064157+0800-8f3c2d91`, `DEC-011`, `VER-020`)
- **Owner**: Member A (Di Xiao) with Members B/C/D verification support
- **Details**:
  1. **Unscaled Position Controller vs. 20% Speed Scaling Request**: `rdkdc` `ur5_simulation.launch.py`, `ur5_interface.launch.py`, and `ur_mid_control.cpp` activate/target the **unscaled** `joint_trajectory_controller` (`joint_trajectory_controller/joint_trajectory`), which ignores `speed_scaling/speed_scaling_factor` (unlike `scaled_joint_trajectory_controller`). Setting the UR5 teach pendant / `set_speed_slider` to `0.20` while `joint_trajectory_controller` is active risks wall-clock vs. scaled-motion tracking faults (`trajectory: 0.2 rad`, `goal: 0.1 rad`).
  2. **20% Scaling vs. `ur5_interface.speed_limit` (`0.25 rad/s`)**: 20% of UR5 rated `π rad/s` = `0.6283 rad/s`, which exceeds and is rejected by `ur5_interface.move_joints()` (`0.25 rad/s` hard ceiling); 20% of `0.25 rad/s` = `0.05 rad/s`. Owner/lab must confirm the exact speed-scaling basis without overriding stricter course/lab limits.
  3. **Position-Mode Stop, Cancel, Feedback & Completion Behavior `UNVERIFIED`**: ROS 2 Jazzy `joint_trajectory_controller` discards empty topic trajectories (PR `#902`); `ur_mid_control` has no cancel service, no deadman switch, no accel cap, and BestEffort QoS in Position Mode; `ur5_interface.get_current_joints()` blocks indefinitely without timeout and `move_joints()` is fire-and-forget.
  4. **Missing Physical UR5 & Tool Measurements**: `rdkdc/config/` has **no `ur5_calibration.yaml`** (check lab UR5 workstation before hardware tests); Pen Gripper $g_{\text{tool0},\text{pen\_tip}}$ (`122.28 mm` `SHOULD MEASURE`), workbench $z_{\text{table}}$, whiteboard thickness, and foam cube height are all unmeasured.
- **Next Action**: Clarify 20% speed-scaling basis; design and RViz-verify bounded `io.read/wait/stop` (`TASK-010`/`TASK-013`); measure lab UR5 workspace, Pen Gripper, and lab controller/calibration config prior to Hardware Safety Gate H1 (`TASK-014`). Do NOT edit controller configs without authorization.

---

## ISS-014 — Member B Local Delivery (`member_b_ik/`) Acceptance Caveats & Integration Defects (`RB-01`–`RB-07`)

- **Severity**: High (P1 integration caveats; package **`CONDITIONALLY_ACCEPTED`** in `VER-021`, [REVIEW_MEMBER_B_2026-12-13.md](REVIEW_MEMBER_B_2026-12-13.md))
- **Status**: OPEN (Logged 2026-12-13T09:58+08:00, `MA-20261213T095200+0800-5d9a1e47`, `VER-021`)
- **Owner**: Member B (Chuhan Zhang) with Member A (Di Xiao) & Member D (Ruihan Zhang) integration/RViz verification
- **Details**:
  1. **`RB-01` (P1 — Fixed Shoulder `O_1` Coupled to Scalar `zMin`)**: `+rdkdc_ik/model.m:20` includes fixed shoulder origin `O_1` (`z = d1 = 0.089159 m`, invariant to `q`) in `points(:,1)`. Applying scalar `c.zMin` with `radii(1) = 0.060` in `state.m:14` caps usable `zMin` at `0.029159 m`; any operational whiteboard/table exclusion `zMin > 0.029159 m` falsely rejects every robot pose as `'table'`.
  2. **`RB-02` (P1 — Dense Single-Point `io.move` Stop-Start & Spline Peak Velocity)**: `+rdkdc_ik/follow.m:28` sends 150–320 individual single-point `io.move(x, dt)` commands; `ur5_interface.move_joints` forces zero endpoint velocities (`ur5_interface.m:157`), causing stop-start chatter and $1.5\times v_{\text{avg}}$ cubic-spline peak speeds (`0.375 rad/s` at `maxSpeed = 0.25`). Must benchmark `follow` vs. `plan` + multi-waypoint `move_joints` in live `ur5_simulation.launch.py` RViz (`TASK-013`).
  3. **`RB-03` (P1 — `ur5_interface.home` Singularity)**: `ur5_interface.home = [0 -pi/2 0 -pi/2 0 0]'` sits at elbow (`q3=0`) & wrist (`q5=0`) singularities and is rejected by `state.m:19`; `ur_project.m` MUST use a non-singular team `"home"` (`REQ-OBJ-05`) or transition via joint-space move before invoking IK/RR.
  4. **`RB-04` (P2 — Synthetic Mock Tolerances)**: `fixture.m` uses `positionTolerance = 1e-5 m` (10× tighter than UR5 `±0.1 mm` repeatability); `follow.m:37–39` aborts on first waypoint exceeding tolerance.
  5. **`RB-05` (P2 — Unreproduced `check_team_integration.m` & Unmeasured Pen Gripper)**: `check_team_integration.m` requires missing sibling `../member_b_handoff/lab`; physical Pen Gripper $g_{\text{tool0},\text{pen\_tip}}$ remains unmeasured.
  6. **`RB-06` (P2 — Process / Provenance / Branch)**: Local untracked drop only; `origin/feature/kinematics` remains `64bc8ff`; `members/member_b/*` unupdated; **student vs. AI provenance (`DEC-009`/`REQ-AI-02`) undeclared** and AI transcript unarchived.
  7. **`RB-07` (P3 — Minor Diagnostics)**: `select.m:33–39` checks `s.status` before `fk_residual`; no direct test of real `ur5InvKin` on a `θ5=0` target; `follow.m` calls `io.stop()` on pre-motion preflight failure (requires idempotent `io.stop()` in Member A's adapter); `deps/{ROTX,ROTZ}.m` add a 3rd bytewise copy.
- **Cross-Blocker Reassessment (`VER-021`)**:
  - `ISS-009` substantially mitigated (`+rdkdc_ik/model.m` resolves UR5 FK/Body-Jacobian for both B and C), remains OPEN for `INTERFACES.md` canonical path sign-off & Member C switching off `kinematicsUR5e.m`.
  - `ISS-004`, `ISS-010`, `ISS-011`, `ISS-013`, `ISS-005`, `ISS-006` all remain **OPEN** (offline IK acceptance does NOT close TA confirmations, team sign-off, Member C's `finalJoints`, or Position-Mode/physical hardware safety gates).

---

## ISS-015 — Remote Divergence on All 5 `origin` Branches (`remove .gitignore` & `remove REQ-AI-02`); Push Halted

- **Severity**: P0 (Repository protection, academic integrity & branch-ownership governance blocker)
- **Status**: OPEN (Logged 2026-12-13T13:08+08:00, `MA-20261213T095200+0800-5d9a1e47`)
- **Owner**: Di Xiao (Repository Owner / Project Lead) with Chuhan Zhang (Member B)
- **Observed Facts (Read-Only Git Inspection)**:
  - Between `09:52` and `13:07+08:00`, all 5 remote branches on `origin` moved ahead of prior checkpoints (`feature/integration` `b325b8a` → `e19e3b244c3646b68ca8cdb544628eba5124677c`; `main` `64bc8ff` → `511581c4604737bc099847f07faaaef48677c25a`; `feature/kinematics` → `bddf03bf1a2c6872541bab9cf99c1662417f969f`; `feature/rr-control` → `5831ed1f9089bd7dc150a65e6ded852fe883ec71`; `feature/verification` → `b6ee072b7d99487e72abc615b18bafadee99d966`; zero open PRs).
  - On `origin/feature/integration`, two external commits authored by `chuhandanielzhang` were pushed directly to Member A's assigned branch:
    1. `012bce8b2ad90e5d20c5b2a47a2bcee9457345d6` (`2026-12-12 22:54:01 -0500`): **`remove .gitignore`** (deletes all 153 lines of `.gitignore` protecting restricted course PDFs, `Lab1/`, `Lab3/`, `ur5InvKin/`, private `ai_records/*`, credentials/tokens, and `.m` files on a public repository).
    2. `e19e3b244c3646b68ca8cdb544628eba5124677c` (`2026-12-12 23:04:08 -0500`): **`remove REQ-AI-02`** (deletes mandatory course requirement `REQ-AI-02` extracted from `FinalProject_RDKDC_2026F.pdf` Page 1).
- **Action Taken (`AGENTS.md` Sec. 10)**: Halted remote push to `origin/feature/integration` (no automatic merge of `012bce8`/`e19e3b2`, no reset, no force-push). Preserved local `.gitignore` and `REQ-AI-02` intact and saved local checkpoint commit on `feature/integration`.
- **Next Action**: Owner (Di Xiao) reviews `012bce8` & `e19e3b2` across all 5 remote branches with Member B and explicitly decides the safe reconciliation path (e.g., reverting the deletion of `.gitignore` and `REQ-AI-02` on `origin` before synchronizing `feature/integration` and opening the PR to `main`).

### `ISS-011` / `ISS-014` / `ISS-015` update — 2026-12-13T22:52+08:00 (`VER-022`, `MA-20261213T224411+0800-7a3e91c4`)
- **`ISS-011` (MITIGATED in standalone integrated workspace; remains OPEN on `origin/feature/rr-control`)**: Fixed `result.finalJoints = q` before `rdkdc_rr.step()` in `/home/ubuntu/DDBRO/RDKDC/RDKDC_JHU_2026fall_FInal-feature-kinematics/members/member_c/rr/+rdkdc_rr/follow.m` and verified via targeted `@invalidModel` assertion on R2025b (`VER-022`). Member C still needs to incorporate the fix and updated UR5 logs (`VERIFICATION.md`, `MATLAB_TEST_LOG.txt`, `test_results.json`) into `feature/rr-control` PR.
- **`ISS-014` (`RB-01` & `RB-03` MITIGATED in standalone integrated workspace; remains OPEN for `RB-02`/`04`/`05`/`06` & branch PR)**: Decoupled fixed shoulder `O_1` from moving-link/tool table clearance in standalone `+rdkdc_ik/state.m` (`23/23` guards passed, `zMin = 0.04–0.05 m` operational clearance verified in `VER-022`), and implemented non-singular team `qHome = [0; -pi/2; pi/2; -pi/2; -pi/2; 0]` in `ur_project.m` (`RB-03`). Live RViz smoothness (`RB-02`), physical Pen Gripper measurement (`RB-05`), and Member B provenance/PR (`RB-06`) remain open.
- **`ISS-015` (P0 EXPANDED)**: Read-only `git fetch origin` observed new commits on `origin/feature/kinematics` up to **`3640100`** (`add course IK deps`), which pushed instructor-provided `members/member_b/ik/deps/{ur5InvKin,DH,test_ur5InvKin}.m` to the **public** repository (`DEC-010` still prohibits publishing restricted course source). Push to `origin/feature/integration` remains halted; owner reconciliation of `.gitignore` and public course IK files is required (`REQ-AI-02` removal is now explicitly owner-approved under `DEC-012`).
