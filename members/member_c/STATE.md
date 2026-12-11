# Member C State — Differential Kinematics and Resolved-Rate Control

- **Role**: Member C — Differential Kinematics and Resolved-Rate Control
- **Assigned Student**: `[TBD — Confirm in project_memory/TEAM_ASSIGNMENTS.md]`
- **Assigned Branch**: `feature/rr-control`
- **Last Updated**: 2026-12-11 14:49 CST (+0800)
- **Status**: Initialized (Multi-member collaboration upgrade baseline)

## Ownership Scope
- Spatial and/or Body Jacobian (`J_s` / `J_b`), twist-ordering consistency (`[w; v]` vs. `[v; w]`), $SE(3)$ Cartesian pose-error formulation, Resolved-Rate (RR) control loop (`REQ-CTL-02`), singularity monitoring/handling, and coordination with `ur5_interface` velocity/position control modes.
- **Governance Boundary**: Maintain ONLY `members/member_c/*` and code on `feature/rr-control`. Do **NOT** directly overwrite shared global `project_memory/STATE.md`, `TASKS.md`, or `HANDOFF.md`; propose global/interface updates via PR to Member A.

## Current Blockers
- `ISS-004`: Prior Lab 3 / HW Spatial & Body Jacobian and Resolved-Rate Control MATLAB implementations not found under `/home/ubuntu/DDBRO/RDKDC/` (`VER-009`).
- `ISS-006`: Confirm 2 vs. 3 algorithm cases (`AMB-01`) and UR5 vs. UR5e (`AMB-06`).
- `INTERFACES.md`: Awaiting human agreement on twist ordering, Jacobian frame convention, control loop signature, and singularity/velocity safety thresholds.
