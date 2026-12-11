# Project Requirements Specification

- **Source Document**: `FinalProject_RDKDC_2026F.pdf` — *EN.530.646 Robot Devices, Kinematics, Dynamic and Control: Final Project*, Jin Seob Kim, Ph.D. (Associate Teaching Professor, LCSR, ME dept., JHU), Fall 2026, 6 pages.
- **Provenance**: Instructor-provided specification (extracted locally via `pdftotext` and visual page rendering on 2026-12-11, Session `S002`; never uploaded to external third-party services).
- **Important Notice**: Grading point breakdowns and pass/fail numeric thresholds are **not** explicitly stated in the PDF and are therefore **not invented** here.

---

## Classification Legend

Every entry below is tagged by provenance / obligation level:
- **[MANDATORY]**: Explicitly required by the instructor in `FinalProject_RDKDC_2026F.pdf`.
- **[INSTRUCTOR RECOMMENDATION / HINT]**: Explicitly offered by the instructor as guidance, optional pattern, or hint.
- **[OPTIONAL / EXTRA CREDIT]**: Explicitly marked as optional / extra credit after main task completion.
- **[AGENT RECOMMENDATION]**: Organizational or engineering-hygiene suggestion added by the agent (never an instructor mandate).

---

## 1. Explicit Deadlines & Course Logistics

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-DL-01` | **[MANDATORY]** | Project handout release date: **Monday, 12/07/2026**. | Page 1 (Header) |
| `REQ-DL-02` | **[MANDATORY]** | Submission due date: **Wednesday, 12/16/2026 by midnight Eastern Time (ET)**. | Page 1 (Header) |
| `REQ-DL-03` | **[MANDATORY]** | Live physical demonstration will be scheduled (presumably **Wednesday, Dec. 16, 2026**) to show the *final outcome* to the instructor and TAs. Even if a team's demo slot occurs before the midnight ET submission deadline, the demo must show the final outcome; failure to succeed in the demo means the final outcome is not considered complete. | Page 6 (Deliverables, Item 4) |

---

## 2. Academic Integrity & Copyright Requirements

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-AI-01` | **[MANDATORY]** | Exclusively for Fall 2026 EN.530.646 RDKDC students; the specification document may not be scanned, photographed, transcribed, copied, distributed, or transmitted in any form without written permission from the author (copyright Johns Hopkins University). | Page 1 (Notice, Bullet 1) |
| `REQ-AI-02` | **[MANDATORY]** | Use of LLM or other GenAI tools is allowed strictly under three rules: (1) do not ask for direct answers to any question, in whole or in part; (2) do not ask to write a whole or parts of the code; (3) **include all prompts and AI answers as a PDF in the project report submission**. | Page 1 (Notice, Bullet 2) |

---

