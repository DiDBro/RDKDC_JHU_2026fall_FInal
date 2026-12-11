# RDKDC_JHU_2026fall_FInal — UR5(e) Push-and-Place

**Course**: EN.530.646 Robot Devices, Kinematics, Dynamic and Control (Johns Hopkins University, Fall 2026)  
**Environment**: MATLAB R2025b (ROS Toolbox & Robotics System Toolbox), ROS 2 Jazzy, RViz, UR5(e)  
**Submission Deadline**: Wednesday, December 16, 2026, midnight Eastern Time (live physical demo presumably Dec. 16, 2026)  
**Team Members**: Chuhan Zhang, Di Xiao, Zixuan Chen, Ruihan Zhang *(role-to-member mapping maintained in [`project_memory/TEAM_ASSIGNMENTS.md`](project_memory/TEAM_ASSIGNMENTS.md))*

---

## 1. Multi-Member Parallel Collaboration Model

This private repository supports **parallel development by four independent human team members**, with **sequential AI-agent handoffs inside each member's isolated workspace** (separate clone or Git worktree).

All human contributors and AI agents must read and strictly follow [`AGENTS.md`](AGENTS.md) before making any changes.

### Team Structure & Branch Assignments

| Role | Focus Area | Dedicated Branch | Dedicated Memory Directory |
| --- | --- | --- | --- |
| **Member A** | Project Lead and Integration | `feature/integration` | `members/member_a/` + Global `project_memory/` |
| **Member B** | Kinematics and IK | `feature/kinematics` | `members/member_b/` |
| **Member C** | Differential Kinematics and Resolved-Rate Control | `feature/rr-control` | `members/member_c/` |
| **Member D** | Verification and Documentation | `feature/verification` | `members/member_d/` |

---

## 2. Repository Structure

```text
.
├── AGENTS.md                         # Authoritative multi-member & multi-agent operating protocol
├── CLAUDE.md / GEMINI.md             # Provider entry points deferring to AGENTS.md
├── .github/
│   └── PULL_REQUEST_TEMPLATE.md      # PR checklist (ownership, integrity, safety, privacy)
├── project_memory/                   # Global project memory (maintained by Member A)
│   ├── STATE.md                      # Global project status
│   ├── TASKS.md                      # Master task register
│   ├── HANDOFF.md                    # Global continuation handoff
│   ├── WORKLOG.md                    # Append-only chronological log
│   ├── DECISIONS.md                  # Human-approved technical & project decisions
│   ├── ISSUES.md                     # Open blockers, ambiguities & technical caveats
│   ├── VERIFICATION.md               # Actual observed test & verification evidence
│   ├── REQUIREMENTS.md               # Extracted project specifications & ambiguities
│   ├── RESOURCE_INVENTORY.md         # Read-only inventory of course & lab resources
│   ├── GAP_ANALYSIS.md               # Requirement coverage & conceptual study gaps
│   ├── PROJECT_PLAN.md               # Critical path, milestones & safety gates
│   ├── TEAM_ASSIGNMENTS.md           # Role assignments, ownership & escalation rules
│   ├── INTERFACES.md                 # Shared technical interface contract (human-approved)
│   └── CONTRIBUTION_MATRIX.md        # Deliverable & workload matrix for final report
├── members/                          # Per-member isolated project memory
│   ├── member_a/                     # STATE.md, TASKS.md, HANDOFF.md, WORKLOG.md
│   ├── member_b/                     # STATE.md, TASKS.md, HANDOFF.md, WORKLOG.md
│   ├── member_c/                     # STATE.md, TASKS.md, HANDOFF.md, WORKLOG.md
│   └── member_d/                     # STATE.md, TASKS.md, HANDOFF.md, WORKLOG.md
├── environment/                      # Read-only environment verification notes
├── ai_records/                       # SESSION_INDEX.md (tracked); individual transcripts Git-ignored
├── archive/                          # Timestamped historical HANDOFF snapshots
├── references/                       # Non-restricted reference notes
├── results/                          # Observed simulation & verification outputs
└── report/                           # Final report preparation workspace
```

---

## 3. Ownership & Governance Rules

- **Member A (Project Lead)** owns global `project_memory/STATE.md`, `TASKS.md`, `HANDOFF.md`, and coordinates all merges into `main`.
- **Members B, C, and D** own their respective `members/member_<x>/` directories (`STATE.md`, `TASKS.md`, `HANDOFF.md`, `WORKLOG.md`) and assigned feature branches.
- **No concurrent overwrites of global memory**: Agents working for Members B, C, or D must **never** directly overwrite shared global `project_memory/STATE.md`, `TASKS.md`, or `HANDOFF.md`.
- **Global change review**: Proposed updates to global project memory, [`project_memory/INTERFACES.md`](project_memory/INTERFACES.md), or `main` must be submitted via Pull Request using `.github/PULL_REQUEST_TEMPLATE.md` for Member A's review.

---

## 4. Git Workflow (Parallel Clones / Isolated Worktrees)

- Every member must work in their **own Git clone** or an **isolated `git worktree`** checked out to their assigned feature branch (`feature/integration`, `feature/kinematics`, `feature/rr-control`, or `feature/verification`).
- **Never** force-push, rewrite shared history, overwrite existing branches, or automatically merge unreviewed changes into `main`.
- **Never** run `git add .` blindly; inspect `git diff` and the exact staged file list before committing.
- **Privacy & Repository Protection**: `.gitignore` blocks historical lab folders (`Lab1/`–`Lab3/`, `Lab*_Work/`, `metadata.yml`), restricted course PDFs (`FinalProject_RDKDC_2026F.pdf`, `*.pdf`), unauthorized instructor-provided source code, private AI transcripts (`ai_records/*` except `SESSION_INDEX.md`), credentials/tokens, and generated MATLAB/ROS 2 build artifacts.

---

## 5. Academic Integrity & Robot Safety (Mandatory)

- **Academic Integrity (`AGENTS.md` Sec. 2)**: All mathematical derivations, algorithms, MATLAB/ROS 2 assignment code, and substantive report answers must be developed independently by the human team members. AI agents must **never** generate assignment code, direct answers, or assignment-specific solution algorithms/pseudocode. All AI prompts and answers must be preserved locally under `ai_records/` for the mandatory PDF report submission (`REQ-AI-02`).
- **Robot Safety (`AGENTS.md` Sec. 8)**: AI agents default to read-only inspection and must **never** publish robot motion commands, launch physical robot controllers, modify controller/safety configs, or execute physical motion. RViz simulation alone is never proof of physical collision safety. All physical UR5(e) operations must be executed by team members under approved JHU lab procedures.
