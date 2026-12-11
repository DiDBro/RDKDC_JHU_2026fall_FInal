# Requirement Coverage and Gap Analysis

- **Last Updated**: 2026-12-11 14:18 CST (+0800)
- **Session**: S006
- **Inputs**: `project_memory/REQUIREMENTS.md` (`VER-004`), `project_memory/RESOURCE_INVENTORY.md` (`VER-009`), `environment/ENVIRONMENT_STATUS.md` (`VER-008`).
- **Academic Integrity Notice**: This analysis identifies coverage gaps and conceptual study/implementation topics only; it does **not** supply assignment-specific solution algorithms, pseudocode, or code (`AGENTS.md` Section 2).

---

## Classification Key

- **`AVAILABLE`**: Supporting tools/resources exist and are verified ready for use.
- **`AVAILABLE_BUT_UNVERIFIED`**: Supporting resources exist on disk, but have not yet been verified for this project's target configuration/hardware.
- **`PARTIALLY_AVAILABLE`**: Some building blocks exist (e.g., SE(3) helpers, `ur5_interface.m`, RViz sim), while key assignment components remain absent or unimplemented.
- **`MISSING`**: Required instructor-provided files or prior-lab/student implementations are not present in `/home/ubuntu/DDBRO/RDKDC/` or `/home/ubuntu/rdkdc_ws/` (may exist elsewhere).
- **`BLOCKED`**: Cannot be finalized until an external ambiguity, TA/instructor decision, or missing resource is resolved.

---

## 1. Requirement-by-Requirement Coverage Matrix

