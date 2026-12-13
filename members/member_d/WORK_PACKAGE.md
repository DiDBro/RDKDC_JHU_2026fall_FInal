# Member D Work Package — Simulation, Verification and Documentation

- **Assigned Member**: **Ruihan Zhang (RZ)** — Owner-approved proposed assignment *(pending Member D acknowledgement)*
- **Role**: Simulation, Verification and Documentation
- **Assigned Feature Branch**: `feature/verification` *(work strictly in an independent clone or isolated Git worktree)*
- **Agent Prompt**: [`prompts/MEMBER_D_AGENT.md`](../../prompts/MEMBER_D_AGENT.md)
- **Last Updated**: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0`

---

## 1. Existing Task IDs & Ownership

- **Primary Owner (Sole Owner)**:
  - `TASK-006` — Coordinate complete AI prompt/answer archival across all 4 team members, verify Turn 4 (`S004`) token redaction, and assemble the mandatory AI transcript PDF (`REQ-AI-02`, `ISS-005`).
  - `TASK-013` — Design & execute RViz simulation verification tests (`gst1`, `gst2`, and multi-pose workbench tests across all required control modes) and log actual observed $d_{SO(3)}$ and $d_{\mathbb{R}^3}$ pose errors (`REQ-SIM-01`–`02`, `REQ-ERR-01`, `REQ-OBJ-07`).
  - `TASK-015` — Draft and finalize the PDF report (`FinalProjectReport_TEAM#_MemberInitials`) and verify final submission completeness against all `REQ-SUB-01`–`04` rules (`REQ-DL-02`).
- **Supporting Contributor**:
  - `TASK-014` (recording actual observed physical measurements and demo verification notes alongside Member A).
- **Deferred Extra Credit (`TASK-016`)**: Strictly out of scope until all mandatory tasks are verified.

---

## 2. Primary Responsibilities

1. **RViz Verification Suite & Error Metrics (`TASK-013`)**: Independently define the simulation test matrix (sample `gst1`/`gst2` plus varied workbench poses) and student-authored error logging for $d_{SO(3)} = \sqrt{\operatorname{tr}((R - R_d)(R - R_d)^\top)}$ and $d_{\mathbb{R}^3} = \|\mathbf{r} - \mathbf{r}_d\|$ at both start and target locations across all required control modes.
2. **Report Authoring & Evidence Integrity (`TASK-015`)**: Prepare the report structure under `report/` covering algorithm workflow, frame/tool transforms, IK "best"-solution selection rationale (with Member B), RR & singularity considerations (with Member C), safety checks (with Member A), actual observed simulation results & plots, team members and verified workload distribution (`CONTRIBUTION_MATRIX.md`), and the AI prompts/answers PDF.
3. **AI Archival & Redaction Audit (`TASK-006`)**: Track all four members' local transcript exports (`S001`–`S008`, `OWNER-*`, and all `MA`/`MB`/`MC`/`MD` sessions), confirm Turn 4's revoked GitHub token is redacted before PDF compilation, and confirm bundling format (`AMB-10`).

---

## 3. Available Resources vs. Missing Dependencies

- **Available (Verified)**:
  - Ubuntu 24.04.5 LTS, MATLAB R2025b Update 6 (`toolbox/ros`, `toolbox/robotics`), ROS 2 Jazzy, `rviz2`, `/home/ubuntu/rdkdc_ws/src/rdkdc/launch/{ur5_simulation.launch.py,ur5e_simulation.launch.py}`, `view_robot.rviz`.
  - Exact error formulas (`REQ-ERR-01`) and sample RViz poses `gst1`/`gst2` (`REQ-SIM-02`) documented in `project_memory/REQUIREMENTS.md`.
  - Prior Lab 2 RViz verification pattern (`Lab2_Work/Lab2_Written/RESULTS_SUMMARY.json`) and `environment/ENVIRONMENT_STATUS.md` (note Conda Python 3.13 vs. ROS 2 system Python 3.12 hazard, `ISS-009`).
  - Staging folders `results/` and `report/`, plus `project_memory/CONTRIBUTION_MATRIX.md` and `ai_records/SESSION_INDEX.md`.
- **Missing / Blocking Dependencies**:
  - **`ISS-006`**: TA clarifications on `AMB-01` (2 vs. 3 algorithm cases for error tables), `AMB-08` (`TEAM#`, member initials order, demo slot), and `AMB-10` (AI transcript PDF bundled as appendix vs. separate PDF).
  - **`INTERFACES.md`**: Human sign-off on `results/` logging schema and acceptance criteria.
  - Integrated student code from Members A, B, and C (`TASK-009`–`TASK-012`) before final RViz error runs can be executed.
  - Complete client-UI chat exports from all 4 team members (`ISS-005`).

