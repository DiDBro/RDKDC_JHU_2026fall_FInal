# Project Plan — UR5(e) Push-and-Place

- **Last Updated**: 2026-12-11 14:18 CST (+0800)
- **Session**: S006
- **Deadline**: **Wednesday, December 16, 2026, midnight Eastern Time** (~5 days remaining)
- **Live Demo**: Presumably **Wednesday, December 16, 2026** (must demonstrate complete final outcome; failure = incomplete, `REQ-DL-03`)
- **Priority Rule**: **Complete, test, and verify ALL mandatory requirements (`TASK-004`–`TASK-015`) before considering any optional extra-credit work (`TASK-016`).**

---

## 1. Current Project Status

| Phase | Tasks | Status |
| --- | --- | --- |
| **Phase 0** — Multi-Agent Infrastructure | `TASK-001` | `VERIFIED` |
| **Phase 1** — Git/GitHub Integration, Specification, Environment & Resource Analysis | `TASK-002`, `TASK-003`, `TASK-004`, `TASK-005` | `VERIFIED` (`TASK-005` verified for local `/home/ubuntu/DDBRO/RDKDC/` & `/home/ubuntu/rdkdc_ws/`; missing Lab 3/IK/RR files tracked in `ISS-004`) |
| **Phase 2** — Resource Acquisition, Ambiguity Resolution & Frame/Kinematics Alignment | `TASK-007`, `TASK-008` | **NEXT (Blocked on `ISS-004`, `ISS-006`)** |
| **Phase 3** — Student Design & Implementation (Trajectory, Safety, RR, IK, `ur_project.m`) | `TASK-009`, `TASK-010`, `TASK-011`, `TASK-012` | `TODO` |
| **Phase 4** — RViz Simulation Verification & Error Logging | `TASK-013` | `TODO` |
| **Phase 5** — Student-Supervised Physical UR5(e) Testing & Live Demo | `TASK-014` | `TODO` |
| **Phase 6** — Report, AI Transcript PDF & Standalone ZIP Packaging | `TASK-006`, `TASK-015` | `IN_PROGRESS` (`TASK-006`) / `TODO` (`TASK-015`) |
| **Optional** — Extra Credit (Strictly Post-Mandatory + TA Approval) | `TASK-016` | `TODO` (Deferred) |

---

## 2. Remaining Tasks & Dependency Chain

```text
[ISS-004: Locate Lab 3 / urInvKin.m / FK / Jacobian / RR code]  +  [TASK-007: Resolve AMB-01..10 & Team Info]
                                          │
                                          ▼
         TASK-008: Verify Coordinate Frames (base_link, tool0, S, T, pen_tip) & FK-vs-IK Test
                                          │
                                          ▼
         TASK-009: Design SE(3) Push-and-Place Workflow & Teach-(1) / Compute-(2) Pipeline
                                          │
                                          ▼
         TASK-010: Implement Safety Checks (Table z_min, Joint Limits, Singularities, Speed)
                              ┌───────────┴───────────┐
                              ▼                       ▼
         TASK-011: RR Control Mode (ur_project.m)   TASK-012: IK Control Mode & Selector (ur_project.m)
                              └───────────┬───────────┘
                                          ▼
         TASK-013: RViz Simulation Verification (gst1/gst2 + multi-pose) & Log d_SO(3), d_R3
                                          │
                           ═══════ HARDWARE SAFETY GATE ═══════
                                          │
                                          ▼
         TASK-014: Student-Operated Physical UR5(e) Testing & Live Demo (Dec 16, 2026)
                                          │
                                          ▼
         TASK-015 + TASK-006: Final PDF Report (with redacted AI Transcript PDF) & Verified Standalone ZIP
```

---

## 3. Immediate Required Student Actions

1. **Locate Missing Lab 3 & Kinematics Resources (`ISS-004`)**:
   - Retrieve from Canvas/Gradescope, teammates (Chuhan Zhang, Zixuan Chen, Ruihan Zhang), or lab workstation:
     - `urInvKin.m` (or `ur5InvKin.m`) and FK-vs-IK Test Function
     - Lab 3 handout / exact UR5e link dimensions
     - Student's prior analytical Forward Kinematics, Spatial/Body Jacobian, and Resolved-Rate Control MATLAB files
     - Ryan Keating (2014) UR5 Inverse Kinematics PDF `[1]`
   - Remember: keep unauthorized instructor-provided PDFs/source files Git-ignored per `.gitignore` and `AGENTS.md` Section 10.
