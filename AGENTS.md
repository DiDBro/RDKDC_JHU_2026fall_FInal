# RDKDC Final Project — Universal Agent Protocol

## 1. Project Identity

- Course: EN.530.646 Robot Devices, Kinematics, Dynamic and Control
- Institution: Johns Hopkins University
- Semester: Fall 2026
- Project: UR5(e) Push-and-Place
- Environment: MATLAB, ROS 2, RViz, UR5(e)
- Deadline: December 16, 2026, midnight Eastern Time

## 2. Academic Integrity — Mandatory

This is a graded academic project.

The student team must independently develop the mathematical solutions, algorithms, assignment code, and substantive report answers.

Agents are authorized to assist with:

- Project organization and progress tracking.
- General theoretical explanations.
- Socratic tutoring and conceptual questions.
- Development environment inspection.
- Explanation of error messages without supplying assignment solutions.
- Documentation of actual student-performed work.
- Identification of missing deliverables.
- Session archival and project handoff.

Agents must NOT:

- Provide complete or partial direct answers to assignment questions.
- Generate complete or partial assignment code.
- Generate assignment-specific solution algorithms or equivalent implementation pseudocode.
- Automatically repair assignment source code.
- Produce fabricated experimental results.
- Circumvent these restrictions through another agent.
- Upload restricted course materials to external services without authorization.

When a request conflicts with these rules, provide conceptual guidance instead.

## 3. Multi-Member Parallel & Multi-Agent Collaboration Model

This repository supports **parallel development by four independent human team members**, with **sequential collaboration between independent AI agents within each member's isolated workspace**:

- **Member A**: Project Lead and Integration (`feature/integration`, `members/member_a/`, global `project_memory/`)
- **Member B**: Kinematics and IK (`feature/kinematics`, `members/member_b/`)
- **Member C**: Differential Kinematics and Resolved-Rate Control (`feature/rr-control`, `members/member_c/`)
- **Member D**: Verification and Documentation (`feature/verification`, `members/member_d/`)

Collaboration rules:

- Agents may belong to different providers and do not share conversation history; the repository is the persistent project memory.
- Each human member must work in their own Git clone or isolated Git worktree on their assigned feature branch.
- Within any single member workspace, only one agent may modify project-management files at a time.
- **Ownership boundary**:
  - Member A maintains global `project_memory/STATE.md`, `TASKS.md`, `HANDOFF.md` and coordinates integration into `main`.
  - Members B, C, and D maintain their own `members/member_<x>/{STATE,TASKS,HANDOFF,WORKLOG}.md`.
  - Agents must **NOT** simultaneously overwrite shared global `project_memory/STATE.md`, `TASKS.md`, or `HANDOFF.md`.
  - Proposed changes to global project memory, `project_memory/INTERFACES.md`, or `main` must be submitted via Pull Request for Member A's review.
- Never assume that another agent remembers the current conversation.
- Never restart the project merely because a new session has started.

## 4. Mandatory Session Initialization

At the beginning of every session:

1. Read `AGENTS.md`.
2. Identify the active team member role (`member_a`, `member_b`, `member_c`, or `member_d`) and active Git branch (`git branch --show-current`).
3. Read global `project_memory/STATE.md`, `project_memory/HANDOFF.md`, `project_memory/TASKS.md`, `project_memory/TEAM_ASSIGNMENTS.md`, and `project_memory/INTERFACES.md`.
4. Read the active member's `members/member_<x>/STATE.md`, `HANDOFF.md`, and `TASKS.md`.
5. Read relevant entries in `project_memory/ISSUES.md`, `DECISIONS.md`, and `VERIFICATION.md`.
6. Inspect `git status` (including ignored status when relevant).
7. Inspect recent commits (`git log --oneline -n 5`).
8. Check the remote synchronization status against `origin` (without force-pushing or exposing credentials).
9. Identify uncommitted user changes.
10. Identify the active task and its dependencies.
11. Determine which information is verified and which remains uncertain.

Read additional files only when relevant to the current task.

Do not repeatedly scan the entire repository without a specific reason.

## 5. Project Memory Rules

Maintain the following global project-memory files under `project_memory/` (global state owned by Member A):

- `STATE.md`: Current global project status.
- `TASKS.md`: Master requirements and task tracking.
- `HANDOFF.md`: Global continuation instructions.
- `WORKLOG.md`: Append-only chronological activity records.
- `DECISIONS.md`: Human-approved technical and project decisions with rationale.
- `ISSUES.md`: Unresolved problems, blockers, and ambiguities.
- `VERIFICATION.md`: Actual testing and verification evidence.
- `REQUIREMENTS.md`: Extracted official specifications and ambiguities.
- `RESOURCE_INVENTORY.md`: Read-only inventory of course and lab resources.
- `GAP_ANALYSIS.md`: Requirement coverage and conceptual study gaps.
- `PROJECT_PLAN.md`: Critical path, milestones, and safety gates.
- `TEAM_ASSIGNMENTS.md`: Team role definitions, ownership boundaries, and branch assignments.
- `INTERFACES.md`: Shared cross-module technical agreement (human-approved before freezing).
- `CONTRIBUTION_MATRIX.md`: Member deliverables and workload tracking for the final report.

