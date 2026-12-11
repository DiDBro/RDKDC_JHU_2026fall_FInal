# Resource Inventory (`TASK-005` — Initial Workspace Assessment)

- **Last Updated**: 2026-12-11 13:42 CST (+0800)
- **Session**: S002
- **Inspection Scope**: Read-only inventory of the currently accessible workspace `/home/ubuntu/DDBRO/RDKDC/Final_project` (and sandbox-visible parent `/home/ubuntu/DDBRO/RDKDC`, which exposed only `Final_project/`).
- **Important Caveat**: **Do not assume that resources marked "Not found in accessible workspace" do not exist elsewhere.** They likely reside in prior lab/homework directories on the student's machine, the JHU lab workstation, a ROS 2 workspace (e.g., `~/ros2_ws`), or Canvas/Gradescope course files outside this sandboxed project root.
- **Integrity Guarantee**: No existing source files were modified, relocated, or duplicated during this inventory.

---

## 1. Inventory by Resource Category

| Category | Currently Present in `/home/ubuntu/DDBRO/RDKDC/Final_project` | Referenced by `FinalProject_RDKDC_2026F.pdf` | Status / Notes |
| --- | --- | --- | --- |
| **Course documentation** | `FinalProject_RDKDC_2026F.pdf` (24,080,197 bytes, 6 pages, Fall 2026 final project handout) | Reference `[1]` Ryan Keating, *UR5 Inverse Kinematics* (2014); Lab 3 handout (for UR5e link dimensions) | Final project PDF present & verified (`VER-004`). Keating [1] and Lab 3 handout not yet in workspace (may exist elsewhere). |
| **Previous laboratory files** | None found in this workspace | Lab 3 (UR5e link dimensions, Page 4); Lab Test Function comparing student FK vs. IK (Page 4); prior lab code required in final zip (Page 6) | **Not present in accessible workspace** — student to locate/confirm paths or authorize copying into workspace. |
| **Previous homework implementations** | None found in this workspace | Prior HW forward kinematics (`S` and `T` frames, Page 4); prior Resolved-Rate Control implementation (Page 1) | **Not present in accessible workspace** — student to locate/confirm paths. |
| **MATLAB functions** | None found in this workspace | Main script to create: `ur_project.m` (Page 5); custom helper `.m` files optional (Page 5) | **Not present in accessible workspace** — student-authored project code not yet created or imported here. |
| **UR5 and UR5e interfaces** | None found in this workspace | `ur_interface` API (`ur.switch_to_pendant_control()`, `ur.switch_to_ros_control()`, `ur.get_current_joints()`, Page 3) | **Not present in accessible workspace** — instructor-provided MATLAB/ROS 2 interface package must be located (`TASK-004` / student confirmation). |
| **Forward kinematics resources** | None found in this workspace (UR5 link dimensions visible in PDF Fig. 5a) | Student FK from HW/labs + Lab 3 UR5e dimensions + Keating [1] D-H parameters (Page 4) | **Not present in accessible workspace** — verify whether student has `ur5FwdKin.m` / `urFwdKin.m` or similar in prior labs. |
| **Inverse kinematics resources** | None found in this workspace | Instructor-provided `urInvKin.m` (also printed as `ur5InvKin.m` on Page 5), taking `(g06, "ur5"|"ur5e")` and returning `6 x 8` solutions (Pages 3–5) | **Not present in accessible workspace** — must obtain/locate instructor-provided file and verify exact filename (`AMB-05`). |
| **Jacobian resources** | None found in this workspace | Spatial/body Jacobian required for Resolved-Rate Control (Page 3) | **Not present in accessible workspace** — likely exists in student's prior lab/HW code. |
| **Resolved-rate control resources** | None found in this workspace | Page 1 notes: *"You have already implemented code to drive the robot to a given position and orientation (pose) in Cartesian space using Resolved Rate Control."* | **Not present in accessible workspace** — likely exists in student's prior lab folder. |
| **ROS 2 configuration files** | None found in this workspace | ROS / ROS 2 environment interfacing with MATLAB `ur_interface` (Pages 3, 5) | **Not present in accessible workspace** — check ROS 2 workspace & installed packages during `TASK-004` (environment inspection). |
| **Simulation resources** | None found in this workspace (sample frames `gst1`, `gst2` documented in PDF Page 4) | RViz simulation environment for UR5 / UR5e (`base_link`, `tool0`, Figs. 5b & 6) | **Not present in accessible workspace** — verify RViz launch setup and UR5(e) description packages during `TASK-004`. |

---

## 2. Project-Management Infrastructure Present in Workspace

The following non-assignment infrastructure files are present and verified in `/home/ubuntu/DDBRO/RDKDC/Final_project`:

- Protocol & agent entry points: `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`
- Version control config: `.git/` (local only, no remote), `.gitignore`
- Persistent project memory: `project_memory/` (`STATE.md`, `TASKS.md`, `HANDOFF.md`, `WORKLOG.md`, `DECISIONS.md`, `ISSUES.md`, `VERIFICATION.md`, `REQUIREMENTS.md`, `RESOURCE_INVENTORY.md`)
- AI archival: `ai_records/SESSION_INDEX.md`, `ai_records/S001_2026-12-11.md` (ignored by Git), `ai_records/S002_2026-12-11.md` (ignored by Git)
- Archived handoffs: `archive/HANDOFF_2026-12-11_1332_CST.md` (plus Phase 1 handoff snapshot)
- Empty staging directories awaiting future phases: `environment/`, `references/`, `results/`, `report/`

---

## 3. Next Steps to Complete `TASK-005`

1. **Student input needed**: Provide paths to (or confirm whether to bring into the workspace) your previous labs (especially Lab 3 & the Resolved-Rate Control lab), previous homework MATLAB utilities, `ur_interface`, `urInvKin.m`, the FK/IK Test Function, and Ryan Keating's 2014 UR5 IK reference PDF `[1]`.
2. **Environment inspection (`TASK-004`)**: Run read-only checks to identify local MATLAB installation/toolboxes, ROS 2 distribution, sourced workspaces, and RViz / UR5(e) simulator packages, documenting findings in `environment/`.
3. **Never relocate or duplicate student/lab files without explicit authorization** (`AGENTS.md` Section 10).
