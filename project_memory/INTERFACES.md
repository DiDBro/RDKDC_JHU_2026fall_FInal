# Shared Technical Interface Agreement (`INTERFACES.md`)

- **Status**: **DRAFT — UNFILLED TEMPLATE REQUIRING HUMAN APPROVAL**
- **Last Updated**: 2026-12-11 14:48 CST (+0800)
- **Session**: S008
- **Governance Rule**: This file defines cross-member technical contracts (conventions, frames, units, function signatures, safety thresholds, and logging formats) so Members A, B, C, and D can develop in parallel without integration conflicts.
- **Strict Policy (`AGENTS.md` Sec. 2 & 7)**: **No agent may silently fill in robot parameters, frame definitions, tool offsets, safety thresholds, or assignment algorithms here.** Every `[TBD]` entry must be explicitly decided, measured/verified, and approved by the human team members before freezing.

---

## 1. Target Hardware & Simulation Platform

| Parameter | Agreed Value (Human-Approved Only) | Verification Source |
| --- | --- | --- |
| Target Robot Model (`"ur5"` or `"ur5e"`) | `[TBD — Pending Human / TA Confirmation (AMB-06)]` | `[TBD]` |
| Simulation Launch File (`ur5_simulation.launch.py` / `ur5e_simulation.launch.py`) | `[TBD]` | `environment/ENVIRONMENT_STATUS.md` |
| Hardware Launch File (`ur5_interface.launch.py` / `ur5e_interface.launch.py`) | `[TBD]` | Lab procedure |
| MATLAB Robot API Class | `ur5_interface` *(verified class name on disk; confirm usage)* | `VER-008` / `VER-009` |
| Control Algorithm Scope (RR + IK vs. 3rd case) | `[TBD — Pending TA Clarification (AMB-01)]` | `[TBD]` |

---

## 2. Coordinate Frames, Units & Mathematical Conventions

| Convention | Agreed Specification (Human-Approved Only) | Owner(s) |
| --- | --- | --- |
| Linear / Angular Units | `[TBD — e.g., meters (m), radians (rad), seconds (s)]` | All |
| Joint Angle Vector Shape & Ordering | `[TBD — e.g., 6x1 matching ur5_interface.joint_names]` | Member A, B, C |
| Spatial / Base Frame (`base_link` vs. `S`) & Constant $g_{0S}$ | `[TBD — Verify against Keating [1] & Lab 3]` | Member B |
| Flange / Tool Frame (`tool0` vs. `T`) & Constant $g_{6T}$ | `[TBD — Verify against Keating [1] & Lab 3]` | Member B |
| End-Effector Selection (Bare `tool0` vs. Pen Gripper `pen_tip`) | `[TBD — Pending Human / TA Decision (AMB-04)]` | Member A, B |
| Rigid Transform $g_{\text{tool0},\text{pen\_tip}} \in SE(3)$ | `[TBD — Physically Measure in Lab if Pen Gripper Used (Fig. 4a)]` | Member B, A |
| Twist Vector Ordering (`[v; w]` vs. `[w; v]`) | `[TBD — Reconcile Lab 1–2 SKEW6/EXPCF [w; v] vs. Murray-Li-Sastry [v; w]]` | Member B, C |
| Jacobian Frame Convention (Spatial $J_s$ vs. Body $J_b$) | `[TBD]` | Member C |
| Cube & Push Geometry (`(1)`, `(end)`, `(2)`, push distance & direction) | `[TBD — Measure Foam Cube & Whiteboard in Lab (AMB-09)]` | Member A, D |

---

## 3. Cross-Module MATLAB Function Contracts (Unfilled)

*(Define function names, input/output argument types, dimensions, units, and error/status returns here — **no implementation code or algorithm pseudocode**.)*