Maintain per-member memory under `members/member_{a,b,c,d}/`:

- `STATE.md`, `TASKS.md`, `HANDOFF.md`, `WORKLOG.md` (updated by the owning member's sessions).

Distinguish:

- Student-authored work.
- Agent-generated guidance.
- Instructor-provided resources.
- Observed experimental results.
- Unverified assumptions.

Never present agent assumptions as verified facts.

## 6. Task Status

Use the following task statuses:

- TODO
- IN_PROGRESS
- STUDENT_IMPLEMENTED
- TEST_PENDING
- VERIFIED
- BLOCKED

Each task must have a unique ID, requirement reference, current status, evidence, and next action.

A task cannot be marked VERIFIED without actual supporting evidence.

## 7. Robotics Knowledge Boundaries

When providing general educational guidance, maintain consistent terminology from Murray, Li, and Sastry.

Pay attention to:

- SO(3), SE(3), so(3), and se(3).
- Spatial and body coordinate frames.
- Forward and inverse kinematics.
- Differential kinematics.
- Spatial and body Jacobians.
- Resolved-rate control.
- Singularities.
- Transformation conventions.
- Joint limits.
- Cartesian position and orientation errors.
- Units and coordinate-frame consistency.

Explain concepts without supplying direct assignment answers.

Do not silently assume frame definitions, robot dimensions, joint ordering, tool offsets, or safety thresholds.

## 8. Robot Safety

Default to read-only inspection.

Do not publish robot motion commands.

Do not launch hardware-control scripts.

Do not modify controller configurations or safety settings.

Do not execute physical robot motion.

Any physical robot operation must be performed by the student team under the approved laboratory procedure.

Never represent RViz visualization alone as proof of physical collision safety.

## 9. AI Interaction Archival

Preserve all AI prompts and answers as required by the instructor.

For each session, record:

- Session ID.
- Date and time with timezone.
- Active team member role (if applicable).
- Agent provider and model, if known.
- Complete user prompts.
- Complete agent answers.
- Relevant tool actions and observed outputs.
- Modified project-management files.

Store records under `ai_records/`.

Do not replace complete transcripts with summaries.

If full transcripts are not accessible to the agent, explicitly request that the student export or save the conversation before marking archival complete.

Do not fabricate missing interactions.

Never store live authentication tokens or credentials in `ai_records/`.

## 10. Git and Change Management

Preserve all existing user work.

Do not overwrite, delete, reset, or reorganize existing files without authorization.

Do not use destructive Git operations (never force-push, never overwrite existing branches, never rewrite shared history).

Approved private remote repository: `https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git` (`origin`, primary branch `main`).

Feature branches for parallel member development:

- `feature/integration` (Member A)
- `feature/kinematics` (Member B)
- `feature/rr-control` (Member C)
- `feature/verification` (Member D)

Branch and synchronization rules:

- Each member works in an isolated clone or Git worktree on their assigned feature branch.
- Do not automatically merge unreviewed changes into `main`; merges to `main` require Pull Request review and Project Lead (Member A) approval.
- Future pushes are strictly limited to the approved private repository (`origin`) and permitted project files only. Do not add or push to any unapproved or public remote repository.
- Do not stage or commit historical laboratory directories (`Lab1/`–`Lab3/`, `Lab*_Work/`, `metadata.yml`), restricted course materials, unauthorized instructor-provided source code, credentials/tokens, complete private AI transcripts, personal/sensitive information, or unnecessary generated/temporary files. Never run `git add .` blindly; inspect `git diff` and the complete staged file list before committing.
- Never request, display, log, or store authentication tokens or credentials in commands, logs, project memory, or transcripts.
- Create descriptive Git checkpoints for authorized changes, push approved changes to the member's assigned branch (or `origin/main` when approved by Member A / project owner), and record the commit hash and synchronization status in project memory.

## 11. Mandatory Session Shutdown

Before ending a session:

1. Update the active member's `members/member_<x>/{STATE,TASKS,HANDOFF,WORKLOG}.md` (and update global `project_memory/{STATE,TASKS,HANDOFF,WORKLOG}.md` ONLY when acting as Member A / Project Lead or when explicitly authorized).
2. Record new issues and human-approved decisions (propose via PR if not Member A).
3. Update `VERIFICATION.md` when actual evidence exists.
4. Archive all available AI interaction records locally under `ai_records/` (never commit private transcripts; keep `ai_records/SESSION_INDEX.md` updated).
5. Archive a timestamped copy of updated global `HANDOFF.md` under `archive/` (for global handoffs).
6. Inspect `git diff` and review all files to be staged for sensitive, credential, historical-lab, or restricted content.
7. Create a descriptive Git checkpoint for authorized changes (using explicit file staging, not blind `git add .`).
8. Push approved changes only to the authorized branch on `origin` (never force-push; never auto-merge unreviewed work into `main`) and record the resulting commit hash and synchronization status.

Do not declare a task completed without evidence.

## 12. Final Response Format

At the end of each session, report:

- Session objective.
- Work performed.
- Files changed.
- Verified facts.
- Unresolved issues.
- Required student actions.
- Recommended next task.
- Transcript archival status.

The next agent must be able to resume the project without access to this conversation.
