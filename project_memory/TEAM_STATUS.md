# Team Status

Latest evidence update: 2026-12-13, MA-20261213T035407+0800-5e51ac83. See [progress report](PROGRESS_2026-12-13.md); older dated infrastructure summary below is historical. B/D private progress is not inferred.

Updated: 2026-12-12T10:32:00+08:00 · Maintainer: **Di Xiao (Member A — Designated Project Lead)** · Session: `OWNER-20261212T103200+0800-02811af0`

| Member Slot | Assigned Member (Proposal Status) | Branch | Primary Global Tasks | Immediate Active Tasks | Status | Key Dependencies / Blockers | Work Package & Handoff |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Member A** | **Di Xiao (DX)** — Lead *(owner-approved)* | `feature/integration` | `TASK-007`, `TASK-009`, `TASK-010`, `TASK-014`, `TASK-018` | `MA-WP-001` (TA Qs + `urInvKin.m`), `MA-WP-002` (`INTERFACES.md`), `MA-WP-003` | `IN_PROGRESS` | `ISS-004` (`urInvKin.m`/Test Function), `ISS-006`, teammate acknowledgements (`ISS-010`) | [`WORK_PACKAGE`](../members/member_a/WORK_PACKAGE.md) · [`HANDOFF`](../members/member_a/HANDOFF.md) |
| **Member B** | **Chuhan Zhang (CZ)** *(pending ack)* | `feature/kinematics` | `TASK-008`, `TASK-012` | `MB-ONBOARD-001`/`002`, `MB-WP-001` (`Lab3` FK audit), `MB-WP-002` (IK selector design) | `TODO` | Member B ack (`ISS-010`), `ISS-004` (`urInvKin.m`, Test Function, Keating `[1]`), `ISS-006`, `ISS-009`, `INTERFACES.md` | [`WORK_PACKAGE`](../members/member_b/WORK_PACKAGE.md) · [`HANDOFF`](../members/member_b/HANDOFF.md) |
| **Member C** | **Zixuan Chen (ZC)** — local delivery received; formal acknowledgement record pending | `feature/rr-control` | `TASK-011` | Delivery review; RC-01/ISS-011; interface/runtime integration | `TEST_PENDING` | Offline suite reproduced (`VER-014`); model/interface, runtime/RViz and version/PR pending | [Review](REVIEW_MEMBER_C_2026-12-13.md); C updates own member memory |
| **Member D** | **Ruihan Zhang (RZ)** *(pending ack)* | `feature/verification` | `TASK-006`, `TASK-013`, `TASK-015` | `MD-ONBOARD-001`/`002`, `MD-WP-001` (report outline), `MD-WP-002` (logging schema), `MD-WP-003` (AI archive audit) | `TODO` | Member D ack (`ISS-010`), `ISS-005` (full team exports + Turn 4 redaction), `ISS-006` (`AMB-01`/`08`/`10`), `INTERFACES.md`, integrated PRs | [`WORK_PACKAGE`](../members/member_d/WORK_PACKAGE.md) · [`HANDOFF`](../members/member_d/HANDOFF.md) |

## Global Summary

