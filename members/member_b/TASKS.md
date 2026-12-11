# Member B Tasks — Kinematics and IK

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`

| Task ID | Global Ref | Description | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- |
| `MB-001` | `ISS-004`, `TASK-008` | Locate/verify Lab 3 UR5(e) dimensions, `urInvKin.m`, FK-vs-IK Test Function, and Keating `[1]` (keep instructor files Git-ignored) | `BLOCKED` | Not found under `/home/ubuntu/DDBRO/RDKDC/` (`VER-009`) | Retrieve from Canvas / lab / teammates |
| `MB-002` | `INTERFACES.md` | Agree with Members A, C, D on frames (`base_link`, `tool0`, `S`, `T`, `pen_tip`), twist ordering, and FK/IK function signatures | `TODO` | `INTERFACES.md` draft created | Review & sign off in `INTERFACES.md` |
| `MB-003` | `TASK-008`, `REQ-FRM-01`–`04` | Independently verify analytical FK aligned to `base_link`→`tool0` (and `tool0`↔`pen_tip` if pen gripper used) using instructor Test Function | `TODO` | Depends on `MB-001`, `MB-002`, `AMB-04`, `AMB-06` | Run Test Function & log actual error in `VERIFICATION.md` via PR |
| `MB-004` | `TASK-012`, `REQ-CTL-03` | Independently implement IK trajectory/branch-selection module ("best" of 8 solutions) & draft rationale for final report | `TODO` | Depends on `MB-002`, `MB-003` | Submit PR from `feature/kinematics` to `main` for Member A review |