---

## 4. Authorized File Ownership

- **Writable on `feature/verification`**: `members/member_d/*`, `members/member_d/sessions/*`, `archive/member_d/*`, `results/` (observed non-restricted verification outputs), `report/` (student-authored report sources/drafts), and student-authored verification/plotting MATLAB scripts.
- **Do NOT directly modify**: Global `project_memory/{STATE,TASKS,HANDOFF,TEAM_STATUS}.md`, `ai_records/SESSION_INDEX.md`, or `members/member_{a,b,c}/`. Submit evidence and report/verification PRs to Member A (Di Xiao) for review.
- **Restricted Exclusion**: Never commit `*.pdf` (unless explicitly un-ignored by owner decision for final student report), private AI transcripts (`ai_records/*`), large videos, or historical labs (`Lab1/`, `Lab3/`).

---

## 5. Parallel Task Breakdown

- **Can Start Immediately (Dec. 12)**:
  - `MD-ONBOARD-001` / `MD-ONBOARD-002`: Clone or create isolated worktree on `feature/verification` and acknowledge assignment.
  - `MD-WP-001` (`TASK-015` outline): Create the student-authored report outline/template under `report/` aligned to every `REQ-SUB-03` requirement (with explicit placeholders for observed results — ZERO fabricated values).
  - `MD-WP-002` (`INTERFACES.md`, `TASK-013` design): Propose the `results/` error-logging schema ($d_{SO(3)}$, $d_{\mathbb{R}^3}$, start/target poses, control mode, commit hash, environment) in `INTERFACES.md` and prepare the multi-pose RViz test plan (`gst1`, `gst2`, + varied workbench poses).
  - `MD-WP-003` (`TASK-006`): Audit existing `ai_records/SESSION_INDEX.md` and coordinate with Di Xiao, Chuhan Zhang, and Zixuan Chen on a shared local export/redaction checklist for `REQ-AI-02`.
- **Blocked Until Prerequisites Clear**:
  - `MD-WP-004` (`TASK-013`): Execute full RViz simulation suite across RR and IK modes (and 3rd mode if required by `AMB-01`) and log actual $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ results (blocked on integrated PRs from Members A, B, C + signed `INTERFACES.md`).
  - `MD-WP-005` (`TASK-015`, `TASK-006`): Populate final report with observed RViz & physical demo results, verified team workload distribution, and redacted AI transcript PDF (blocked on `MD-WP-004`, `TASK-014`, `AMB-08`, `AMB-10`, and all members' transcript exports).

---

## 6. Required Student-Performed Verification & Deliverables

- **Student-Performed Verification**:
  - Confirm `d_SO(3)` and `d_R3` computation matches Page 6 formulas on synthetic known pose pairs (e.g., identical pose gives `0`, known rotation/translation gives exact analytical value).
  - Execute actual RViz simulation runs (deactivating Conda if Python 3.13 conflicts with ROS 2 Jazzy) across `gst1`, `gst2`, and additional workbench poses; log commit hash, environment, and raw observed errors under `results/` (explicitly noting RViz ≠ physical collision safety).
  - Audit final PDF report against `REQ-SUB-03`, `REQ-AI-02`, `REQ-ERR-01` and verify Turn 4 token redaction before submission.
- **Expected Deliverables**:
  - Human sign-off on `INTERFACES.md` verification/logging rows.
  - Observed RViz simulation error logs & plots under `results/` and verification evidence proposed for `VERIFICATION.md`.
  - Complete student-authored report (`FinalProjectReport_TEAM#_MemberInitials.pdf`) and compiled, redacted AI transcript PDF ready for single-member Gradescope upload.

---

## 7. Handoff Requirements & Completion Criteria

- **Handoff**: Use session ID `MD-YYYYMMDDTHHMMSS+0800-<8-hex>`, archive full interactions locally under `ai_records/<session-id>/`, write non-sensitive metadata at `members/member_d/sessions/<session-id>.md`, snapshot handoff at `archive/member_d/HANDOFF_<session-id>.md`, commit with `[Member D][<TASK-ID>] <Description>`, push ONLY to `origin/feature/verification`, and open a PR using `.github/PULL_REQUEST_TEMPLATE.md`.
- **Completion Criteria**: Actual observed simulation errors ($d_{SO(3)}$, $d_{\mathbb{R}^3}$) logged for start & target locations across all required control modes; physical demo results documented; verified workload distribution confirmed by all 4 members; redacted AI prompt/answer PDF assembled; report & ZIP verified ready before Dec. 16, 2026 midnight ET.
