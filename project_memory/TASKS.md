# Requirements and Task Tracking

Allowed statuses (per `AGENTS.md` Section 6):
`TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`

> A task cannot be marked `VERIFIED` without actual supporting evidence logged in `project_memory/VERIFICATION.md`.

---

## Phase 0 & Phase 1 — Infrastructure, Specification & Resource Setup

| Task ID | Title | Requirement Ref | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- |
| `TASK-001` | Initialize persistent multi-agent collaboration infrastructure | S001 Task; `AGENTS.md` Sec. 3–6, 9, 11 | `VERIFIED` | `VER-001`, `VER-002` | Complete |
| `TASK-002` | Review `FinalProject_RDKDC_2026F.pdf` and create `REQUIREMENTS.md` | `FinalProject_RDKDC_2026F.pdf` pp. 1–6; `AGENTS.md` Sec. 1, 5, 7 | `VERIFIED` | `VER-004`; `project_memory/REQUIREMENTS.md` | Complete; resolve open ambiguities (`ISS-006`) with instructor/TAs |
| `TASK-003` | Initialize local Git & integrate private GitHub remote (`origin/main`) | S003 Git/GitHub Task; `AGENTS.md` Sec. 10; `DEC-002`, `DEC-003`, `ISS-008` | `BLOCKED` | Local Git verified (`VER-003`, commit `c98c178`); GitHub preflight stopped (`VER-006`: API 404 + `git ls-remote` auth missing) | Student to confirm `DiDBro/RDKDC_JHU_2026fall_FInal` is Private and configure secure Git auth (`ISS-008`); then tighten `.gitignore`, update `AGENTS.md`, inspect remote history, rename `master`→`main` if approved, and push |
| `TASK-004` | Read-only inspection of MATLAB, ROS 2, RViz, and UR5(e) environment | `REQ-SW-01`–`04`, `REQ-SIM-01`; `AGENTS.md` Sec. 8; `ISS-003` | `TODO` | None | Run read-only checks for MATLAB, ROS 2 distro/workspaces, RViz, and UR5(e) packages; log in `environment/` |
| `TASK-005` | Inventory existing lab/HW/MATLAB/ROS 2 resources & confirm lab logistics | `REQ-SW-02`, `REQ-SW-04`, `REQ-FRM-03`, `REQ-SUB-01`; `ISS-004` | `IN_PROGRESS` | `VER-005`; `project_memory/RESOURCE_INVENTORY.md` (accessible workspace scanned) | Student to provide paths to prior labs (Lab 3, RR lab), HW code, `ur_interface`, `urInvKin.m`, Keating `[1]`, and confirm UR5 vs. UR5e |
| `TASK-006` | Maintain complete AI prompt/answer archive & final PDF export | `REQ-AI-02`; `AGENTS.md` Sec. 9; `ISS-005` | `IN_PROGRESS` | `ai_records/SESSION_INDEX.md`, `S001_2026-12-11.md`, `S002_2026-12-11.md` | Student to verify/export complete S001 & S002 chat transcripts (including final responses) and compile PDF for report submission |

---

## Assignment Technical & Deliverable Tasks (Derived from `project_memory/REQUIREMENTS.md`)

*(All assignment design, math derivations, code implementation, testing, and report writing must be performed independently by the student per `AGENTS.md` Section 2.)*

| Task ID | Title | Requirement Ref | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- |
| `TASK-007` | Resolve specification ambiguities & record team/hardware decisions | `AMB-01`–`AMB-10` (`ISS-006`); `REQ-DEMO-01`, `REQ-SUB-01`–`04` | `BLOCKED` | Ambiguities cataloged in `REQUIREMENTS.md` Sec. 12 | Student/TA confirmation on 2 vs. 3 algorithms (`AMB-01`), bare `tool0` vs. pen gripper (`AMB-04`), robot type (`ur5`/`ur5e`), team info, and demo slot |
| `TASK-008` | Verify coordinate frames (`base_link`, `tool0`, `S`, `T`, optional `pen_tip`) & FK-vs-IK consistency | `REQ-FRM-01`–`04`, `REQ-SW-06` | `TODO` | None (depends on `TASK-005`, `TASK-007`) | Student to align FK with Keating `[1]` / Lab 3 UR5(e) dimensions, run instructor Test Function, and physically measure pen gripper if used |
| `TASK-009` | Design Cartesian ($SE(3)$) push-and-place trajectory & pose-teaching workflow | `REQ-OBJ-01`–`06`, `REQ-SW-02`–`03`, `REQ-MATH-01` | `TODO` | None (depends on `TASK-007`, `TASK-008`) | Student to design home pose, teach-`(1)` via `ur_interface` pendant/ROS switching, push `(1)`→`(end)` (~3 cm), compute `(2)` from `(end)`, and return push |
| `TASK-010` | Implement & verify safety checks (table surface, joint limits, singularities, etc.) | `REQ-SAFE-01`–`02` | `TODO` | None (depends on `TASK-008`, `TASK-009`) | Student to define and implement safety checks across both RR and IK modes; verify in simulation before hardware |
| `TASK-011` | Implement Resolved-Rate (RR) control mode in `ur_project.m` | `REQ-CTL-01`–`02`, `REQ-SW-01`, `REQ-MATH-02` | `TODO` | None (depends on `TASK-005`, `TASK-008`–`010`) | Student to integrate Jacobian-based RR control into `ur_project.m` |
| `TASK-012` | Implement Inverse Kinematics (IK) control mode & "best" solution selector in `ur_project.m` | `REQ-CTL-01`, `REQ-CTL-03`, `REQ-SW-01`, `REQ-SW-04` | `TODO` | None (depends on `TASK-005`, `TASK-008`–`010`) | Student to integrate `urInvKin.m` (`6 x 8` solutions), design/justify best-solution selection criterion, and integrate into `ur_project.m` |
| `TASK-013` | Test & verify both control modes in RViz simulation and log $d_{SO(3)}$, $d_{\mathbb{R}^3}$ errors | `REQ-SIM-01`–`02`, `REQ-ERR-01`, `REQ-OBJ-07` | `TODO` | None (depends on `TASK-004`, `TASK-010`–`012`) | Student to test with `gst1`/`gst2` and multiple poses in RViz; record actual observed errors in `results/` and `VERIFICATION.md` |
| `TASK-014` | Execute physical UR5(e) testing & complete live demonstration (student-operated under lab safety rules) | `REQ-DEMO-01`, `REQ-SAFE-01`–`03`, `REQ-DL-03` | `TODO` | None (depends on `TASK-013`) | Student to run supervised physical UR5(e) testing and complete live demo (presumably Dec. 16, 2026); RViz alone is NOT proof of physical safety |
| `TASK-015` | Prepare & verify final Gradescope ZIP (`FinalProject_TEAM#_MemberInitials`) and PDF Report (`FinalProjectReport_TEAM#_MemberInitials`) | `REQ-SUB-01`–`04`, `REQ-AI-02`, `REQ-ERR-01`, `REQ-DL-02` | `TODO` | None (depends on `TASK-006`, `TASK-013`, `TASK-014`) | Student to write report (workflow, IK selection rationale, simulation errors, considerations, team workload, AI transcript PDF), test standalone ZIP, and submit by Dec. 16, 2026 midnight ET |
| `TASK-016` | [OPTIONAL / EXTRA CREDIT] Extra task using inverse/differential kinematics | `REQ-EC-01`, `REQ-SAFE-03` | `TODO` | None (strictly gated on completing `TASK-009`–`014` + TA/instructor safety approval) | Do not begin until main task is fully complete and TA/instructor approves |