| Module / File Name | Owner | Inputs (Name, Type, Size, Units, Frame) | Outputs (Name, Type, Size, Units, Frame) | Error / Failure Behavior | Approval Status |
| --- | --- | --- | --- | --- | --- |
| `ur_project.m` (Required entry point, `REQ-SW-01`) | Member A | `[TBD — User mode selection: IK vs. RR]` | `[TBD]` | `[TBD]` | `PENDING` |
| Analytical Forward Kinematics (`[TBD.m]`) | Member B | `[TBD]` | `[TBD]` | `[TBD]` | `PENDING` |
| Inverse Kinematics Wrapper & Best-Solution Selector (`[TBD.m]`) | Member B | `[TBD — Interfaces with instructor urInvKin.m]` | `[TBD]` | `[TBD]` | `PENDING` |
| Tool-Offset Transform Helper (`[TBD.m]`, if pen gripper used) | Member B | `[TBD]` | `[TBD]` | `[TBD]` | `PENDING` |
| Spatial / Body Jacobian (`[TBD.m]`) | Member C | `[TBD]` | `[TBD]` | `[TBD]` | `PENDING` |
| Resolved-Rate Controller (`[TBD.m]`) | Member C | `[TBD]` | `[TBD]` | `[TBD]` | `PENDING` |
| Trajectory / Waypoint Planner (`[TBD.m]`) | Member A | `[TBD]` | `[TBD]` | `[TBD]` | `PENDING` |
| Safety Check Module (`[TBD.m]`) | Member A | `[TBD]` | `[TBD]` | `[TBD]` | `PENDING` |
| Pose Error & Logging Utility (`[TBD.m]`) | Member D | `[TBD — Computes d_SO(3) & d_R3 per REQ-ERR-01]` | `[TBD]` | `[TBD]` | `PENDING` |

---

## 4. Safety Thresholds & Guardrails (`REQ-SAFE-01` — Unfilled)

| Safety Check | Agreed Threshold / Rule (Human-Approved Only) | Verification Method |
| --- | --- | --- |
| Table / Workbench Clearance ($z_{\min}$ in `base_link`) | `[TBD — Physically Measure Workbench Height]` | `[TBD]` |
| Joint Angle Limits ($q_{\min}, q_{\max}$) | `[TBD]` | `[TBD]` |
| Joint Speed Limit (`ur5_interface.speed_limit` = `0.25` observed; confirm project cap) | `[TBD]` | `[TBD]` |
| Singularity Proximity Threshold ($\sigma_{\min}(J)$ / manipulability) | `[TBD]` | `[TBD]` |
| Unsafe Condition Response (Abort / Hold / Return Behavior) | `[TBD]` | `[TBD]` |
| Home Configuration $q_{\text{home}}$ | `[TBD]` | `[TBD]` |

---

## 5. Simulation Error Metrics & Logging Schema (`REQ-ERR-01` — Unfilled)

- **Required Formulas (Verified from `FinalProject_RDKDC_2026F.pdf` Page 6)**:
  - $d_{SO(3)} = \sqrt{\operatorname{tr}\!\left((R - R_d)(R - R_d)^\top\right)}$
  - $d_{\mathbb{R}^3} = \|\mathbf{r} - \mathbf{r}_d\|$
- **Required Poses Logged**: Start location & Target location across all required control modes.
- **Agreed Output File Format under `results/`**: `[TBD — e.g., .mat / .json / .csv schema agreed by Members A & D]`
- **Target Simulation Accuracy Criteria**: `[TBD — Human-Defined Acceptance Targets]`

---

## 6. Human Approval Sign-Off

*This interface agreement is NOT frozen until all four team members review and approve it.*

| Role | Student Name | Status | Approval Date | Notes / Commit Ref |
| --- | --- | --- | --- | --- |
| **Member A (Lead / Integration)** | `[TBD]` | `PENDING` | `[TBD]` | — |
| **Member B (Kinematics & IK)** | `[TBD]` | `PENDING` | `[TBD]` | — |
| **Member C (Diff. Kin. & RR)** | `[TBD]` | `PENDING` | `[TBD]` | — |
| **Member D (Verification & Docs)** | `[TBD]` | `PENDING` | `[TBD]` | — |
