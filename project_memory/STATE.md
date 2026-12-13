# Project State

## Latest evidence update — 2026-12-13

C local delivery is received; existing offline/mock tests independently reproduced on MATLAB R2025b Update 6 (VER-014). TASK-011 is TEST_PENDING, not fully verified. See [review](REVIEW_MEMBER_C_2026-12-13.md) and [progress](PROGRESS_2026-12-13.md). AI algorithm/corresponding MATLAB source assistance is owner-authorized (DEC-009); true provenance remains required. Latest local policy baseline is 4eb936e; remote publication remains pending authentication. Earlier dated state below is historical where superseded by this update.

- Updated: 2026-12-12T10:32:00+08:00 (CST / Asia/Shanghai, UTC+08:00).
- Session: `OWNER-20261212T103200+0800-02811af0` (Antigravity / Gemini; owner-authorized maintenance for **Di Xiao**, repository owner and designated project lead).
- Project: JHU EN.530.646 RDKDC, Fall 2026, UR5(e) Push-and-Place.
- Deadline: Wednesday, December 16, 2026, midnight Eastern Time; exact live demo slot and official `TEAM#` remain unconfirmed (`AMB-08`).
- Current phase: **Parallel Team Development Launched (`TASK-018`)** — Owner-approved proposed team allocation recorded (`DEC-007`), Lab 3 audit consolidated (`VER-013`), 4 independent work packages + 7 agent prompts + `INTERFACES.md` approval checklist + single-entry-point `README.md` + Dec. 12–16 parallel schedule created. Technical Phase 2/3 implementation now ready for parallel student execution once blockers clear.

## Verified Baseline and Provenance

- Preserved all S001–S008 history/records, `OWNER-20261211T145338+0800-9b0cff9c` bootstrap (`a473ff7` / `64bc8ff`, `VER-012`), and `OWNER-20261212T095305+0800-2b791994` local Lab 3 read-only audit (`AUDIT.md`).
- Environment (`VER-008`, `environment/ENVIRONMENT_STATUS.md`): Ubuntu 24.04.5 LTS, MATLAB R2025b Update 6 (`toolbox/ros`, `toolbox/robotics`), ROS 2 Jazzy, `rviz2`, `colcon`, UR ROS 2 packages, built `/home/ubuntu/rdkdc_ws`. Live hardware remains unverified.
- Consolidated Resources (`VER-009`, `VER-010`, `VER-013`, `RESOURCE_INVENTORY.md`): `ur5_interface.m`, `tf_frame.m`, Lab 1–2 $SO(3)$/$SE(3)$ helpers, RViz launch stacks, and newly consolidated local `Lab3/rdkdclab3/Lab3_Code/` (`urFwdKin.m`, `urBodyJacobian.m`, `urRRcontrol.m`, `getXi.m`, `manipulability.m`, historical logs/plots). Original lab files and course PDF remain local and Git-ignored.
- At the dated December 12 baseline, no final-project technical implementation or experimental result had been recorded. The December 13 update above supersedes this for C's local AI-assisted offline module only.

## Team Allocation & Collaboration Status (`DEC-007`)

- **Member A — Di Xiao (DX)**: Project Lead & System Integration (`feature/integration`) — *Owner-approved*.
- **Member B — Chuhan Zhang (CZ)**: Kinematics & Inverse Kinematics (`feature/kinematics`) — *Owner-approved proposal, pending Member B acknowledgement*.
- **Member C — Zixuan Chen (ZC)**: Differential Kinematics & Resolved-Rate Control (`feature/rr-control`) — *Owner-approved proposal, pending Member C acknowledgement*.
- **Member D — Ruihan Zhang (RZ)**: Simulation, Verification & Documentation (`feature/verification`) — *Owner-approved proposal, pending Member D acknowledgement*.
- Each global task (`TASK-006`–`TASK-015`) now has exactly one primary owner; optional extra credit (`TASK-016`) is unassigned and strictly deferred.
- `project_memory/INTERFACES.md` remains **DRAFT — UNFILLED / UNAPPROVED**, updated with verified observations and an 8-item Human Approval Checklist.
- All 4 work packages (`members/member_<x>/WORK_PACKAGE.md`) and 7 tool-agnostic agent prompts (`prompts/*.md`) are ready and linked from `README.md`.

## Tasks and Critical Open Blockers

