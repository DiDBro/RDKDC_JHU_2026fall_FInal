# Requirements and Task Tracking

Allowed statuses (per `AGENTS.md` Section 6):
`TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`

> A task cannot be marked `VERIFIED` without actual supporting evidence logged in `project_memory/VERIFICATION.md`.
> Each active assignment task below has **exactly one primary owner** (`DEC-007`); supporting contributors are documented in each member's `WORK_PACKAGE.md`.

---

## Phase 0 & Phase 1 — Infrastructure, Specification, Resource & Launch Setup

| Task ID | Title | Primary Owner | Requirement Ref | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- | --- |
| `TASK-001` | Initialize persistent multi-agent collaboration infrastructure | Owner / Lead | S001 Task; `AGENTS.md` Sec. 3–6, 9, 11 | `VERIFIED` | `VER-001`, `VER-002` | Complete |
| `TASK-002` | Review `FinalProject_RDKDC_2026F.pdf` and create `REQUIREMENTS.md` | Owner / Lead | `FinalProject_RDKDC_2026F.pdf` pp. 1–6 | `VERIFIED` | `VER-004`; `project_memory/REQUIREMENTS.md` | Complete; resolve `ISS-006` with TAs |
| `TASK-003` | Initialize local Git & integrate private GitHub remote (`origin/main`) | Owner / Lead | `AGENTS.md` Sec. 4, 10, 11; `DEC-002`, `DEC-003` | `VERIFIED` | `VER-003`, `VER-006`, `VER-007` | Complete |
| `TASK-004` | Read-only inspection of MATLAB, ROS 2, RViz, and UR5(e) environment | Owner / Lead | `REQ-SW-01`–`04`, `REQ-SIM-01`; `ISS-003` | `VERIFIED` | `VER-008`; `environment/ENVIRONMENT_STATUS.md` | Complete; watch Conda Python 3.13 vs. 3.12 (`ISS-009`) |
| `TASK-005` | Inventory course/lab resources & create gap analysis + plan | Owner / Lead | `REQ-SW-02`, `REQ-SW-04`, `REQ-FRM-03`; `ISS-004` | `VERIFIED` | `VER-005`, `VER-009`, `VER-010`, `VER-013` | Complete (including Lab 3 consolidation); obtain missing `urInvKin.m`/Test Function (`ISS-004`) |
| `TASK-017` | Complete provisional multi-member collaboration infrastructure & sync | Owner / Lead | `DEC-006`; `ISS-010` | `VERIFIED` | `VER-012` (`a473ff7` / `64bc8ff` across all 5 branches) | Complete |
| `TASK-018` | Finalize owner-approved team allocation, Lab 3 consolidation, work packages, agent prompts, `INTERFACES.md` checklist, README & Dec. 12–16 parallel schedule | **Member A (Di Xiao)** *(Owner)* | `DEC-007`; Owner Launch Request | `IN_PROGRESS` | `VER-013` (44 files / 100 links OK, `git diff --check` OK, `NO_SECRETS_FOUND`, `Lab1/` & `Lab3/` ignored; local commit & 4 feature branches fast-forwarded; remote push blocked on expired HTTPS cache) | Owner refreshes local HTTPS credential cache and pushes `main` + 4 feature branches to `origin`, then mark `VERIFIED` |

---

## Assignment Technical & Deliverable Tasks (Single Primary Owner Per Task — `DEC-007`)

*(Use the current AI-assistance scope in `AGENTS.md` Section 2 / `DEC-009`: AI generation/modification of algorithms and corresponding MATLAB source code is owner-authorized. Preserve accurate authorship, human accountability and actual evidence.)*