| Req ID | Requirement Summary | Status | Supporting Resources Present | Gap / Blocker |
| --- | --- | --- | --- | --- |
| `REQ-DL-01`–`03` | Deadlines (due Wed 12/16/2026 midnight ET; live demo presumably 12/16/2026) | **`BLOCKED`** | Official dates recorded in `REQUIREMENTS.md` | Exact team demo time slot and team number not yet confirmed (`AMB-08`) |
| `REQ-AI-01`–`02` | Copyright protection & submit all AI prompts/answers as PDF | **`PARTIALLY_AVAILABLE`** | `.gitignore` blocks PDF & transcripts; `ai_records/S001–S006` logged locally | Need full client-UI transcript export/verification, Turn 4 token redaction, final PDF assembly, and TA confirmation on bundling (`AMB-10`, `ISS-005`) |
| `REQ-OBJ-01`–`05` | Push-and-place task: teach `(1)`, push cube ~3 cm to `(end)`, compute `(2)` from `(end)`, return push, start/end at `"home"` in $SE(3)$ | **`PARTIALLY_AVAILABLE`** | `ur5_interface.m` (with `home` & freedrive/ROS methods), Lab 1–2 $SE(3)$ math helpers (`EXPCF`, `EXPCR`, `FINV`, `ROTX/Y/Z`, `SKEW3/6`) | Student must independently design and implement trajectory generation, teaching flow, `(end)→(2)` computation, and cube/board geometry (`AMB-02`, `AMB-03`, `AMB-09`) |
| `REQ-OBJ-06` & `REQ-FRM-04` | End-effector choice & `tool0` ↔ `pen_tip` rigid-body transform | **`BLOCKED`** | Fig. 4a nominal dimensions (`[49]`, `[46]`, `[122.28] mm SHOULD MEASURE`); Lab 1–2 $SE(3)$ utilities (`FINV`, `ROTX/Y/Z`) | Must confirm bare `tool0` vs. pen gripper (`AMB-04`); if using pen gripper, physically measure exact tip offset in lab and implement transform compounding |
| `REQ-CTL-01` | Support both RR and IK control modes selectable in `ur_project.m` | **`MISSING`** | `ur5_interface.m` supports both `move_joints` and `move_joints_vel` + `activate_pos_control` / `activate_vel_control` | `ur_project.m` does not exist yet; must also clarify `AMB-01` ("two" vs. Page 6's "all three algorithm cases") |
| `REQ-CTL-02` | Resolved-Rate (RR) control using differential kinematics & Jacobian inverse | **`MISSING`** | `ur5_interface.m` (`move_joints`, `move_joints_vel`, `get_current_joints`), Lab 1–2 $SE(3)$ primitives | Prior Lab 3 / HW analytical FK, Spatial/Body Jacobian, and Resolved-Rate Control MATLAB code are **not present** under `/home/ubuntu/DDBRO/RDKDC/` (`ISS-004`) |
| `REQ-CTL-03` & `REQ-SW-04` | Inverse Kinematics (IK) control via `urInvKin.m` (`6 x 8` output) + "best" solution selection | **`MISSING`** | `ur5_interface.m` (`move_joints`, `get_current_joints`) | Instructor-provided `urInvKin.m` (or `ur5InvKin.m`, `AMB-05`) is **not present** under `/home/ubuntu/DDBRO/RDKDC/` (`ISS-004`); student must also design & justify the best-solution selection criterion |
| `REQ-SW-01` | Main script `ur_project.m` for ROS 2 environment | **`MISSING`** | MATLAB R2025b + ROS Toolbox + `rdkdc_ws` | Student must independently implement `ur_project.m` |
| `REQ-SW-02`–`03` | Use `ur_interface` API & pendant ↔ ROS freedrive teaching workflow | **`AVAILABLE_BUT_UNVERIFIED`** | `/home/ubuntu/rdkdc_ws/src/rdkdc/ur5e_interface/ur5_interface.m` implements `switch_to_pendant_control()`, `get_current_joints()`, `switch_to_ros_control()`, `enable_freedrive()` | Actual class name is `ur5_interface` (not `ur_interface`); pendant/freedrive services are unverified on physical hardware |
| `REQ-SW-06` & `REQ-FRM-01`–`03` | `base_link`→`tool0` frame alignment (Keating `[1]` D-H convention), UR5 vs. UR5e dimensions (Lab 3), FK-vs-IK Test Function | **`MISSING`** | Fig. 5a UR5 nominal dimensions in PDF; `lab2_robot_poses.m` (URDF-based only, not analytical PoE/DH) | Missing Lab 3 UR5e link dimensions, analytical FK, Keating `[1]` PDF, and instructor FK-vs-IK Test Function (`ISS-004`); also must resolve `ur5` vs. `ur5e` hardware (`AMB-06`) |
| `REQ-SIM-01`–`02` | Mandatory RViz simulation testing prior to real robot (sample frames `gst1`, `gst2`) | **`AVAILABLE_BUT_UNVERIFIED`** | ROS 2 Jazzy, `rviz2`, `ur5_simulation.launch.py`, `ur5e_simulation.launch.py`, `view_robot.rviz`, `lab2_preview.rviz`, MATLAB R2025b + ROS Toolbox | `ur5e_simulation` verified in Lab 2; `ur5_simulation` not yet verified; final project push-and-place simulation not yet built or tested |
| `REQ-SAFE-01`–`03` | Safety checks (table surface, joint limits, singularities, etc.), pendant switching, TA approval for 3rd-party libs | **`PARTIALLY_AVAILABLE`** | `ur5_interface.m` enforces `speed_limit = 0.25`; hardware launch files exist | No student safety-check module implemented yet; exact table height $z_{\min}$, joint limits, and singularity/workspace thresholds are unspecified (`AMB-07`) and must be measured/defined by the student |
| `REQ-ERR-01` | Report simulation pose errors $d_{SO(3)}$ and $d_{\mathbb{R}^3}$ for start & target locations | **`PARTIALLY_AVAILABLE`** | Exact formulas recorded in `REQUIREMENTS.md`; Lab 2 `RESULTS_SUMMARY.json` shows prior logging pattern | Student must implement error evaluation & logging for both RR and IK (and clarify `AMB-01` regarding "three algorithm cases") |
| `REQ-DEMO-01` | Supervised live physical UR5(e) demonstration showing final outcome | **`BLOCKED`** | Hardware launch files (`ur5_interface.launch.py`, `ur5e_interface.launch.py`) exist on disk | Blocked on completing RViz simulation (`REQ-SIM-01`), hardware variant confirmation (`AMB-06`), lab access/demo slot (`AMB-08`), and student-operated hardware testing |
| `REQ-SUB-01`–`04` | Gradescope ZIP (`FinalProject_TEAM#_MemberInitials`) + PDF Report (`FinalProjectReport_TEAM#_MemberInitials`), single team submitter | **`BLOCKED`** | `report/` and `results/` staging folders ready; team names observed in remote `README.md` | Missing `TEAM#`, confirmed member initials & workload split (`AMB-08`), completed code/results, and final AI transcript PDF (`AMB-10`) |
| `REQ-EC-01` | Optional extra credit after main task (with TA/instructor safety approval) | **`BLOCKED`** | Not applicable yet | Strictly deferred until all mandatory tasks are complete and verified |

---

## 2. Key Technical Topics for Independent Student Study & Implementation

*(Conceptual areas aligned with Murray, Li, and Sastry — no assignment solutions or code provided.)*

1. **Twist Ordering & Convention Reconciliation**:
   - Lab 1–2 `SKEW6.m` and `EXPCF.m` pack twists as $\xi = [\omega; v]$, whereas Murray, Li, and Sastry typically write $\xi = [v; \omega]$. The student must ensure strict consistency across any reused `SKEW6`/`EXPCF`, forward kinematics, adjoint maps $\operatorname{Ad}_g$, and spatial/body Jacobians.
2. **Coordinate-Frame Alignment (`base_link`, `tool0`, `S`, `T`, and `pen_tip`)**:
   - Reconciling Product-of-Exponentials (`S` → `T`) vs. Keating `[1]` Denavit–Hartenberg (`base_link` → `tool0`) via constant end-frame transforms $g_{0S}$ and $g_{6T}$, and compounding/inverting the rigid-body transform $g_{\text{tool0},\text{pen\_tip}} \in SE(3)$ when interfacing with `urInvKin.m`.
3. **Differential Kinematics & Resolved-Rate Control**:
   - Relating spatial vs. body velocity twists to joint velocities via the spatial Jacobian $J_s(\theta)$ or body Jacobian $J_b(\theta)$, computing $SE(3)$ pose errors (position and $SO(3)$ orientation), handling near-singular configurations (e.g., manipulability / singular value monitoring and damping/stopping checks), and matching velocity vs. incremental-position interface modes (`activate_pos_control` vs. `activate_vel_control` in `ur5_interface.m`).
4. **Inverse Kinematics Solution Selection (6×8 Output)**:
   - Evaluating all 8 analytic branches from `urInvKin.m` for feasibility (finite/real solutions, joint limits, table/self-collision clearance, configuration continuity / minimal joint displacement from current pose) and documenting the selection rationale in the report.
5. **Cartesian Trajectory Planning in $SE(3)$ & Safety Envelopes**:
   - Planning smooth approach, contact/push (`(1)` → `(end)`), retract/reposition (`(end)` → `(2)`), return push, and return-to-home motions in $SE(3)$, enforcing table-height ($z_{\min}$), joint-angle, joint-velocity (`speed_limit`), and singularity safety checks at every waypoint/step before sending commands.
6. **Simulation Verification & Error Metrics**:
   - Evaluating $d_{SO(3)} = \sqrt{\operatorname{tr}((R - R_d)(R - R_d)^\top)}$ and $d_{\mathbb{R}^3} = \|\mathbf{r} - \mathbf{r}_d\|$ cleanly in consistent SI units (meters and radians) across multiple start/target poses in RViz before any physical hardware test.
