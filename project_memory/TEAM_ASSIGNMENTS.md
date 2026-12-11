# Team Assignments & Ownership Charter

- **Last Updated**: 2026-12-11 14:48 CST (+0800)
- **Session**: S008
- **Official Team Number**: `[TBD — Fill in TEAM# for Gradescope filenames]`
- **Team Members Observed in `README.md` (`e2d6ca5`)**: Chuhan Zhang, Di Xiao, Zixuan Chen, Ruihan Zhang
- **Role-to-Person Mapping Status**: **PENDING HUMAN CONFIRMATION** *(do not assume which individual maps to Member A, B, C, or D until confirmed by the team).*

---

## 1. Role Roster & Branch Assignments

| Role | Assigned Student Name & Initials | Primary Technical Ownership | Dedicated Feature Branch | Owned Memory Directory | Linked Master Tasks |
| --- | --- | --- | --- | --- | --- |
| **Member A** | `[TBD — Human Confirmation Required]` | **Project Lead and Integration**: global state/handoffs, `ur_project.m` integration & mode selection, `ur5_interface` freedrive teaching flow, safety-check orchestration, PR reviews & merges to `main`, final ZIP assembly | `feature/integration` | `members/member_a/` + Global `project_memory/` | `TASK-007`, `TASK-009`, `TASK-010`, `TASK-014`, `TASK-015` |
| **Member B** | `[TBD — Human Confirmation Required]` | **Kinematics and IK**: `base_link`/`tool0`/`S`/`T`/`pen_tip` frame alignment, analytical FK (Keating `[1]` / Lab 3 UR5(e) dimensions), `urInvKin.m` integration & "best" IK solution selector, FK-vs-IK consistency verification | `feature/kinematics` | `members/member_b/` | `TASK-008`, `TASK-012` |
| **Member C** | `[TBD — Human Confirmation Required]` | **Differential Kinematics and Resolved-Rate Control**: Spatial/Body Jacobian, twist-ordering alignment, Cartesian $SE(3)$ pose error feedback, Resolved-Rate control loop, singularity handling & velocity/increment limits | `feature/rr-control` | `members/member_c/` | `TASK-011` (with `TASK-008`/`010` coordination) |
| **Member D** | `[TBD — Human Confirmation Required]` | **Verification and Documentation**: RViz simulation test harness (`gst1`, `gst2` + multi-pose tests), $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ error computation/logging in `results/`, `VERIFICATION.md` evidence curation, PDF report drafting (`report/`), AI transcript PDF compilation & redaction (`REQ-AI-02`) | `feature/verification` | `members/member_d/` | `TASK-006`, `TASK-013`, `TASK-015` |

---

## 2. Strict File Ownership & Concurrency Rules

| File / Directory Scope | Authoritative Owner | Non-Owner Policy |
| --- | --- | --- |
| `project_memory/STATE.md`, `TASKS.md`, `HANDOFF.md` | **Member A (Project Lead)** | Members B, C, D and their agents must **NOT** directly overwrite these files; propose updates via PR or handoff notes in `members/member_<x>/`. |
| `project_memory/INTERFACES.md` | **Shared Contract (All 4 Humans Must Approve)** | Submit proposed edits via PR; requires explicit human approval from affected members & Member A before merging into `main`. |
| `project_memory/DECISIONS.md`, `ISSUES.md`, `VERIFICATION.md`, `CONTRIBUTION_MATRIX.md`, `WORKLOG.md` | **Member A coordinates merges** | Members B, C, D may append member-attributed entries on their feature branches for PR review by Member A. |
| `members/member_a/` | **Member A** | Exclusive to Member A sessions. |
| `members/member_b/` | **Member B** | Exclusive to Member B sessions. |
| `members/member_c/` | **Member C** | Exclusive to Member C sessions. |
| `members/member_d/` | **Member D** | Exclusive to Member D sessions. |
| `ai_records/` (individual session transcripts) | **Local per-member machine (Git-ignored)** | Never commit complete transcripts; collect and compile redacted PDFs prior to final report submission (`REQ-AI-02`). |

---

## 3. Parallel Workspace Isolation & Merge Protocol

1. **Isolated Workspaces**: Each team member must work either in their **own separate Git clone** (on their own laptop/account) or in an **isolated Git worktree** (e.g., `git worktree add ../wt_kinematics feature/kinematics`). Never share one active working directory across simultaneous agents or members.
2. **Sequential Agents per Workspace**: Inside a single member's clone/worktree, only one AI agent may edit files at a time.
3. **Pull Request & Review Gate**:
   - Push work to the assigned feature branch on `origin`.
   - Open a Pull Request into `main` using `.github/PULL_REQUEST_TEMPLATE.md`.
   - Member A reviews for interface compatibility, `.gitignore`/privacy hygiene, academic integrity compliance, and verification evidence before merging into `main`.
   - Never force-push or auto-merge unreviewed commits into `main`.