| Task ID | Title | Primary Owner | Requirement Ref | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- | --- |
| `TASK-006` | Coordinate team AI prompt/answer archive, Turn 4 redaction & final PDF export | **Member D (Ruihan Zhang)** | `REQ-AI-02`; `AGENTS.md` Sec. 9; `ISS-005` | `IN_PROGRESS` | `ai_records/SESSION_INDEX.md`, local `S001–S008` & `OWNER-*` archives | Collect complete client exports from all 4 members, redact Turn 4 revoked token, confirm `AMB-10` bundling |
| `TASK-007` | Resolve specification ambiguities (`AMB-01`–`AMB-10`) & record team/hardware/demo decisions | **Member A (Di Xiao)** | `AMB-01`–`AMB-10` (`ISS-006`); `REQ-DEMO-01`, `REQ-SUB-01`–`04` | `BLOCKED` | Ambiguities cataloged in `REQUIREMENTS.md` Sec. 12 | Obtain TA/instructor answers (`AMB-01`, `04`, `06`, `08`, `10`), confirm `TEAM#` & member acknowledgements |
| `TASK-008` | Verify coordinate frames (`base_link`, `tool0`, `S`, `T`, optional `pen_tip`), robot model geometry & FK-vs-IK consistency | **Member B (Chuhan Zhang)** | `REQ-FRM-01`–`04`, `REQ-SW-06`; `ISS-004`, `ISS-009` | `BLOCKED` | `Lab3` `urFwdKin.m` audited (`VER-013`; `type` unused, UR5e hardcoded); VER-015: urFwdKin PARTIALLY_QUALIFIED (SE(3) valid ≤1.3e-15, FK(0)=gst0, `type` ignored confirmed; official FK-vs-IK still missing) | Obtain official `urInvKin.m` & FK-vs-IK Test Function (`ISS-004`), sign `INTERFACES.md`, run Test Function & measure pen gripper if used |
| `TASK-009` | Design & implement Cartesian ($SE(3)$) push-and-place orchestration, pose teaching & `ur_project.m` mode selection | **Member A (Di Xiao)** | `REQ-OBJ-01`–`06`, `REQ-SW-01`–`03`, `REQ-MATH-01` | `TODO` | `ur5_interface.m` verified (`VER-008`, `VER-009`) | Freeze `INTERFACES.md`, then implement `ur_project.m` integrating Member B & C modules |
| `TASK-010` | Implement & verify integrated safety checks (table $z_{\min}$, joint limits, `speed_limit`, singularity abort) | **Member A (Di Xiao)** | `REQ-SAFE-01`–`02` | `TODO` | `ur5_interface.speed_limit` (`0.25`) & `Lab3` `manipulability.m` noted; VER-015: manipulability detects elbow/wrist singularities (σ_min≈1e-17); no joint-limit/table checks exist in Lab 3; thresholds unapproved | Freeze safety thresholds in `INTERFACES.md` (measure workbench), implement & run offline unit tests (M2) |
| `TASK-011` | Verify/adapt differential kinematics (Jacobian) & Resolved-Rate (RR) control mode | **Member C (Zixuan Chen)** | `REQ-CTL-01`–`02`, `REQ-MATH-02`; `ISS-009` | `TEST_PENDING` | `VER-014`: local C delivery, unchanged source manifest and independently reproduced offline/mock suite; AI provenance confirmed; VER-015: Lab 3 Jacobian vs FD 1.1e-9; C model identical to Lab 3 (not independent); urRRcontrol UNVERIFIED (historical only) | Resolve RC-01/ISS-011; approve interfaces/model; submit reviewed version and complete runtime/RViz verification before full acceptance |
| `TASK-012` | Integrate official `urInvKin.m` & implement IK control mode + "best" solution selector & report rationale | **Member B (Chuhan Zhang)** | `REQ-CTL-01`, `REQ-CTL-03`, `REQ-SW-04` | `BLOCKED` | `REQUIREMENTS.md` (`6 x 8` output spec); VER-015: urInvKin/ur5InvKin/Test Function re-searched, not found | Design selection criteria now; implement & verify once official `urInvKin.m` (`ISS-004`) and `INTERFACES.md` are ready |
| `TASK-013` | Execute multi-pose RViz simulation verification (`gst1`, `gst2`, workbench poses) & log observed $d_{SO(3)}$, $d_{\mathbb{R}^3}$ errors | **Member D (Ruihan Zhang)** | `REQ-SIM-01`–`02`, `REQ-ERR-01`, `REQ-OBJ-07` | `TODO` | RViz launch stacks verified (`VER-008`) | Propose `results/` schema now; execute full RViz runs once Member A/B/C PRs merge to `main` (M3) |
| `TASK-014` | Execute student-supervised physical UR5(e) testing & complete live demonstration | **Member A (Di Xiao)** *(All participate)* | `REQ-DEMO-01`, `REQ-SAFE-01`–`03`, `REQ-DL-03` | `TODO` | Hardware launch files on disk (`VER-008`) | Strictly gated on M1–M3, confirmed lab access, physical measurements & Hardware Safety Gate H1 (RViz ≠ physical safety) |
| `TASK-015` | Prepare & verify final Gradescope ZIP (`FinalProject_TEAM#_MemberInitials`) and PDF Report (`FinalProjectReport_TEAM#_MemberInitials`) | **Member D (Ruihan Zhang)** *(ZIP check with Member A)* | `REQ-SUB-01`–`04`, `REQ-AI-02`, `REQ-ERR-01`, `REQ-DL-02` | `TODO` | `report/` & `CONTRIBUTION_MATRIX.md` ready | Draft outline now; populate observed results & redacted AI PDF, dry-run unzipped ZIP, single member submits by Dec. 16 midnight ET (M5) |
| `TASK-016` | [OPTIONAL / EXTRA CREDIT] Extra task using inverse/differential kinematics | **Unassigned (Deferred)** | `REQ-EC-01`, `REQ-SAFE-03` | `TODO` | None | Strictly deferred until all mandatory tasks (`TASK-006`–`TASK-015`) are verified and TA/instructor approves safety |
