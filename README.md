# UR5(e) Push-and-Place — EN.530.646 RDKDC Final Project

A 4-member collaborative robotics course project using MATLAB and ROS 2 for **EN.530.646 Robot Devices, Kinematics, Dynamic and Control** (Johns Hopkins University, Fall 2026). This README is the **single entry point** for all team members and AI agents.

> Restricted course PDFs, historical laboratory folders (`Lab1/`, `Lab3/`), unauthorized instructor source files, credentials, and raw AI transcripts are **excluded from Git** and must be obtained only through authorized JHU course channels.

| Project Info | Details |
| --- | --- |
| **Course / Term** | JHU EN.530.646 RDKDC — Fall 2026 |
| **Platform** | UR5(e), MATLAB R2025b (ROS & Robotics System Toolboxes), ROS 2 Jazzy, Ubuntu 24.04.5 LTS, RViz |
| **Deadline** | **Wednesday, December 16, 2026, midnight Eastern Time** (live demo presumably Dec. 16; exact slot TBD) |
| **Repository** | Public by owner decision DEC-010; only approved non-sensitive management files may be published (`https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git`); access managed by owner Di Xiao |
| **Designated Project Lead** | **Di Xiao** (Member A) |
| **Official Team Number** | **TBD** *(update once confirmed for Gradescope submission filenames)* |

---

## 1. Team Roster, Branches, Work Packages & Agent Prompts

*Assignments below are **owner-approved proposed assignments** (`DEC-007`); Members B, C, and D should acknowledge their role on their first session.*

| Role | Team Member | Primary Responsibilities | Assigned Branch | Work Package | Agent Prompt | Member Memory |
| --- | --- | --- | --- | --- | --- | --- |
| **Member A** *(Project Lead)* | **Di Xiao (DX)** | System integration (`ur_project.m`), freedrive teaching, safety checks (`TASK-007`, `009`, `010`, `014`), PR reviews, global memory | `feature/integration` | [Member A Work Package](members/member_a/WORK_PACKAGE.md) | [Member A Prompt](prompts/MEMBER_A_AGENT.md) | [STATE](members/member_a/STATE.md) · [TASKS](members/member_a/TASKS.md) · [HANDOFF](members/member_a/HANDOFF.md) |
| **Member B** | **Chuhan Zhang (CZ)** | Kinematics & IK: coordinate-frame alignment (`base_link`, `tool0`, `pen_tip`), analytical FK, `urInvKin.m` & "best" selector (`TASK-008`, `012`) | `feature/kinematics` | [Member B Work Package](members/member_b/WORK_PACKAGE.md) | [Member B Prompt](prompts/MEMBER_B_AGENT.md) | [STATE](members/member_b/STATE.md) · [TASKS](members/member_b/TASKS.md) · [HANDOFF](members/member_b/HANDOFF.md) |
| **Member C** | **Zixuan Chen (ZC)** | Differential kinematics & Resolved-Rate control: Body/Spatial Jacobian, twist/unit alignment, RR controller & singularities (`TASK-011`) | `feature/rr-control` | [Member C Work Package](members/member_c/WORK_PACKAGE.md) | [Member C Prompt](prompts/MEMBER_C_AGENT.md) | [STATE](members/member_c/STATE.md) · [TASKS](members/member_c/TASKS.md) · [HANDOFF](members/member_c/HANDOFF.md) |
| **Member D** | **Ruihan Zhang (RZ)** | Simulation, verification & docs: multi-pose RViz testing, $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ logging, final PDF report, team AI transcript PDF (`TASK-006`, `013`, `015`) | `feature/verification` | [Member D Work Package](members/member_d/WORK_PACKAGE.md) | [Member D Prompt](prompts/MEMBER_D_AGENT.md) | [STATE](members/member_d/STATE.md) · [TASKS](members/member_d/TASKS.md) · [HANDOFF](members/member_d/HANDOFF.md) |

