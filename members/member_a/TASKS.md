# Member A Tasks — Project Lead and Integration

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`

| Task ID | Global Ref | Description | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- |
| `MA-001` | `TASK-007`, `TEAM_ASSIGNMENTS.md` | Confirm team `TEAM#`, map 4 member names to Roles A–D, and resolve `AMB-01`–`AMB-10` with TAs | `BLOCKED` | Ambiguities logged in `REQUIREMENTS.md` | Record confirmed answers in `TEAM_ASSIGNMENTS.md` & `DECISIONS.md` |
| `MA-002` | `INTERFACES.md` | Coordinate human review & sign-off of `project_memory/INTERFACES.md` across Members A–D | `TODO` | Template created in S008 | Fill agreed frames, units, function signatures, and safety thresholds with team |
| `MA-003` | `TASK-009` | Independently design & implement `ur_project.m` mode selection, freedrive teach-`(1)`, `(end)→(2)` computation, and $SE(3)$ push-and-place orchestration | `TODO` | Depends on `MA-001`, `MA-002`, Member B & C modules | Begin after `INTERFACES.md` freeze |
| `MA-004` | `TASK-010` | Independently implement safety checks (table $z_{\min}$, joint limits, `speed_limit`, singularity gate) across all modes | `TODO` | Depends on `MA-002` & lab measurements | Define safety thresholds & test offline before RViz |
| `MA-005` | `TASK-014`, `TASK-015` | Coordinate PR reviews into `main`, supervised lab demo (`Dec. 16`), and standalone ZIP dry-run (`FinalProject_TEAM#_MemberInitials`) | `TODO` | Depends on `MA-003`, `MA-004`, Member D verification | Gate hardware test strictly on M1–M3 passing |