- **Completed Infrastructure & Phase 1**: `TASK-001`–`TASK-005`, `TASK-017`, and `TASK-018` (`VER-001`–`VER-013`).
- **Lab 3 Consolidation (`VER-013`)**: Local `Lab3/rdkdclab3/Lab3_Code/` (`urFwdKin.m`, `urBodyJacobian.m`, `urRRcontrol.m`, `getXi.m`, `manipulability.m`) is now consolidated into `RESOURCE_INVENTORY.md`, `GAP_ANALYSIS.md`, `ISSUES.md`, `VERIFICATION.md`, and `PROJECT_PLAN.md`; kept strictly Git-ignored.
- **Top Critical Blockers**:
  1. `ISS-004` (Partially Resolved): Official **`urInvKin.m`** (or `ur5InvKin.m`), instructor **FK-vs-IK Test Function**, official **Lab 3 handout**, and **Keating `[1]`** are still MISSING.
  2. `ISS-006` (`TASK-007`): TA clarifications needed for `AMB-01` (2 vs. 3 algorithms), `AMB-04` (bare `tool0` vs. pen gripper), `AMB-06` (`ur5` vs. `ur5e`), `AMB-08` (`TEAM#` & demo slot), `AMB-10` (AI PDF bundling).
  3. `ISS-010` / `INTERFACES.md`: Pending individual acknowledgements from Members B, C, D and human team sign-off of `INTERFACES.md`.
  4. `ISS-009`: Concrete integration hazards (UR5e hardcoded lengths, unused `type`, `[v; w]` vs. `[w; v]`, duplicate MATLAB helpers / path shadowing, Conda Python 3.13 vs. ROS 2 Python 3.12).
  5. `ISS-005`: Complete client-UI transcript exports & Turn 4 (`S004`) revoked-token redaction required for final PDF submission (`REQ-AI-02`).
- **Branch Protection**: Unverified on GitHub server; PR review and ownership boundaries are governed by `AGENTS.md` and `COLLABORATION_PROTOCOL.md`.

## Status Update — 2026-12-13T04:50+08:00 (`MA-20261213T044726+0800-e52d8b41`)

- **Member A (`IN_PROGRESS`)**: Completed `VER-015`–`VER-018` (Lab 3 qualification, ROS 2 bridge/path audit, legacy UR5 IK audit, canonical helper diff & `frame_publisher` 1500 ms check). Proposed takeover of `TASK-008a–e` FK sub-requirements (`008a–d` verified offline/read-only) pending Member B coordination. `TASK-009`/`010` `IN_PROGRESS`.
- **Member B (`TODO` / `BLOCKED` on UR5e IK)**: Retains UR5e IK, IK control/selector, final FK-vs-IK verification, and `TASK-012`. Legacy 2023 `ur5InvKin.m` recovered locally (`FAILED` for UR5e; silent `real()` truncation & `theta5=0` NaN hazards communicated via `IK_QUALIFICATION_AUDIT.md`).
- **Member C (`TEST_PENDING`)**: Local package offline-verified (`VER-014`); `ISS-011` (`finalJoints`), position-mode/stop compatibility (`VER-016`), and PR on `feature/rr-control` pending.
- **Member D (`TODO` — RViz ready)**: `rdkdc_ws/install` binaries + MATLAB ROS Toolbox 25.2 verified (`VER-016`); `frame_publisher` rebroadcasts `/tf` every 1500 ms (`VER-018`); ready for hash-bound RViz `urFwdKin` vs `tool0` check.

## Status Update — 2026-12-13T06:20+08:00 (`MA-20261213T061520+0800-4c9b7e10`)

- **Member A (`IN_PROGRESS`)**: Completed `VER-019` (`TASK-009a–c`, `TASK-010a–b` verified via read-only driver/launch/C-contract audits). Identified sim-vs-hw freedrive divergence, `ur5e_interface.launch.py` `controller_config_file` vs. `controllers_file` mismatch, and exact `rdkdc_rr` adapter/safety obligations. `TASK-009d` & `TASK-010d` student specs actionable now.
- **Member D (`TODO` — RViz FK-vs-`tool0` Handoff Ready)**: Concise handoff prepared in `members/member_a/HANDOFF.md` for independent RViz `urFwdKin` vs. `tool0` verification (requiring file SHA-256s, actual `/joint_states` + `tool0` TF timestamps, settled checks, and observed $d_{\mathbb{R}^3}$/$d_{SO(3)}$; warning against `frame_publisher` 1500 ms rebroadcast timestamps).
- **Member B / C**: No new remote commits/PRs (`origin/feature/{kinematics,rr-control,verification,main}` all remain at `64bc8ff`).
