# Project State

- **Last Updated**: 2026-12-11 14:27 CST (+0800)
- **Last Session**: S007
- **Course**: EN.530.646 Robot Devices, Kinematics, Dynamic and Control (JHU, Fall 2026)
- **Project**: UR5(e) Push-and-Place
- **Deadline**: Wednesday, December 16, 2026, midnight Eastern Time (live demo presumably Dec. 16, 2026 — must show final outcome)
- **Current Phase**: **Phase 1 Fully Complete** (Git/GitHub Synced, Specification Parsed, Environment Verified, Course Resource Inventory, Gap Analysis & Project Plan Created) — Ready for **Phase 2 (`TASK-007` & `TASK-008`)**

---

## 1. Verified Facts (Observed Directly)

- **Workspace & GitHub Sync (`VER-007`, `VER-008`)**:
  - Writable workspace: `/home/ubuntu/DDBRO/RDKDC/Final_project`.
  - Approved **Private** remote: `https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git` (`origin/main`), verified synced at `d7e69e7` prior to S006 checkpoint.
  - Restricted PDF (`FinalProject_RDKDC_2026F.pdf`) and all private transcripts (`ai_records/S001–S006`) remain Git-ignored.
- **Development Environment (`VER-008`, `environment/ENVIRONMENT_STATUS.md`)**:
  - **Ubuntu 24.04.5 LTS**, **MATLAB R2025b Update 6** (`/home/ubuntu/DDBRO/RDKDC/MAT/bin/matlab`) with `toolbox/ros` and `toolbox/robotics` on disk, **ROS 2 Jazzy** (`/opt/ros/jazzy`), **`rviz2`**, **`colcon`**, UR ROS 2 driver/description packages, and built **`/home/ubuntu/rdkdc_ws`** (`rdkdc` package with both `ur5` and `ur5e` sim & hardware launch files).
  - **Caveat**: Default `python3` in `PATH` is Conda Python `3.13.11`, while ROS 2 Jazzy uses system `/usr/bin/python3` (`3.12.3`) (`ISS-009`).
- **Course Resource Inventory (`VER-009`, `project_memory/RESOURCE_INVENTORY.md`)**:
  - **Available under `/home/ubuntu/DDBRO/RDKDC/` & `/home/ubuntu/rdkdc_ws/`**: `ur5_interface.m` (byte-identical across `rdkdc_ws`, `Lab1_Code`, `Lab2_Code`), `tf_frame.m` (course + Lab 2 direct-TF variant), 10 verified Lab 1–2 $SE(3)$/$SO(3)$ utilities (`ROTX/Y/Z`, `SKEW3/6`, `EXPCR`, `EXPCF`, `FINV`, `EULERXYZ/INV` — note `SKEW6`/`EXPCF` use `xi = [omega; v]`), MATLAB plotting helpers, `lab2_robot_poses.m` (URDF-based), RViz configs, Lab 2 mock-UR5e verification evidence, plus newly added `Final_project/Lab1/` (`VER-010`, clean Lab 1 $SO(3)$/$SE(3)$ helpers + `lab1_1.m` UR5e demo; kept unstaged pending student Git-tracking decision).
  - **Still Missing (`ISS-004`, not assumed nonexistent elsewhere)**: `Lab3_Work`, `urInvKin.m` / `ur5InvKin.m`, analytical FK, Spatial/Body Jacobians, Resolved-Rate Control code, FK-vs-IK Test Function, and Keating `[1]` PDF.
- **Gap Analysis & Project Plan**: Documented in `project_memory/GAP_ANALYSIS.md` and `project_memory/PROJECT_PLAN.md` (mandatory tasks prioritized strictly ahead of extra credit).

---

## 2. Provenance Breakdown

| Category | Current Artifacts |
| --- | --- |
| **Instructor-provided resources** | `FinalProject_RDKDC_2026F.pdf` (Git-ignored); `/home/ubuntu/rdkdc_ws/src/rdkdc/` (`ur5_interface.m`, `tf_frame.m`, launch/config/RViz/C++ bridge); Lab 1–2 plotting helpers (`plotf.m`, etc.) |
| **Student-authored work** | Operating protocol (`AGENTS.md`), authorizations (`DEC-001`–`DEC-004`), `README.md` (`e2d6ca5`), Lab 1–2 MATLAB utilities & reports (read-only outside `Final_project/`); no `ur_project.m` yet |
| **Agent-generated infrastructure / analysis** | `CLAUDE.md`, `GEMINI.md`, `.gitignore`, `environment/ENVIRONMENT_STATUS.md`, `project_memory/*.md`, `ai_records/*`, `archive/HANDOFF_*.md` |
| **Observed experimental results** | Prior Lab 2 mock-UR5e RViz results (`Lab2_Written/RESULTS_SUMMARY.json`); none for Final Project yet |
| **Unverified / pending items** | Locations of Lab 3 / `urInvKin.m` / FK / Jacobian / RR code (`ISS-004`), 10 PDF ambiguities (`ISS-006`), physical UR5 vs. UR5e & workbench measurements, live hardware network/pendant switching, demo slot & team number (`AMB-08`), S001–S006 PDF transcript exports (`ISS-005`) |

---

## 3. Completed Tasks & Immediate Next Step

- **Verified Complete (Phase 0 + Phase 1)**: `TASK-001`, `TASK-002`, `TASK-003`, `TASK-004`, `TASK-005`.
- **In Progress**: `TASK-006` (AI interaction archival ongoing; PDF export + Turn 4 redaction required for submission).
- **Blocked / Next Up (Phase 2)**:
  1. Clear **`ISS-004`** (student retrieves/locates Lab 3, `urInvKin.m`, analytical FK, Jacobian, RR code, Keating `[1]`).
  2. Clear **`TASK-007` / `ISS-006`** (confirm `AMB-01` 2 vs. 3 algorithms, `AMB-04` bare `tool0` vs. pen gripper, `AMB-06` UR5 vs. UR5e, `AMB-08` team/demo slot, `AMB-10` AI PDF bundling).
  3. Proceed to **`TASK-008`** (coordinate-frame alignment & FK-vs-IK consistency verification).