- Verified complete: `TASK-001`–`TASK-005`, `TASK-017` (and `TASK-018` pending final check/sync in `VER-013`).
- **`ISS-004` (PARTIALLY RESOLVED — Hard Technical Blocker)**: `Lab3` FK/Body-Jacobian/RR recovered locally, but official **`urInvKin.m`** (or `ur5InvKin.m`), instructor **FK-vs-IK Test Function**, official **Lab 3 handout**, and **Keating `[1]`** are still MISSING.
- **`ISS-006` (`TASK-007`)**: TA clarifications pending (`AMB-01` 2 vs. 3 algorithm cases, `AMB-04` bare `tool0` vs. `pen_tip`, `AMB-06` `ur5` vs. `ur5e`, `AMB-08` `TEAM#`/demo slot, `AMB-10` AI PDF bundling).
- **`ISS-009`**: Verified integration hazards (UR5e hardcoded link lengths & unused `type` in `Lab3`, `[v; w]` vs. `[w; v]` twist ordering, cm-vs-m mismatch in `urRRcontrol.m`, duplicate MATLAB helper names / path shadowing, Conda Python 3.13 vs. ROS 2 Python 3.12).
- **`ISS-010`**: Pending individual acknowledgements from Members B, C, D and human sign-off on `INTERFACES.md`.
- **`ISS-005` (`TASK-006`)**: Complete client-UI AI transcript exports across all 4 members + Turn 4 (`S004`) revoked-token redaction still required.

## Immediate Next Actions

1. Refresh local Git HTTPS credentials if remote push in this session is blocked, then push `main` and fast-forward all 4 feature branches on `origin`.
2. Members B, C, and D clone/worktree their assigned branches, acknowledge roles, and launch Day-1 concurrent tasks (`MB-WP-001/002`, `MC-WP-001/002`, `MD-WP-001/002/003`).
3. Member A (Di Xiao) contacts instructor/TAs (`AMB-01`/`04`/`06`/`08`/`10`), obtains official `urInvKin.m` + FK-vs-IK Test Function (`ISS-004`), and convenes human team sign-off of `INTERFACES.md` before parallel coding freezes.

## 2026-12-13T04:30+08:00 — Lab 3 qualification (MA-20261213T042032+0800-c41f6a2e)
- LAB3_QUALIFICATION_AUDIT.md + VER-015: 4 helpers QUALIFIED (function level), FK/Jacobian/interface PARTIALLY_QUALIFIED, urRRcontrol/tf_frame UNVERIFIED, official IK BLOCKED. No task newly VERIFIED; statuses unchanged (TASK-008/012 BLOCKED, TASK-011 TEST_PENDING, TASK-009/010 TODO).

## 2026-12-13T04:45+08:00 — IK Qualification Audit (MA-20261213T044035+0800-a7e3b912)
- [IK_QUALIFICATION_AUDIT.md](IK_QUALIFICATION_AUDIT.md) + `VER-017`: recovered 2023 UR5-only `ur5InvKin.m`, `DH.m`, `test_ur5InvKin.m` (`ur5InvKin/` added to `.gitignore`). Frame alignment verified (`1.39e-15`); `ur5InvKin.m` **`FAILED` for UR5e** (6.12 cm error on `gst1`/`gst2`). `UR5_Inverse_Kinematics.pdf` not found locally. `TASK-007`/`008`/`012` remain `BLOCKED`.

## 2026-12-13T06:45+08:00 — Confirmed UR5 Control Decisions & Parameter Qualification (MA-20261213T064157+0800-8f3c2d91)
- **`DEC-011` (Owner Decisions, Superseding Earlier UR5e Assumptions)**: Confirmed **UR5** (not UR5e) for sim & physical demo, **Pen Gripper**, **RR & IK**, **Position Mode** for both RR & IK, and **20% (`0.20`) speed scaling request** (`AMB-01` 3rd case still pending TA; NOT physical hardware safety authorization).
- **[UR5_PARAMETER_QUALIFICATION.md](UR5_PARAMETER_QUALIFICATION.md) + `VER-020`**: Literature & ROS 2 Jazzy qualification across all 11 parameter domains (Mathiassen 2016, Chiriatti 2021, Chiaverini 1994, UR5 CB3 Manual v3.13, Jazzy `ur_robot_driver`/`joint_trajectory_controller`). Reassessed UR5 model compatibility: `ur5InvKin.m` now **matches** UR5 `default_kinematics.yaml` (`PARTIALLY_QUALIFIED`, lifting UR5e mismatch blocker); unmodified Lab 3 `urFwdKin`/`urBodyJacobian` and Member C `kinematicsUR5e` **fail/are incompatible** for UR5. Logged `ISS-013` (unscaled `joint_trajectory_controller` vs. 20% scaling, `ur5_interface.speed_limit = 0.25 rad/s` ceiling, **UNVERIFIED** Position-Mode stop/timeout/completion, missing `ur5_calibration.yaml`, unmeasured Pen Gripper & workbench). Prepared `PR_FEATURE_INTEGRATION_TO_MAIN.md`. No technical task newly `VERIFIED`.

