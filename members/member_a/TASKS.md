# Member A — Task Register

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`.
*(Retired S008 IDs `MA-001`–`MA-005` are preserved in Git history `e4366fd` and NOT reused.)*

| Task ID | Global Ref | Work | Status | Dependencies | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- | --- |
| `MA-ONBOARD-001` | `TASK-017`, `TASK-018`, `DEC-007` | Owner-approved role, Project Lead designation, branch (`feature/integration`), and scope | `VERIFIED` | Owner approval | `DEC-007`, `TEAM_ASSIGNMENTS.md` | Collect teammate acknowledgements for Members B, C, D |
| `MA-ONBOARD-002` | `AGENTS.md` §§3–4; `TASK-018` | Confirm isolated workspace on `feature/integration` and start first `MA-*` session | `TODO` | `MA-ONBOARD-001` | None | Switch to `feature/integration` (or isolated worktree) and record first `MA-*` session ID |
| `MA-WP-001` | `TASK-007`, `ISS-004`, `ISS-006` | Resolve `AMB-01`–`AMB-10` with TAs, confirm `TEAM#` & demo slot, and obtain official `urInvKin.m` + FK-vs-IK Test Function | `IN_PROGRESS` | External TA / Canvas access | Ambiguities & gaps cataloged (`VER-004`, `VER-013`) | Contact instructor/TAs immediately (Dec. 12) and log approved answers in `DECISIONS.md` |
| `MA-WP-002` | `INTERFACES.md`, `ISS-009`, `ISS-010` | Coordinate all 4 humans to fill in and sign off `project_memory/INTERFACES.md` | `TODO` | Teammate onboarding + `MA-WP-001` | Unfilled checklist prepared (`VER-013`) | Review checklist with Members B, C, D and freeze approved contract |
| `MA-WP-003` | `TASK-009` | Design `ur_project.m` control-selection & freedrive teach-`(1)` / compute-`(2)` workflow architecture | `TODO` | `MA-WP-002` | `ur5_interface.m` verified (`VER-008`, `VER-009`) | Independently outline workflow & implement after `INTERFACES.md` freeze |
| `MA-WP-004` | `TASK-009`, `TASK-010` | Implement `ur_project.m` integration and safety checks (table $z_{\min}$, joint limits, `speed_limit`, singularity abort) | `BLOCKED` | `MA-WP-002`, Member B PR (`TASK-008`/`012`), Member C PR (`TASK-011`) | None | Integrate approved modules, run offline safety unit tests, open PR for review |
| `MA-WP-005` | `TASK-014`, `TASK-015` | Coordinate supervised physical UR5(e) testing, live Dec. 16 demo, and standalone ZIP verification | `BLOCKED` | Member D RViz verification (`TASK-013`), lab access, Hardware Safety Gate H1 | None | Run student-supervised air-test & live demo; dry-run unzipped submission ZIP |