**Shared Agent Workflow Prompts**:
- [Resume an Existing Session](prompts/RESUME_SESSION.md) (cross-agent sequential handoff inside one member's workspace)
- [Session Checkpoint & Handoff](prompts/CHECKPOINT_HANDOFF.md) (mandatory shutdown, local archival, explicit staging & push)
- [Integration & PR Review](prompts/INTEGRATION_REVIEW.md) (for Project Lead Di Xiao reviewing PRs into `main`)

---

## 2. Current Project Status & Critical Blockers

- **Completed & Verified**: Phase 0 & Phase 1 infrastructure (`TASK-001`–`TASK-005`, `TASK-017`, `TASK-018`) — local environment verified ([ENVIRONMENT_STATUS.md](environment/ENVIRONMENT_STATUS.md)), specifications parsed ([REQUIREMENTS.md](project_memory/REQUIREMENTS.md)), Lab 1–3 resources consolidated ([RESOURCE_INVENTORY.md](project_memory/RESOURCE_INVENTORY.md)), gap analysis ([GAP_ANALYSIS.md](project_memory/GAP_ANALYSIS.md)), and Dec. 12–16 parallel schedule ([PROJECT_PLAN.md](project_memory/PROJECT_PLAN.md)).
- **Lab 3 Resources Recovered Locally (Git-Ignored)**: `urFwdKin.m`, `urBodyJacobian.m`, `urRRcontrol.m`, `getXi.m`, and `manipulability.m` are present locally under `Lab3/rdkdclab3/Lab3_Code/` (`VER-013`).
- **Critical Remaining Blockers (Must Clear First)**:
  1. **`ISS-004` (Hard Technical Blocker)**: Official instructor-provided **`urInvKin.m`** (or `ur5InvKin.m`), instructor **FK-vs-IK Test Function**, official **Lab 3 handout**, and **Keating `[1]`** are still missing. Do **not** substitute unofficial IK code without instructor approval.
  2. **`ISS-006` (`TASK-007`)**: TA clarifications pending for `AMB-01` (2 vs. 3 algorithm cases), `AMB-04` (bare `tool0` vs. pen gripper), `AMB-06` (`ur5` vs. `ur5e`), `AMB-08` (`TEAM#`, demo slot), and `AMB-10` (AI PDF bundling).
  3. **`INTERFACES.md` Approval (`ISS-010`)**: [INTERFACES.md](project_memory/INTERFACES.md) is **DRAFT / UNAPPROVED**. All 4 team members must review and check off its 8-item Human Approval Checklist before parallel module coding freezes.
  4. **`ISS-009` (Integration Hazards)**: `Lab3` `urFwdKin.m`/`urBodyJacobian.m` hardcode UR5e link lengths and ignore `type`; `Lab3` uses `[v; w]` twists while `Lab1`/`Lab2` `SKEW6`/`EXPCF` use `[w; v]`; `urRRcontrol.m` returns `finalerr` in cm vs. `hist` in m; duplicate helper filenames risk MATLAB path shadowing; Conda Python 3.13 shadows ROS 2 Jazzy system Python 3.12 (`/usr/bin/python3`).
  5. **`ISS-005` (`TASK-006`)**: Full client-UI AI transcript exports + redaction of legacy Turn 4 (`S004`) revoked token required for the final report PDF (`REQ-AI-02`).

---

## 3. Team Onboarding Instructions (Start Here)

Each member works in an **independent Git clone** (or isolated `git worktree`) on their assigned feature branch. Never share an active working tree between simultaneous humans or AI agents.

1. **Clone the repository** using your own authorized GitHub credentials (never paste tokens into URLs, chat, logs, or tracked files):
   ```bash
   git clone https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git
   cd RDKDC_JHU_2026fall_FInal
   git fetch origin
   ```
2. **Switch to your assigned feature branch** (example for Member B — substitute your branch from Section 1):
   ```bash
   git switch --track origin/feature/kinematics
   ```
   *(If you already have a local repo and prefer an isolated worktree instead of a separate clone, see [COLLABORATION_PROTOCOL.md](project_memory/COLLABORATION_PROTOCOL.md).)*
3. **Read your onboarding files**:
   - [AGENTS.md](AGENTS.md) (universal protocol)
   - Your `members/member_<x>/WORK_PACKAGE.md` and `members/member_<x>/{STATE,TASKS,HANDOFF}.md`
   - [INTERFACES.md](project_memory/INTERFACES.md) (Human Approval Checklist) and [PROJECT_PLAN.md](project_memory/PROJECT_PLAN.md) (Dec. 12–16 schedule)
4. **Launch your AI assistant** (Codex, Claude Code, Gemini, Antigravity, etc.) by pasting your member prompt from `prompts/MEMBER_<X>_AGENT.md`. Acknowledge your assignment in your first session and start your immediate Day-1 tasks!

---

## 4. Daily Git Workflow, Ownership & Pull Request Review

- **Strict Ownership**:
  - **Member A (Di Xiao, Project Lead)** owns global `project_memory/{STATE,TASKS,HANDOFF,TEAM_STATUS,CONTRIBUTION_MATRIX}.md` and `ai_records/SESSION_INDEX.md`, and coordinates merges into `main`.
  - **Members B, C, and D** maintain ONLY their own `members/member_<x>/` files and assigned feature branches. Never directly overwrite shared global `STATE.md`, `TASKS.md`, or `HANDOFF.md` or another member's directory.
- **Daily Sync & Commit Rules**:
  1. Start by checking `git status --short --branch`, `git log --oneline -n 5`, and `git fetch origin`. Fast-forward clean assigned branches with `git merge --ff-only origin/<your-branch>`; stop for coordination if history diverges.
  2. Never run `git add .` blindly. Review `git diff` and `git diff --cached --name-only` before every commit; confirm ZERO historical labs (`Lab1/`, `Lab3/`), restricted PDFs, unauthorized instructor code, Gradescope `metadata.yml`, raw private transcripts, or secrets are staged.
  3. Commit using `[Member <X>][<TASK-ID>] <Description>` (e.g., `[Member B][MB-WP-001] Document Lab 3 FK type-argument findings`).
  4. Push ONLY to `origin/<your-assigned-branch>`. Never force-push, never overwrite existing branches, and never direct-push unreviewed work to `main`.
- **Pull Request & Review Process**:
  1. Open a PR from your feature branch into `main` using [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md).
  2. Project Lead (Di Xiao) and any affected module owners review scope, interface compatibility ([INTERFACES.md](project_memory/INTERFACES.md)), privacy/resource hygiene, academic integrity, and actual verification evidence before merging.
  3. After merge, bring reviewed `origin/main` updates into your feature branch via coordinated merge (never auto-resolve conflicts silently). *(Note: Server-side branch protection is unverified; these workflow rules are enforced by team review.)*

---

## 5. Academic Integrity & Robot Safety (Mandatory)

- **Academic Integrity and AI Assistance ([AGENTS.md](AGENTS.md) Sec. 2, DEC-009)**: From December 13, 2026, the owner authorizes AI generation/modification of algorithms and corresponding MATLAB source code, including design pseudocode. Record AI contributions honestly and retain human review, real verification and private transcripts. Substantive report answers remain student work; no fabricated results or retrospective authorship changes. Owner authorization is not a claim of instructor approval.
- **AI Interaction Archival ([AGENTS.md](AGENTS.md) Sec. 9 & `REQ-AI-02`)**: Every member must preserve complete prompts and AI answers locally under `ai_records/<session-id>/` (Git-ignored; session ID format `<MA|MB|MC|MD>-YYYYMMDDTHHMMSS+0800-<8-hex>`) and publish only non-sensitive metadata under `members/member_<x>/sessions/`. Full exported transcripts (redacting Turn 4's revoked token) must be compiled into PDF for the final report submission.
- **Robot Safety ([AGENTS.md](AGENTS.md) Sec. 8)**: AI agents default to read-only inspection and must **never** publish robot motion commands, launch physical robot controllers, modify controller/safety settings, or execute physical motion. **RViz visualization alone NEVER proves physical collision safety.** All physical UR5(e) operations are strictly student-executed under approved JHU lab procedures with E-stop ready.

---

## 6. Repository Map & Quick Links

- **Protocols & Templates**: [AGENTS.md](AGENTS.md) · [CLAUDE.md](CLAUDE.md) · [GEMINI.md](GEMINI.md) · [COLLABORATION_PROTOCOL.md](project_memory/COLLABORATION_PROTOCOL.md) · [PR Template](.github/PULL_REQUEST_TEMPLATE.md) · [Issue Templates](.github/ISSUE_TEMPLATE/)
- **Global Memory**: [STATE.md](project_memory/STATE.md) · [HANDOFF.md](project_memory/HANDOFF.md) · [TASKS.md](project_memory/TASKS.md) · [TEAM_ASSIGNMENTS.md](project_memory/TEAM_ASSIGNMENTS.md) · [TEAM_STATUS.md](project_memory/TEAM_STATUS.md) · [INTERFACES.md](project_memory/INTERFACES.md) · [CONTRIBUTION_MATRIX.md](project_memory/CONTRIBUTION_MATRIX.md)
- **Specs, Analysis & Evidence**: [REQUIREMENTS.md](project_memory/REQUIREMENTS.md) · [RESOURCE_INVENTORY.md](project_memory/RESOURCE_INVENTORY.md) · [GAP_ANALYSIS.md](project_memory/GAP_ANALYSIS.md) · [PROJECT_PLAN.md](project_memory/PROJECT_PLAN.md) · [ISSUES.md](project_memory/ISSUES.md) · [DECISIONS.md](project_memory/DECISIONS.md) · [VERIFICATION.md](project_memory/VERIFICATION.md) · [ENVIRONMENT_STATUS.md](environment/ENVIRONMENT_STATUS.md) · [SESSION_INDEX.md](ai_records/SESSION_INDEX.md)
