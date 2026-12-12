# Member C — Task Register

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`.
*(Retired S008 IDs `MC-001`–`MC-004` are preserved in Git history `e4366fd` and NOT reused.)*

| Task ID | Global Ref | Work | Status | Dependencies | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- | --- |
| `MC-ONBOARD-001` | `TASK-017`, `TASK-018`, `DEC-007` | Acknowledge owner-proposed assignment (Zixuan Chen, Diff. Kin. & RR Control, `feature/rr-control`) | `TODO` | Member C acknowledgement | Owner approval recorded (`DEC-007`) | Confirm role/branch in first `MC-*` session |
| `MC-ONBOARD-002` | `AGENTS.md` §§3–4; `TASK-018` | Set up independent clone or isolated worktree on `feature/rr-control` and record first handoff | `TODO` | `MC-ONBOARD-001` | None | Switch to `feature/rr-control` and start `MC-*` session |
| `MC-WP-001` | `TASK-011`, `INTERFACES.md`, `ISS-009` | Audit local `Lab3` `urBodyJacobian.m`, `getXi.m`, `manipulability.m`, `urRRcontrol.m` (UR5e hardcoding, unused `type`, `[v; w]`, cm vs. m) & propose RR rows for `INTERFACES.md` | `TODO` | None (can start immediately) | `Lab3` audit (`VER-013`) | Review files & contribute to `INTERFACES.md` sign-off with Members A & B |
| `MC-WP-002` | `TASK-011`, `REQ-MATH-02` | Independently run offline numerical finite-difference check of `urBodyJacobian.m` against `urFwdKin.m` and test `getXi.m` edge cases (no robot motion) | `TODO` | None (can start immediately) | None | Run student offline check & log actual observed residuals |
| `MC-WP-003` | `TASK-011`, `REQ-CTL-01`–`02` | Implement/adapt student-authored Jacobian & RR push-and-place module (SI units, safety/singularity hooks, confirmed model & `AMB-01` scope), test offline & open PR to `main` | `BLOCKED` | Signed `INTERFACES.md`, `AMB-01`, `AMB-04`, `AMB-06`, Member B aligned FK (`TASK-008`), Member A safety contract (`TASK-010`) | None | Implement independently, push to `feature/rr-control`, open PR for Member A review |