## 3. Official Project Objectives & Mandatory Push-and-Place Task

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-OBJ-01` | **[MANDATORY]** | Use the UR5(e) robot to perform an automated **"push-and-place"** task on a provided foam cube (`~13 cm` side labeled in Fig. 1) resting on a provided white board on the lab workbench inside the UR5(e) workspace. | Page 1 (Introduction); Page 2 (Figs. 1–2); Page 3 (Main Task) |
| `REQ-OBJ-02` | **[MANDATORY]** | **Teach start location `(1)`**: At program startup, allow the user to manually teach the start location `(1)` (cannot be hard-coded; determined by the team within workbench/workspace). | Page 1 (Introduction); Page 3 (Main Task) |
| `REQ-OBJ-03` | **[MANDATORY]** | **Push motion `(1)` → `(end)`**: Move the robot from start position `(1)` to gently push the foam cube by about `3 cm` to the right, ending at `(end)`. | Page 1 (Introduction); Page 2 (Fig. 1) |
| `REQ-OBJ-04` | **[MANDATORY]** | **Compute target location `(2)` & return push**: Compute target position `(2)` programmatically from the end location `(end)` of the first push trajectory, then move the robot to `(2)` to push the foam cube back near its original location. | Page 1 (Introduction); Page 2 (Fig. 1) |
| `REQ-OBJ-05` | **[MANDATORY]** | **Home configuration**: Plan trajectories in Cartesian space, i.e., in $SE(3)$, beginning and ending with the robot in a team-chosen `"home"` configuration. | Page 3 (Main Task) |
| `REQ-OBJ-06` | **[MANDATORY]** | **End-effector flexibility / tool offset**: Operation may be done either without using any end-effector, or by using an end-effector such as a pen gripper (Figs. 3–4). If a pen gripper is used, the rigid-body transformation between `tool0` and `pen_tip` must be determined and accounted for (see also `AMB-04`). | Page 1 (Introduction); Page 2 (Figs. 3–4); Pages 4–5 (Start and Target Locations) |
| `REQ-OBJ-07` | **[INSTRUCTOR RECOMMENDATION / HINT]** | Test the program on several different start/target configurations to ensure robustness (white board/cube can be placed anywhere reasonable on the workbench within the workspace). | Page 3 (Main Task); Page 4 (Start and Target Locations) |
| `REQ-OBJ-08` | **[INSTRUCTOR RECOMMENDATION / HINT]** | Use `pause` or `waitforbuttonpress` to pause while manually moving the robot in freedrive, then record the current frame on a button press; modularize code; enable debugging output or a keypress status callback; follow a controlled procedure for push-and-place performance. | Page 3 (Main Task); Page 5 (Other Hints, Items 1, 2, 4) |

---

## 4. Required Control Methods

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-CTL-01` | **[MANDATORY]** | Implement **both** control methods for the push-and-place task and allow the user to select between them in `ur_project.m` (IK-based or RR-based). | Page 1 (Introduction); Page 3 (Main Task); Page 5 (Deliverables, Item 1) |
| `REQ-CTL-02` | **[MANDATORY]** | **Resolved-Rate Control (RR)** using differential kinematics: compute desired Cartesian velocity (or small differential Cartesian offset) and map it back through the inverse of the Jacobian to obtain joint-space velocity (or increment). | Page 3 (Main Task, Item 1) |
| `REQ-CTL-03` | **[MANDATORY]** | **Inverse Kinematics Control (IK)**: compute joint-space path corresponding to the desired Cartesian path using inverse kinematics (`urInvKin.m`, which returns all 8 solutions as a `6 x 8` matrix) and select the **"best"** practical solution during IK control; **explain the selection criterion in the report**. | Page 3 (Main Task, Item 2; Inverse Kinematics); Page 4 (Inverse Kinematics) |

