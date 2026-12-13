# Team Assignments (Owner-Approved Proposed Roster)

Updated: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0` · Authorized by: **Di Xiao (Repository Owner & Designated Project Lead)**

These assignments are **owner-approved proposed assignments, pending acknowledgement by individual team members** (`DEC-007`). Do not invent the official `TEAM#`, demonstration slot, or unconfirmed technical decisions.

| Slot | Name (Initials) | Role and Primary Responsibility | Assigned Branch | Approved File Scope | Primary Global Tasks | Work Package / Prompt | Acknowledgement |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Member A** | **Di Xiao (DX)** | **Project Lead and System Integration** (`ur_project.m`, freedrive teaching, safety orchestration, PR review/merges, global memory) | `feature/integration` | `members/member_a/`, global `project_memory/` (as Lead), integration/safety MATLAB modules | `TASK-007`, `TASK-009`, `TASK-010`, `TASK-014`, `TASK-018` | [`WORK_PACKAGE.md`](../members/member_a/WORK_PACKAGE.md) · [`MEMBER_A_AGENT.md`](../prompts/MEMBER_A_AGENT.md) | **Owner-approved** |
| **Member B** | **Chuhan Zhang (CZ)** | **Kinematics and Inverse Kinematics** (frame alignment, analytical FK, `urInvKin.m` integration, IK "best" selector & rationale, tool offset) | `feature/kinematics` | `members/member_b/`, kinematics/IK/tool-transform MATLAB modules | `TASK-008`, `TASK-012` | [`WORK_PACKAGE.md`](../members/member_b/WORK_PACKAGE.md) · [`MEMBER_B_AGENT.md`](../prompts/MEMBER_B_AGENT.md) | Pending Member B acknowledgement |
| **Member C** | **Zixuan Chen (ZC)** | **Differential Kinematics and Resolved-Rate Control** (Body/Spatial Jacobian, twist/unit consistency, RR controller, singularity handling) | `feature/rr-control` | `members/member_c/`, differential-kinematics/RR MATLAB modules | `TASK-011` | [`WORK_PACKAGE.md`](../members/member_c/WORK_PACKAGE.md) · [`MEMBER_C_AGENT.md`](../prompts/MEMBER_C_AGENT.md) | Pending Member C acknowledgement |
| **Member D** | **Ruihan Zhang (RZ)** | **Simulation, Verification and Documentation** (RViz multi-pose testing, $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ logging, report authoring, AI transcript PDF coordination) | `feature/verification` | `members/member_d/`, `results/`, `report/`, verification scripts | `TASK-006`, `TASK-013`, `TASK-015` | [`WORK_PACKAGE.md`](../members/member_d/WORK_PACKAGE.md) · [`MEMBER_D_AGENT.md`](../prompts/MEMBER_D_AGENT.md) | Pending Member D acknowledgement |

- **Designated Project Lead**: **Di Xiao (Member A)** (`DEC-007`).
- **Official Team Number (`TEAM#`)**: **TBD** (do not invent; record once confirmed for Gradescope filenames).
- **Optional Extra Credit (`TASK-016`)**: Unassigned and strictly deferred until all mandatory tasks (`TASK-007`–`TASK-015`) are verified and instructor/TA safety approval is obtained.
- **Isolation & Ownership Rules**:
  - One active writer per isolated clone or Git worktree; one designated owner per feature branch.
  - Di Xiao (Member A, Project Lead) maintains global `STATE.md`, `TASKS.md`, `HANDOFF.md`, `TEAM_STATUS.md`, `CONTRIBUTION_MATRIX.md`, and `ai_records/SESSION_INDEX.md`.
  - Members B, C, and D maintain their own `members/member_<x>/` files and propose shared or `INTERFACES.md` updates via Pull Request for Lead + affected-human review.

## Assignment Approval Record

| Member / Workstream | Owner Decision | Member Acknowledgement | Date | Decision Reference |
| --- | --- | --- | --- | --- |
| Member A — Di Xiao (`feature/integration`, Project Lead) | Approved | Owner-acknowledged | 2026-12-12 | `DEC-007` |
| Member B — Chuhan Zhang (`feature/kinematics`) | Approved (proposed) | Pending | 2026-12-12 | `DEC-007` |
| Member C — Zixuan Chen (`feature/rr-control`) | Approved (proposed) | Pending | 2026-12-12 | `DEC-007` |
| Member D — Ruihan Zhang (`feature/verification`) | Approved (proposed) | Pending | 2026-12-12 | `DEC-007` |

## Proposed `TASK-008` Sub-Requirement Redistribution — 2026-12-13 (Pending Member B Coordination)

*Historical ownership preserved: Member B (Chuhan Zhang) remains original primary owner of `TASK-008` (`DEC-007`). Member B's branch (`feature/kinematics`) and `members/member_b/` are unmodified.*

- **Proposed transfer to Member A (Di Xiao)**: `TASK-008a` FK qualification, `TASK-008b` UR5e geometric model verification, `TASK-008c` DH-to-POE coordinate-frame verification (with `theta1 + pi` adjustment), `TASK-008d` canonical MATLAB dependency verification, and `TASK-008e` FK integration readiness (`VER-015`–`VER-018`).
- **Retained by Member B (Chuhan Zhang)**: UR5e-compatible inverse kinematics, IK control and "best" solution selector, final UR5e FK-vs-IK verification, optional `g_tool0_pen` offset, and full ownership of `TASK-012`.
