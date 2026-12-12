# Member A — Task Register

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`.
*(Retired S008 IDs `MA-001`–`MA-005` are preserved in Git history `e4366fd` and NOT reused.)*

| Task ID | Global Ref | Work | Status | Dependencies | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- | --- |
| `MA-ONBOARD-001` | `TASK-017`, `TASK-018`, `DEC-007` | Owner-approved role, Project Lead designation, branch (`feature/integration`), and scope | `VERIFIED` | Owner approval | `DEC-007`, `TEAM_ASSIGNMENTS.md` | Collect teammate acknowledgements for Members B, C, D |
| `MA-ONBOARD-002` | `AGENTS.md` §§3–4; `TASK-018` | Start Member A session on assigned branch | `VERIFIED` | `MA-ONBOARD-001` | MA-20261212T110459+0800-ebecba78: owner identity, outgoing-agent stop confirmation, clean safe switch, one listed worktree and live refs | Maintain one writer; coordinate reviewed package distribution to B/C/D |
| `MA-WP-001` | `TASK-007`, `ISS-004`, `ISS-006` | Official resource retrieval and TA clarification | `IN_PROGRESS` | External TA / Canvas access | HANDOFF §3 question draft; owner reports TA-confirmed UR5e (`DEC-008`); no new files recovered | Di Xiao sends questions; record answers/source/version; resolve tool choice and model scope |
| `MA-WP-002` | `INTERFACES.md`, `ISS-009`, `ISS-010` | Coordinate human interface review and sign-off | `IN_PROGRESS` | Team acknowledgements and relevant TA answers | `DEC-008`: twist/SI candidates approved for review only; INTERFACES §6 classification | Collect B/C/D row reviews and outstanding owner answers; no interface freeze yet |
| `MA-WP-003` | `TASK-009` | Prepare integration requirements; student independently designs main-program organization | `IN_PROGRESS` | Preparation independent; adopted design depends on `MA-WP-002` | HANDOFF §5 acceptance checklist; no student design claimed | Di Xiao independently drafts organization/questions; preparation need not wait for B/C implementation |
| `MA-WP-004` | `TASK-009`, `TASK-010` | Implement `ur_project.m` integration and safety checks (table $z_{\min}$, joint limits, `speed_limit`, singularity abort) | `BLOCKED` | `MA-WP-002`, Member B PR (`TASK-008`/`012`), Member C PR (`TASK-011`) | None | Integrate approved modules, run offline safety unit tests, open PR for review |
| `MA-WP-005` | `TASK-014`, `TASK-015` | Coordinate supervised physical UR5(e) testing, live Dec. 16 demo, and standalone ZIP verification | `BLOCKED` | Member D RViz verification (`TASK-013`), lab access, Hardware Safety Gate H1 | None | Run student-supervised air-test & live demo; dry-run unzipped submission ZIP |
