# Member B — Task Register

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`.
*(Retired S008 IDs `MB-001`–`MB-004` are preserved in Git history `e4366fd` and NOT reused.)*

| Task ID | Global Ref | Work | Status | Dependencies | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- | --- |
| `MB-ONBOARD-001` | `TASK-017`, `TASK-018`, `DEC-007` | Acknowledge owner-proposed assignment (Chuhan Zhang, Kinematics & IK, `feature/kinematics`) | `TODO` | Member B acknowledgement | Owner approval recorded (`DEC-007`) | Confirm role/branch in first `MB-*` session |
| `MB-ONBOARD-002` | `AGENTS.md` §§3–4; `TASK-018` | Set up independent clone or isolated worktree on `feature/kinematics` and record first handoff | `TODO` | `MB-ONBOARD-001` | None | Switch to `feature/kinematics` and start `MB-*` session |
| `MB-WP-001` | `TASK-008`, `INTERFACES.md`, `ISS-009` | Audit local `Lab3` `urFwdKin.m` (`type` unused, UR5e hardcoded) and propose frame, twist-ordering & canonical-helper rules for `INTERFACES.md` | `TODO` | None (can start immediately) | `Lab3` audit (`VER-013`) | Review `urFwdKin.m` & `ur_description`; contribute to `INTERFACES.md` sign-off |
| `MB-WP-002` | `TASK-012`, `REQ-CTL-03` | Independently design IK "best" solution selection criteria (realness, joint limits, table clearance, continuity) and test cases (`gst1`, `gst2`) | `TODO` | None (can start immediately) | `REQUIREMENTS.md` | Draft selection rationale and offline check plan |
| `MB-WP-003` | `TASK-008`, `REQ-FRM-01`–`04`, `REQ-SW-06` | Validate analytical FK against official `urInvKin.m` via instructor Test Function and verify optional `tool0`↔`pen_tip` transform | `BLOCKED` | `ISS-004` (`urInvKin.m`, Test Function), `AMB-04`, `AMB-06`, signed `INTERFACES.md` | None | Run Test Function once official files & model are confirmed; record residuals |
| `MB-WP-004` | `TASK-012`, `REQ-CTL-03` | Implement student-authored FK/IK/tool-transform module, verify offline, open PR to `main`, and deliver IK rationale for report | `BLOCKED` | `MB-WP-003`, signed `INTERFACES.md` | None | Implement independently, test, push to `feature/kinematics`, open PR for Member A review |