*(Note: See `AMB-01` regarding Page 6's mention of "all three algorithm cases".)*

---

## 5. Required Software & Robot Interfaces

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-SW-01` | **[MANDATORY]** | Main entry-point MATLAB script named **`ur_project.m`** for the ROS environment, allowing selection of control method (IK-based or RR-based). | Page 5 (Deliverables, Item 1) |
| `REQ-SW-02` | **[MANDATORY]** | Use the provided **`ur_interface`** API. | Page 3 (Main Task) |
| `REQ-SW-03` | **[MANDATORY]** | Teaching/freedrive API sequence required for hardware: call `ur.switch_to_pendant_control()`, pause MATLAB script while moving robot manually in freedrive, resume MATLAB, read joint angles via `theta = ur.get_current_joints()`, and switch back to ROS control via `ur.switch_to_ros_control()`. | Page 3 (Main Task) |
| `REQ-SW-04` | **[MANDATORY]** | Provided IK function **`urInvKin.m`** (note Page 5 also prints `ur5InvKin.m` — see `AMB-05`): Input 1 is $g_{06}$ (or $T_0^6$ as defined in [1], 4×4 homogeneous transform from `base_link` to `tool0`); Input 2 is `"ur5"` or `"ur5e"`; Output is a `6 x 8` matrix where each column is one joint-angle solution. | Pages 3–4 (Inverse Kinematics); Page 5 (Hint) |
| `REQ-SW-05` | **[INSTRUCTOR RECOMMENDATION / HINT]** | Optional custom MATLAB helper files may be created, provided they are well documented and included in the zip submission. | Pages 5–6 (Deliverables, Item 1) |
| `REQ-SW-06` | **[INSTRUCTOR RECOMMENDATION / HINT]** | Reference the instructor-provided **Test Function** from lab files to compare errors between student forward kinematics and the provided IK implementation. | Page 4 (Inverse Kinematics) |

---

## 6. Mathematical Topics, Notation & Coordinate-Frame Conventions

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-MATH-01` | **[MANDATORY]** | Rigid-body poses and trajectories planned in Cartesian space $SE(3)$, with orientation in $SO(3)$ and position in $\mathbb{R}^3$. | Page 3 (Main Task); Page 6 (Deliverables, Item 2) |
| `REQ-MATH-02` | **[MANDATORY]** | Forward kinematics, differential kinematics / Jacobian inverse (for RR), and inverse kinematics (`urInvKin.m` following Denavit–Hartenberg convention of Ryan Keating [1], 2014). | Pages 3–4 (Main Task; Inverse Kinematics); Page 6 (References [1]) |
| `REQ-FRM-01` | **[MANDATORY]** | `urInvKin.m` operates strictly on the transform $g_{06}$ ($T_0^6$) from **`base_link`** to **`tool0`** following the D-H convention in [1] and Fig. 5. | Page 4 (Inverse Kinematics; Fig. 5) |
| `REQ-FRM-02` | **[MANDATORY]** | To reuse prior homework/lab FK (spatial frame `S` and tool frame `T`), either redefine FK to match [1]'s D-H convention or apply constant rigid-body transforms from frame `0` (in [1]) to `S` and from frame `6` (in [1]) to `T`. | Page 4 (Inverse Kinematics) |
| `REQ-FRM-03` | **[MANDATORY]** | **UR5 vs. UR5e geometry**: Fig. 5a depicts UR5 link dimensions (`89.2 mm` $L_0$, `425 mm` $L_1$, `392 mm` $L_2$, `94.75 mm` $L_4$, `109.3 mm` $L_3$, `82.5 mm` $L_5$) and joint twists $\xi_1 \dots \xi_6$. For **UR5e**, frame definitions are identical, but link dimensions differ — refer back to **Lab 3**. | Page 4 (Inverse Kinematics; Fig. 5) |
| `REQ-FRM-04` | **[MANDATORY]** | **Tool offset (`tool0` ↔ `pen_tip`)**: If using the pen gripper, compound the rigid-body transform between `tool0` and `pen_tip` with FK (`base_link` → `tool0`) to get `base_link` → `pen_tip`, and inversely convert desired `base_link` → `pen_tip` back to `base_link` → `tool0` before calling `urInvKin.m`. Fig. 4a drawing lists nominal dimensions `[49] mm` (`1.929 in`) lateral, `[46] mm` (`1.811 in`) bracket, and `[122.28] mm` (`4.814 in`) flange-to-tip marked **`SHOULD MEASURE`**. | Page 2 (Fig. 4a); Pages 4–5 (Start and Target Locations & Hint) |

---

## 7. Simulation Requirements (RViz)

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-SIM-01` | **[MANDATORY]** | Must test and debug code in **RViz simulation first** before attempting to run on the real UR5(e). | Page 4 (Start and Target Locations); Page 5 (below Fig. 6) |
| `REQ-SIM-02` | **[INSTRUCTOR RECOMMENDATION / HINT]** | Sample simulated start and target frames (`base_link` → `tool0`, NOT `pen_tip`, illustrated in Fig. 6; modifiable as needed):<br>$g_{st1} = \begin{pmatrix} 0 & -1 & 0 & 0.25 \\ -1 & 0 & 0 & 0.60 \\ 0 & 0 & -1 & 0.22 \\ 0 & 0 & 0 & 1 \end{pmatrix}$, $g_{st2} = \begin{pmatrix} 0 & -1 & 0 & 0.40 \\ -1 & 0 & 0 & 0.45 \\ 0 & 0 & -1 & 0.22 \\ 0 & 0 & 0 & 1 \end{pmatrix}$. | Page 4 (Start and Target Locations); Page 5 (Fig. 6) |

---

## 8. Physical Demonstration & Robot Safety Requirements

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-SAFE-01` | **[MANDATORY]** | Implement **safety checks** across all tasks so the robot does not hit the table surface, violate joint limits, or encounter other unsafe conditions ("and so on"). | Page 3 (Main Task); Page 5 (Other Hints, Item 3) |
| `REQ-SAFE-02` | **[MANDATORY]** | Follow pendant ↔ ROS control switching workflow when using freedrive (`ur.switch_to_pendant_control()` before manual motion; `ur.switch_to_ros_control()` after). | Page 3 (Main Task) |
| `REQ-SAFE-03` | **[MANDATORY]** | Any third-party libraries or extra-credit ideas require **instructor or TA approval** due to safety concerns. | Page 3 (Extra Task) |
| `REQ-DEMO-01` | **[MANDATORY]** | Demonstrate the complete, working final push-and-place outcome to the instructor and TAs during the scheduled demo session (presumably Dec. 16, 2026); unsuccessful demo means final outcome is not considered complete. | Page 6 (Deliverables, Item 4) |

---

## 9. Required Numerical Error Metrics

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-ERR-01` | **[MANDATORY]** | In the report, quantify simulation errors between desired pose $g_d = (R_d, \mathbf{r}_d) \in SE(3)$ and actual reached end-effector pose $g = (R, \mathbf{r}) \in SE(3)$ for **both start and target locations**, using:<br>$$d_{SO(3)} = \sqrt{\operatorname{tr}\!\left((R - R_d)(R - R_d)^\top\right)}$$<br>$$d_{\mathbb{R}^3} = \|\mathbf{r} - \mathbf{r}_d\|$$<br>Reported across **"all three algorithm cases"** (see `AMB-01`!). | Page 6 (Deliverables, Item 2) |

---

## 10. Report & Submission Requirements

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-SUB-01` | **[MANDATORY]** | **Code ZIP submission** to Gradescope assignment **`"Final Project"`**: single zip file named **`FinalProject_TEAM#_MemberInitials`** (example: `FinalProject_TEAM2_AH_DC_JL_MX`), containing a folder with `ur_project.m` and **all code needed to run** (including any custom files and previous lab files). Verify all submitted files run. | Pages 5–6 (Deliverables, Item 1) |
| `REQ-SUB-02` | **[MANDATORY]** | Code must be clearly documented with sufficient comments ("Sloppy code will not receive full credit"). | Page 6 (Deliverables, Item 1) |
| `REQ-SUB-03` | **[MANDATORY]** | **PDF Report submission** to Gradescope assignment **`"Final Project: Report"`**: file named **`FinalProjectReport_TEAM#_MemberInitials`**, specifying: (a) algorithm / workflow, (b) IK "best" solution selection explanation (Page 3), (c) simulation results including $d_{SO(3)}$ and $d_{\mathbb{R}^3}$ errors at start and target locations, (d) all other important considerations, (e) team members and workload distribution, and (f) all AI prompts and AI answers as PDF (Page 1). | Page 1 (Notice); Page 3 (Inverse Kinematics); Page 6 (Deliverables, Items 2–3) |
| `REQ-SUB-04` | **[MANDATORY]** | **Single team submission**: submission must be uploaded by **only one member** of the team. | Page 6 (Deliverables, Item 3) |

---

## 11. Optional Extra-Credit Tasks

| ID | Category | Specification | Source |
| --- | --- | --- | --- |
| `REQ-EC-01` | **[OPTIONAL / EXTRA CREDIT]** | Only **after completing the main task**, teams may pursue any interesting additional robot motion idea using inverse/differential kinematics for extra credit; third-party libraries/resources require instructor or TA approval for safety. | Page 3 (Extra Task) |

---

## 12. Ambiguities & Inconsistencies Identified in the Specification

These items are recorded directly from `FinalProject_RDKDC_2026F.pdf` and must be clarified with the instructor/TAs or decided by the student before implementation:

| ID | Topic | Observed Discrepancy / Gap | PDF References |
| --- | --- | --- | --- |
| `AMB-01` | **2 vs. 3 Control Algorithms** | Pages 1, 3, and 5 specify **two** control methods (**RR** and **IK**), and `ur_project.m` offers IK-based or RR-based selection. However, Page 6 states: *"These errors are applied to all **three** algorithm cases."* (Likely a carry-over from a prior semester with a third controller such as transpose Jacobian, or an unstated third variant.) | Pages 1, 3, 5 vs. Page 6 |
| `AMB-02` | **Legacy "pick-and-draw" / "second line" wording** | Page 1 describes pushing a foam cube ~3 cm right and back, then says *"compute the end points of the second line in your code so that the robot automatically complete the pick-and-draw task."* Likely legacy text from a prior drawing project; confirm only push-and-place cube motion is expected. | Page 1 (Introduction) |
| `AMB-03` | **Teaching only `(1)` vs. teaching start & target** | Page 1 explicitly emphasizes that `(1)` is taught while `(2)` must be computed from `(end)`. Page 3 later says *"manually moving the robot around to the start and target locations."* Confirm that only `(1)` is taught and `(2)` is computed from `(end)`. | Page 1 vs. Page 3 |
| `AMB-04` | **End-effector optional vs. `pen_tip` phrasing** | Page 1 says the task can be done *without* any end-effector OR with a pen gripper; Page 4 says *"If you are using a pen-gripper..."*; Page 5 says Fig. 6 frames *"are NOT for the 'pen_tip' frame which is to be used in the project task."* Also Fig. 4a marks pen length `122.28 mm` as **`SHOULD MEASURE`**. Confirm whether bare `tool0` is permitted for the demo or if the pen gripper is expected. | Pages 1, 2 (Fig. 4a), 4, 5 |
| `AMB-05` | **`urInvKin.m` vs. `ur5InvKin.m` filename** | Pages 3–4 name the provided IK function `urInvKin.m` (2 inputs: `g06` and `"ur5"`/`"ur5e"`), while Page 5 Hint writes `ur5InvKin.m`. Verify exact filename in lab files. | Pages 3–4 vs. Page 5 |
| `AMB-06` | **UR5 vs. UR5e & ROS vs. ROS 2** | PDF uses `UR5(e)` generally, references `"ur5"` or `"ur5e"` in `urInvKin.m`, and says *"ROS environment"* / *"real UR5"* on Page 5, while the project identity specifies **ROS 2** and **UR5(e)**. Verify exact hardware model and ROS 2/MATLAB bridge in lab. | Pages 1, 4, 5 |
| `AMB-07` | **Unspecified numeric tolerances & safety thresholds** | No explicit numeric pass/fail thresholds are provided for $d_{SO(3)}$, $d_{\mathbb{R}^3}$, table-height $z_{\min}$, joint limits, singularity proximity, or velocity limits. | Pages 3, 4, 6 |
| `AMB-08` | **Exact demo slot & team metadata** | Demo date is listed as *"presumably Wednesday Dec. 16, 2026"*; team number, member names/initials, and workload distribution are not yet recorded. | Page 6 |
| `AMB-09` | **Foam cube physical dimensions** | Fig. 1 labels cube width `~13 cm` and push distance `~3 cm`; exact cube height/width and whiteboard thickness should be measured on the lab setup. | Page 2 (Figs. 1–2) |
| `AMB-10` | **AI Transcript PDF attachment format** | Page 1 says *"Include all your prompts and AI answers as pdf, in your project report submission."* Confirm whether to append exported transcripts into `FinalProjectReport_TEAM#_MemberInitials.pdf` as an appendix or submit as an additional PDF if Gradescope permits. | Page 1 vs. Page 6 |

---

## 13. Agent Recommendations (Non-Mandatory)

- **[AGENT RECOMMENDATION]** Before designing code architecture, clarify `AMB-01` (2 vs. 3 algorithm cases), `AMB-04` (bare `tool0` vs. pen gripper), and `AMB-10` (AI transcript PDF bundling) with the instructor/TAs.
- **[AGENT RECOMMENDATION]** Create a clean traceability matrix linking each student-authored MATLAB function and report section to the `REQ-*` IDs above prior to final ZIP packaging.
- **[AGENT RECOMMENDATION]** Perform dry-run packaging verification of the Gradescope ZIP (`FinalProject_TEAM#_MemberInitials.zip`) in a fresh MATLAB path to confirm no missing lab dependencies (`REQ-SUB-01`).
