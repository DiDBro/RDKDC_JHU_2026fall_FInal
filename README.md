# UR5(e) Robotic Manipulation — RDKDC Final Project

A collaborative robotics course project using MATLAB and ROS 2. This repository holds permitted project coordination, contribution records, and reviewed student work. Obtain restricted course resources through authorized course channels; they are not distributed here.

| Project information | Details |
| --- | --- |
| Course | EN.530.646 Robot Devices, Kinematics, Dynamic and Control |
| Institution / semester | Johns Hopkins University / Fall 2026 |
| Platform | UR5(e), MATLAB R2025b, ROS 2 Jazzy, Ubuntu 24.04, RViz |
| Deadline | December 16, 2026, midnight Eastern Time; exact demo slot pending |
| Repository | Private; access managed by the project owner |

## Status and milestones

Phase 1 environment and resource inspection is recorded in [project state](project_memory/STATE.md). Collaboration infrastructure is available; names, roles, branch ownership, and shared technical agreements remain provisional. Missing resources (`ISS-004`), specification clarifications (`ISS-006`), and integration hazards (`ISS-009`) remain open. No final-project implementation or experimental success is claimed.

| Milestone | Status / entry condition |
| --- | --- |
| Project setup and environment inspection | Verified previously; see [verification log](project_memory/VERIFICATION.md) |
| Team onboarding | Infrastructure prepared; owner approves roster and responsibilities next |
| Phase 2: conventions and kinematics verification | Pending resource recovery and human-approved interfaces |
| Student implementation and simulation verification | Pending prerequisite evidence |
| Supervised demonstration and submission | Due December 16; demo slot needs confirmation |

## Team architecture

Four members are provisional. Humans work in parallel in independent clones or isolated worktrees. Agents work sequentially within each member's workspace, with only one agent writing that working tree at a time. The designated project lead maintains global state; each member maintains their own memory. Branch names describe available workstreams, not approved assignments.

| Member slot | Name | Role / responsibilities | Branch assignment | Memory |
| --- | --- | --- | --- | --- |
| Member A | TBD | TBD — owner approval required | TBD | [member_a](members/member_a/STATE.md) |
| Member B | TBD | TBD — owner approval required | TBD | [member_b](members/member_b/STATE.md) |
| Member C | TBD | TBD — owner approval required | TBD | [member_c](members/member_c/STATE.md) |
| Member D | TBD | TBD — owner approval required | TBD | [member_d](members/member_d/STATE.md) |

See [team assignments](project_memory/TEAM_ASSIGNMENTS.md), [team status](project_memory/TEAM_STATUS.md), and the [collaboration protocol](project_memory/COLLABORATION_PROTOCOL.md). The owner must explicitly designate the lead; Member A is not automatically the lead.

## Repository layout

```text
AGENTS.md                         Universal operating protocol
CLAUDE.md / GEMINI.md              Provider entry points
.github/                          Pull request and task/bug templates
project_memory/                    Global status, tasks, issues, decisions and evidence
  TEAM_ASSIGNMENTS.md              Provisional roster and ownership
  INTERFACES.md                    Unfilled agreement requiring human approval
  CONTRIBUTION_MATRIX.md           Planned versus evidenced contributions
  TEAM_STATUS.md                   Lead-maintained cross-member summary
  COLLABORATION_PROTOCOL.md        Daily workflow and review rules
members/member_{a,b,c,d}/           STATE.md, TASKS.md, HANDOFF.md, WORKLOG.md
members/<member>/sessions/         Permitted session metadata (created as needed)
environment/                      Previously verified environment notes
archive/                          Historical handoffs; member subfolders as needed
ai_records/                       Private local transcripts; only index is tracked
references/ results/ report/       Local working folders; may be empty in a fresh clone
```

## Clone and join an assigned branch

Use your own GitHub account with existing authorized access. Do not put tokens in URLs, commands, chat, or files. The canonical existing workspace is `/home/ubuntu/DDBRO/RDKDC/Final_project`; new members must use a separate location.

```bash
git clone https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git
cd RDKDC_JHU_2026fall_FInal
git fetch origin
git branch --all
```

After the owner assigns a branch, join it. The example below applies only if you were assigned `feature/kinematics`:

```bash
git switch --track origin/feature/kinematics
```

If that local branch already exists, use `git switch feature/kinematics` instead. Never recreate or reset an existing branch. An isolated worktree is an alternative; see the [protocol](project_memory/COLLABORATION_PROTOCOL.md).

