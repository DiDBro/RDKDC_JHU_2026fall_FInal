# Member D — Task Register

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`.
*(Retired S008 IDs `MD-001`–`MD-004` are preserved in Git history `e4366fd` and NOT reused.)*

| Task ID | Global Ref | Work | Status | Dependencies | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- | --- |
| `MD-ONBOARD-001` | `TASK-017`, `TASK-018`, `DEC-007` | Acknowledge owner-proposed assignment (Ruihan Zhang, Simulation, Verification & Docs, `feature/verification`) | `TODO` | Member D acknowledgement | Owner approval recorded (`DEC-007`) | Confirm role/branch in first `MD-*` session |
| `MD-ONBOARD-002` | `AGENTS.md` §§3–4; `TASK-018` | Set up independent clone or isolated worktree on `feature/verification` and record first handoff | `TODO` | `MD-ONBOARD-001` | None | Switch to `feature/verification` and start `MD-*` session |
| `MD-WP-001` | `TASK-015`, `REQ-SUB-03` | Create student-authored report outline under `report/` aligned to all `REQ-SUB-03` sections (empty result placeholders only) | `TODO` | None (can start immediately) | `REQUIREMENTS.md` | Draft report structure & section checklist |
| `MD-WP-002` | `TASK-013`, `INTERFACES.md`, `REQ-ERR-01` | Propose `results/` error-logging schema ($d_{SO(3)}$, $d_{\mathbb{R}^3}$) in `INTERFACES.md` and prepare RViz multi-pose test plan (`gst1`, `gst2`, workbench poses) | `TODO` | None (can start immediately) | `REQUIREMENTS.md`, `ENVIRONMENT_STATUS.md` | Contribute verification rows to `INTERFACES.md` sign-off |
| `MD-WP-003` | `TASK-006`, `REQ-AI-02`, `ISS-005` | Coordinate local AI transcript collection across all 4 members and verify Turn 4 (`S004`) revoked-token redaction plan | `IN_PROGRESS` | All 4 members' local exports + `AMB-10` | `ai_records/SESSION_INDEX.md` | Collect exports continuously; confirm PDF bundling rule (`AMB-10`) |
| `MD-WP-004` | `TASK-013`, `REQ-SIM-01`–`02`, `REQ-ERR-01` | Execute RViz simulation test suite across all required control modes and log actual observed $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ errors in `results/` | `BLOCKED` | Integrated code from Members A, B, C (`TASK-009`–`012`), signed `INTERFACES.md`, `AMB-01` | None | Run student RViz tests (using system Python 3.12 if Conda conflicts) & submit PR |
| `MD-WP-005` | `TASK-015`, `TASK-006`, `REQ-SUB-01`–`04` | Finalize `FinalProjectReport_TEAM#_MemberInitials` with observed RViz + physical demo results, verified `CONTRIBUTION_MATRIX.md` workload shares, and redacted AI PDF | `BLOCKED` | `MD-WP-004`, `TASK-014`, `AMB-08`, `AMB-10`, complete team transcripts | None | Compile final PDF report & audit complete Gradescope package before Dec. 16 midnight ET |