2. **Ask Outstanding Instructor / TA Questions (`TASK-007` / `ISS-006`)**:
   - **`AMB-01` (Urgent)**: Pages 1, 3, 5 specify **two** control algorithms (RR and IK), whereas Page 6 states simulation errors apply to *"all **three** algorithm cases."* Are only RR and IK required, or is a third algorithm expected?
   - **`AMB-04` (Urgent)**: Is bare `tool0` permitted for push-and-place, or is the pen gripper (`pen_tip`) required?
   - **`AMB-06`**: Which physical robot will our team use for the demo (**UR5** or **UR5e**)?
   - **`AMB-03` & `AMB-02`**: Confirm that only `(1)` is taught via freedrive and `(2)` is computed from `(end)` (and ignore Page 1's legacy *"pick-and-draw"* / *"second line"* phrasing).
   - **`AMB-08`**: Confirm exact demo time slot on/before Dec. 16, 2026 and record official `TEAM#`, member initials, and workload distribution.
   - **`AMB-10`**: Confirm whether the mandatory AI prompts/answers PDF (`REQ-AI-02`) should be appended into `FinalProjectReport_TEAM#_MemberInitials.pdf` as an appendix.
3. **Lab Physical Measurements (Once Hardware Confirmed)**:
   - Measure actual foam cube dimensions (`~13 cm` nominal in Fig. 1), whiteboard thickness/height in `base_link`, and (if using pen gripper) actual flange-to-tip distance (`122.28 mm` explicitly marked **`SHOULD MEASURE`** in Fig. 4a).

---

## 4. Verification Milestones

| Milestone | Verification Evidence Required (`project_memory/VERIFICATION.md`) |
| --- | --- |
| **M1 — Kinematics & Frame Verification (`TASK-008`)** | Instructor FK-vs-IK Test Function run by student showing small consistent error between student analytical FK and `urInvKin.m` for target robot (`"ur5"` or `"ur5e"`); twist ordering (`[omega; v]` vs. `[v; omega]`) verified across FK/Jacobian; `tool0`↔`pen_tip` compounding verified if used. |
| **M2 — Safety Check Unit Tests (`TASK-010`)** | Offline MATLAB test cases confirming table-collision ($z < z_{\min}$), out-of-range joint angles, excessive joint speed (`> speed_limit`), and near-singular configurations are cleanly detected and rejected without issuing motion commands. |
| **M3 — RViz Simulation Verification (`TASK-013`)** | Both **RR** and **IK** modes executed cleanly in `ur5_simulation.launch.py` / `ur5e_simulation.launch.py` on sample poses (`gst1`, `gst2`) and multiple workbench poses; actual observed $d_{SO(3)}$ and $d_{\mathbb{R}^3}$ errors logged in `results/` for both start and target locations. |
| **M4 — Physical Hardware Verification & Live Demo (`TASK-014`)** | Student-operated dry-run (elevated safe $z$ offset first, E-stop ready) followed by live foam-cube push-and-place demo under TA/instructor supervision; observed demo outcome logged. |
| **M5 — Submission Packaging Verification (`TASK-015`)** | Standalone test of unzipped `FinalProject_TEAM#_MemberInitials.zip` in a clean MATLAB path confirming `ur_project.m` runs with zero missing dependencies; PDF report verified complete with redacted AI transcript appendix. |

---

## 5. Simulation & Hardware Safety Gates (`AGENTS.md` Section 8)

- **Gate S1 (Pre-Simulation)**: Verify Conda is deactivated or system Python 3.12 is used when launching ROS 2 Jazzy (`ur5_simulation.launch.py` or `ur5e_simulation.launch.py`, `use_fake_hardware: True`). Confirm `ur5_interface` connects and reads `/joint_states` before sending any simulated commands.
- **Gate H1 (Simulation → Hardware Transition)**:
  - **RViz visualization alone is NEVER proof of physical collision safety.**
  - Do **not** proceed to real hardware until **M1, M2, and M3** pass cleanly, physical table height & tool length are measured on the real workbench, `ur5_interface` speed limits and joint limits are verified, and a TA/instructor approves lab operation.
  - All physical robot runs (`ur5_interface.launch.py` / `ur5e_interface.launch.py`) must be launched and supervised solely by the student with E-stop in hand; test freedrive switching (`switch_to_pendant_control()` ↔ `switch_to_ros_control()`) and air-test trajectories above the table before touching the cube/whiteboard.

---

## 6. Report Preparation Milestones (`TASK-006`, `TASK-015`)

1. **Draft Early (During Phase 3–4)**: Outline `FinalProjectReport_TEAM#_MemberInitials` sections under `report/` — (a) Algorithm/Workflow, (b) Coordinate Frames & Tool Transform, (c) IK "Best" Solution Selection Rationale (`REQ-CTL-03`), (d) Safety Checks, (e) Simulation Results ($d_{SO(3)}$, $d_{\mathbb{R}^3}$ tables/plots for start & target poses), (f) Physical Hardware Considerations, (g) Team Members & Workload Distribution.
2. **Continuous AI Transcript Hygiene (`REQ-AI-02`)**: Keep `ai_records/SESSION_INDEX.md` current; export complete client-UI chat transcripts for all sessions (`S001`+), **redact the revoked token from Turn 4 (`S004`)**, and compile into PDF ready for attachment/bundling.
3. **Final Pre-Deadline Freeze (Target: Afternoon of Dec. 16, 2026 before Demo & Midnight ET Cutoff)**: Finalize ZIP (`FinalProject_TEAM#_MemberInitials`) and PDF report (`FinalProjectReport_TEAM#_MemberInitials`); verify only **one** team member submits to Gradescope `"Final Project"` and `"Final Project: Report"`.