Available provisional branches: `feature/integration`, `feature/kinematics`, `feature/rr-control`, and `feature/verification`. `main` is the reviewed integration baseline. No unreviewed direct pushes, force-pushes, destructive operations, or automatic conflict resolution. Server-side branch protection is **not verified**; these are repository workflow rules.

## Daily development and synchronization

1. Read `AGENTS.md`, global state/handoff, and your own member state/tasks/handoff. Identify the task, dependencies, approved file scope, and current interface revision.
2. Check `git status --short --branch`, recent history, and `git fetch origin`. Preserve local edits. On a clean assigned branch, use `git merge --ff-only origin/<assigned-branch>`; if it diverges, stop for coordination.
3. Independently perform authorized student work; agents remain limited by the academic-integrity rules below. Record actual checks and limitations in your member memory.
4. Review `git diff`, stage explicit permitted paths, then inspect `git diff --cached` and `git diff --cached --name-only`. Check both tracked files and new changes for restricted material and secrets.
5. Commit with `[Member][Task ID] Description`, for example `[Member B][MB-ONBOARD-001] Record approved onboarding`. Push only your assigned branch and open a pull request to `main`.
6. Obtain project-lead and affected-owner review. After integration, update from `origin/main` through a coordinated merge on your feature branch; preserve history and stop if conflicts occur.

## Agent initialization and handoff

Codex, Claude Code, Gemini, Antigravity, and other authorized tools all follow [AGENTS.md](AGENTS.md). Reuse verified findings and inspect only task-relevant files. Before switching agents, stop the outgoing writer, update member memory, archive a timestamped handoff, and record branch/commit, changes, tests, blockers, and next actions.

Use collision-resistant IDs: `MA-YYYYMMDDTHHMMSS+0800-<unique-suffix>` (MB/MC/MD for other members). Record the timezone explicitly. Preserve S001–S008 unchanged as historical records. Full private transcripts stay in local `ai_records/`; publish only non-sensitive session metadata in the member's `sessions/` directory. The lead consolidates the global session index.

## Shared interfaces and verification

[INTERFACES.md](project_memory/INTERFACES.md) is an unfilled agreement, not an implementation. Humans must approve robot model, frames, transform directions, twist/Jacobian conventions, joint order, units, interfaces, dependencies, and safety assumptions. Cross-module changes require affected-owner coordination and lead review before adoption.

Record the tested commit, environment, inputs, commands, actual results, acceptance source, and remaining limitations. Use `TODO`, `IN_PROGRESS`, `STUDENT_IMPLEMENTED`, `TEST_PENDING`, `VERIFIED`, or `BLOCKED`; `VERIFIED` requires evidence. Prior lab success does not verify the final project. No CI or physical safety certification is implied by these templates.

## Safety, academic integrity, and resource protection

- Human students independently develop mathematics, algorithms, assignment source code, and substantive report answers. Agents may organize, tutor conceptually, inspect environments, explain errors, and document actual work. No agent-generated assignment solutions, code, pseudocode, automatic source repairs, or fabricated results.
- Agents must not publish robot motion commands, launch hardware controllers, change controller/safety settings, or execute physical motion. Physical work is student-operated under approved lab procedures. RViz alone does not prove collision safety.
- Preserve complete AI prompts and answers for the required submission; export the client conversation if the available archive is incomplete. Private transcripts never enter Git.
- Exclude restricted PDFs, unauthorized instructor source, historical labs, Gradescope metadata, secrets, and generated files. A private repository does not grant distribution permission. `.gitignore` does not remove already tracked content; review before every push.

## Contributions and reviews

Use the [contribution matrix](project_memory/CONTRIBUTION_MATRIX.md) to distinguish planned work, human-authored work, agent assistance, and verified outcomes. Do not infer contribution percentages from commit counts. Every PR identifies member/task, affected interfaces, verification evidence, resource review, and handoff changes using the [PR template](.github/PULL_REQUEST_TEMPLATE.md). Task and bug templates are under [.github/ISSUE_TEMPLATE](.github/ISSUE_TEMPLATE/).

## Navigation

- [Current state](project_memory/STATE.md) · [Latest handoff](project_memory/HANDOFF.md) · [Task register](project_memory/TASKS.md)
- [Issues](project_memory/ISSUES.md) · [Approved decisions](project_memory/DECISIONS.md) · [Verification](project_memory/VERIFICATION.md)
- [Resource inventory](project_memory/RESOURCE_INVENTORY.md) · [Gap analysis](project_memory/GAP_ANALYSIS.md) · [Project plan](project_memory/PROJECT_PLAN.md)
- [Environment status](environment/ENVIRONMENT_STATUS.md) · [AI archive index](ai_records/SESSION_INDEX.md)
