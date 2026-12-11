# Team Contribution & Workload Distribution Matrix

- **Last Updated**: 2026-12-11 14:48 CST (+0800)
- **Session**: S008
- **Requirement Reference**: `REQ-SUB-03` (`FinalProject_RDKDC_2026F.pdf` Page 6 — the submitted PDF report must clearly state team members and workload distribution between team members).
- **Evidence Rule (`AGENTS.md` Sec. 5)**: Distinguish **Planned Responsibilities** from **Verified Actual Contributions**. Never fabricate contribution percentages or work records; update the verified columns only from actual commits, test logs, and student-confirmed work.

---

## 1. Team Member Directory

| Role | Full Name | Initials (for Submission Filenames) | Feature Branch | Workload Share (Update Before Final Report) |
| --- | --- | --- | --- | --- |
| **Member A** | `[TBD — Map from: Chuhan Zhang, Di Xiao, Zixuan Chen, Ruihan Zhang]` | `[TBD]` | `feature/integration` | `[TBD — Actual Verified Share]` |
| **Member B** | `[TBD]` | `[TBD]` | `feature/kinematics` | `[TBD — Actual Verified Share]` |
| **Member C** | `[TBD]` | `[TBD]` | `feature/rr-control` | `[TBD — Actual Verified Share]` |
| **Member D** | `[TBD]` | `[TBD]` | `feature/verification` | `[TBD — Actual Verified Share]` |

---

## 2. Deliverable & Task Ownership Matrix

| Deliverable / Work Package | Requirement Ref | Primary Owner | Supporting Member(s) | Planned Student Deliverables | Verified Commits / Evidence | Status |
| --- | --- | --- | --- | --- | --- | --- |
| **Project Setup, Git/GitHub & Global Coordination** | `TASK-001`–`005`, `TASK-007` | **Member A** | All | Global memory management, TA ambiguity resolution, `INTERFACES.md` approval coordination, PR merges | Phase 0/1 setup (`c98c178`..`9539412`) | `IN_PROGRESS` |
| **Frame Alignment, Analytical FK & Tool Transform** | `REQ-FRM-01`–`04`, `REQ-SW-06` (`TASK-008`) | **Member B** | Member A, C | Aligned FK (`base_link`→`tool0`), `tool0`↔`pen_tip` transform (if used), FK-vs-IK Test Function validation | `[None yet]` | `TODO` |
| **Inverse Kinematics Mode & "Best" Selector** | `REQ-CTL-01`, `REQ-CTL-03`, `REQ-SW-04` (`TASK-012`) | **Member B** | Member A | `urInvKin.m` integration, best-solution selector & written rationale for report | `[None yet]` | `TODO` |
| **Differential Kinematics & Resolved-Rate Control** | `REQ-CTL-01`, `REQ-CTL-02`, `REQ-MATH-02` (`TASK-011`) | **Member C** | Member B | Spatial/Body Jacobian, twist-ordering alignment, RR control loop & singularity handling | `[None yet]` | `TODO` |
| **Push-and-Place Trajectory, Freedrive Teaching & Safety Checks** | `REQ-OBJ-01`–`06`, `REQ-SW-01`–`03`, `REQ-SAFE-01`–`02` (`TASK-009`, `TASK-010`) | **Member A** | Member B, C | `ur_project.m` entry point, teach-`(1)`/compute-`(2)` workflow, table/joint/speed safety checks | `[None yet]` | `TODO` |
| **RViz Simulation Testing & Error Metrics ($d_{SO(3)}$, $d_{\mathbb{R}^3}$)** | `REQ-SIM-01`–`02`, `REQ-ERR-01` (`TASK-013`) | **Member D** | Member A, B, C | Multi-pose RViz simulation tests (`gst1`/`gst2` + extra poses), quantitative error logs & plots under `results/` | `[None yet]` | `TODO` |
| **Physical UR5(e) Lab Testing & Live Demo** | `REQ-DEMO-01`, `REQ-SAFE-01`–`03`, `REQ-DL-03` (`TASK-014`) | **All (Coordinated by Member A)** | Member B, C, D | Supervised physical dry-runs, workbench/cube/pen measurements, final live demo (Dec. 16, 2026) | `[None yet]` | `TODO` |
| **Final PDF Report, AI Transcript PDF & Standalone ZIP** | `REQ-SUB-01`–`04`, `REQ-AI-02` (`TASK-006`, `TASK-015`) | **Member D** | Member A (ZIP check), B & C (technical sections) | `FinalProjectReport_TEAM#_MemberInitials.pdf` (with redacted AI prompts/answers PDF), standalone-tested `FinalProject_TEAM#_MemberInitials.zip` | `[None yet]` | `TODO` |
| **[OPTIONAL] Extra Credit** | `REQ-EC-01` (`TASK-016`) | `[TBD — Only Post-Mandatory + TA Approval]` | `[TBD]` | Deferred until all mandatory deliverables are verified | `[Deferred]` | `TODO` |

---

## 3. Individual AI Interaction Archival Compliance (`REQ-AI-02`)

Every team member using any LLM/GenAI tool must preserve complete prompts and answers locally and submit them for compilation into the final report PDF:

| Role | Local Archive Verified? | Sensitive Data / Token Redaction Checked? | Ready for Final PDF Compilation? |
| --- | --- | --- | --- |
| **Member A** | `IN_PROGRESS` (`ai_records/S001–S008` partial; manual UI export pending) | `ACTION REQUIRED` (redact Turn 4 revoked token) | `NO` |
| **Member B** | `NOT_STARTED` | `N/A` | `NO` |
| **Member C** | `NOT_STARTED` | `N/A` | `NO` |
| **Member D** | `NOT_STARTED` | `N/A` | `NO` |
