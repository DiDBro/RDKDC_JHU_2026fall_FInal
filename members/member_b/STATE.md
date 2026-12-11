# Member B State — Kinematics and IK

- **Role**: Member B — Kinematics and IK
- **Assigned Student**: `[TBD — Confirm in project_memory/TEAM_ASSIGNMENTS.md]`
- **Assigned Branch**: `feature/kinematics`
- **Last Updated**: 2026-12-11 14:49 CST (+0800)
- **Status**: Initialized (Multi-member collaboration upgrade baseline)

## Ownership Scope
- Coordinate-frame alignment (`base_link`, `tool0`, `S`, `T`, optional `pen_tip`), analytical Forward Kinematics (Keating `[1]` / Lab 3 UR5(e) link dimensions), `urInvKin.m` integration (`6 x 8` output), "best" IK solution selection & report justification, and FK-vs-IK consistency verification.
- **Governance Boundary**: Maintain ONLY `members/member_b/*` and code on `feature/kinematics`. Do **NOT** directly overwrite shared global `project_memory/STATE.md`, `TASKS.md`, or `HANDOFF.md`; propose global/interface updates via PR to Member A.

## Current Blockers
- `ISS-004`: Missing `Lab3_Work` / UR5e link dimensions, instructor `urInvKin.m` (`ur5InvKin.m`), FK-vs-IK Test Function, analytical FK, and Keating `[1]` reference.
- `ISS-006`: Confirm UR5 vs. UR5e (`AMB-06`), bare `tool0` vs. pen gripper (`AMB-04`), and physical measurement of pen length (`122.28 mm` marked `SHOULD MEASURE`).
- `INTERFACES.md`: Awaiting human agreement on twist ordering (`[w; v]` vs. `[v; w]`), frames, and function signatures.