## 2026-12-13T09:58+08:00 — Member B Acceptance Review (MA-20261213T095200+0800-5d9a1e47)
- **[REVIEW_MEMBER_B_2026-12-13.md](REVIEW_MEMBER_B_2026-12-13.md) + `VER-021`**: Local untracked `member_b_ik/` (39 files, manifest SHA-256 `2fbb7204...`, unchanged) **`CONDITIONALLY_ACCEPTED`**. Independently reproduced on MATLAB R2025b Update 6 (`test_ur5InvKin` 1,000 samples `≤1.92e-14 rad`; Body Jacobian FD `4.08e-10`; 22/22 guard checks; 3 mock paths; `pivot` `5.99e-17 m`) and headless ROS 2 Jazzy UR5 URDF TF replay (793 states, FK mismatch `≤5.06e-11 m`). `+rdkdc_ik/model.m` is directly drop-in compatible with Member C `+rdkdc_rr` (`cfg.model = @rdkdc_ik.model`) and both share the identical Position-Mode 4-callback `io` contract.
- **`TASK-008` & `TASK-012` upgraded `BLOCKED` → `TEST_PENDING`** (not `VERIFIED`); logged `ISS-014` (`RB-01` fixed shoulder `O_1` vs. scalar `zMin`, `RB-02` dense single-point `io.move` stop-start & $1.5\times$ spline peak velocity, `RB-03` singular `ur5_interface.home`, `RB-04` synthetic `1e-5 m` tol, `RB-05` unmeasured Pen Gripper & `check_team_integration` sibling gap, `RB-06` missing branch PR/memory/AI provenance). Live UR5 RViz, Position-Mode stop, physical measurements, TA confirmations (`ISS-004`/`006`), and `INTERFACES.md` sign-off remain open.
- **Git Sync Halted (`ISS-015` — P0)**: `origin/feature/integration` diverged (`e19e3b2`: `012bce8 remove .gitignore` and `e19e3b2 remove REQ-AI-02` pushed directly by `chuhandanielzhang`; all 5 remote branches modified). Local commit preserved with `.gitignore` and `REQ-AI-02` intact; remote push halted pending owner reconciliation (`AGENTS.md` Sec. 10).

## 2026-12-13T22:52+08:00 — Standalone UR5 Full Integration & Offline Verification (`MA-20261213T224411+0800-7a3e91c4`, `VER-022`)
- **Integrated Workspace (`/home/ubuntu/DDBRO/RDKDC/RDKDC_JHU_2026fall_FInal-feature-kinematics`, outside public Git)**: Synced local `feature/integration` (`096ae86`, preserving `.gitignore` & `REQ-AI-02`), imported Member C UR5 RR (`origin/feature/rr-control` `1b67a7a`), implemented Member A `ur_project.m` + `+rdkdc_int/{setupPaths,defaultConfig,segmentSafe,buildPushPlan,computePoseError,createMockIo,createRosIo}.m` + `run_integration_tests.m` (AI-assisted under `DEC-009`), fixed `RB-01` (`+rdkdc_ik/state.m`) & `ISS-011` (`+rdkdc_rr/follow.m`), and wired `test_push_sim.m` for in-repo RR.
- **Offline Verification (`VER-022`, MATLAB R2025b Update 6, exit 0)**: `@rdkdc_ik.model` vs. `@rdkdc_rr.kinematicsUR5` matched (`1.418e-15` FK / `2.784e-15` Jb over 200 samples); Member B `23/23` guards (including `RB-01` `zMin=0.05` pass); Member C UR5 suite + `ISS-011` `finalJoints` check passed; `segmentSafe` & `createMockIo` unit tests passed; end-to-end offline `ur_project('IK')` (`d_R3 ≤ 6.50e-7 m`, `d_SO3 = 1.414e-6`) & `ur_project('RR')` (`d_R3 ≤ 9.874e-4 m`, `d_SO3 ≤ 1.995e-6`), plus `zMin=0.04 m` & bare `tool0`, all passed. **`TASK-009` & `TASK-010` moved `IN_PROGRESS` → `TEST_PENDING`** (not `VERIFIED` pending live UR5 RViz & physical measurements).
- **Full AI Permissions Policy (`DEC-012`)**: Owner (Di Xiao) removed all repository-level AI usage prohibitions and opened full AI assistance permissions across `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `README.md`, `.github/*`, `prompts/*`, `COLLABORATION_PROTOCOL.md`, `REQUIREMENTS.md` (`REQ-AI-02` removed), and `members/member_a/WORK_PACKAGE.md`, while retaining non-fabrication, robot physical safety (`Sec. 8`), and `.gitignore`/credential hygiene.
- **Remote Governance Alert (`ISS-015` P0 expanded)**: `origin/feature/kinematics` advanced to `3640100` (`add course IK deps`, pushing restricted `ur5InvKin.m`/`DH.m`/`test_ur5InvKin.m` to the public repo); remote push from `feature/integration` awaits owner execution of safe merge commands restoring `.gitignore`.
