# Member D Tasks — Verification and Documentation

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`

| Task ID | Global Ref | Description | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- |
| `MD-001` | `INTERFACES.md`, `REQ-ERR-01` | Agree with team on `results/` logging format & error-metric evaluation interface ($d_{SO(3)}$, $d_{\mathbb{R}^3}$) | `TODO` | `INTERFACES.md` draft created | Review & sign off in `INTERFACES.md` |
| `MD-002` | `TASK-013`, `REQ-SIM-01`–`02` | Independently build/run RViz simulation verification tests (`gst1`, `gst2`, multi-pose) across all required control modes and log observed $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ in `results/` | `TODO` | Depends on integrated Member A/B/C modules & `AMB-01` | Run tests in RViz (never fabricate results; note RViz ≠ physical safety) |
| `MD-003` | `TASK-006`, `REQ-AI-02`, `ISS-005` | Collect complete exported AI prompt/answer transcripts from all 4 members, verify Turn 4 token redaction, and compile into PDF | `IN_PROGRESS` | `ai_records/SESSION_INDEX.md` tracks S001–S008 | Confirm `AMB-10` bundling format with TAs |
| `MD-004` | `TASK-015`, `REQ-SUB-03` | Draft `FinalProjectReport_TEAM#_MemberInitials` under `report/` (workflow, IK selection rationale, observed simulation errors, considerations, verified workload distribution from `CONTRIBUTION_MATRIX.md`, AI PDF) | `TODO` | Depends on `MD-002`, `MD-003`, `TASK-014` | Submit PR from `feature/verification` to `main` for Member A review |
