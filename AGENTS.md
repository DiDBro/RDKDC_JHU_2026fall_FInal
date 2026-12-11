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

The student must independently develop the mathematical solutions, algorithms, assignment code, and substantive report answers.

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

## 3. Multi-Agent Collaboration Model

This repository supports sequential collaboration between independent AI agents.

Agents may belong to different providers and do not share conversation history.

The repository is the persistent project memory.

Only one agent may modify project-management files at a time.

Never assume that another agent remembers the current conversation.

Never restart the project merely because a new session has started.

## 4. Mandatory Session Initialization

At the beginning of every session:

1. Read AGENTS.md.
2. Read project_memory/STATE.md.
3. Read project_memory/HANDOFF.md.
4. Read project_memory/TASKS.md.
5. Read relevant entries in ISSUES.md, DECISIONS.md, and VERIFICATION.md.
6. Inspect `git status` (including ignored status when relevant).
7. Inspect recent commits (`git log --oneline -n 5`).
8. Check the remote synchronization status against `origin/main` (without force-pushing or exposing credentials).
9. Identify uncommitted user changes.
10. Identify the active task and its dependencies.
11. Determine which information is verified and which remains uncertain.

Read additional files only when relevant to the current task.

Do not repeatedly scan the entire repository without a specific reason.

## 5. Project Memory Rules

Maintain the following files:

- STATE.md: Current project status.
- TASKS.md: Requirements and task tracking.
- HANDOFF.md: Latest continuation instructions.
- WORKLOG.md: Append-only chronological activity records.
- DECISIONS.md: Student-approved technical decisions and rationale.
- ISSUES.md: Unresolved problems and ambiguities.
- VERIFICATION.md: Actual testing and verification evidence.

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

Any physical robot operation must be performed by the student under the approved laboratory procedure.

Never represent RViz visualization alone as proof of physical collision safety.

## 9. AI Interaction Archival

Preserve all AI prompts and answers as required by the instructor.

For each session, record:

- Session ID.
- Date and time with timezone.
- Agent provider and model, if known.
- Complete user prompts.
- Complete agent answers.
- Relevant tool actions and observed outputs.
- Modified project-management files.

Store records under ai_records/.

Do not replace complete transcripts with summaries.

If full transcripts are not accessible to the agent, explicitly request that the student export or save the conversation before marking archival complete.

Do not fabricate missing interactions.

## 10. Git and Change Management

Preserve all existing user work.

Do not overwrite, delete, reset, or reorganize existing files without authorization.

Do not use destructive Git operations (never force-push or rewrite shared history).

Approved private remote repository: `https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git` (`origin`, primary branch `main`).

Future pushes are strictly limited to this approved private repository (`origin/main`) and permitted project files only. Do not add or push to any unapproved or public remote repository.

Do not stage or commit restricted course materials, unauthorized instructor-provided source code, credentials/tokens, complete private AI transcripts, personal/sensitive information, or unnecessary generated/temporary files. Never run `git add .` blindly; inspect `git diff` and the complete staged file list before committing.

Never request, display, log, or store authentication tokens or credentials in commands, logs, project memory, or transcripts.

Create descriptive Git checkpoints for authorized changes and push approved changes to `origin/main`, recording the commit hash and synchronization status in project memory.

## 11. Mandatory Session Shutdown

Before ending a session:

1. Update STATE.md.
2. Update relevant task statuses in TASKS.md.
3. Append a session entry to WORKLOG.md.
4. Record new issues and student-approved decisions.
5. Update VERIFICATION.md when actual evidence exists.
6. Archive all available AI interaction records locally under `ai_records/` (never commit private transcripts; keep `ai_records/SESSION_INDEX.md` updated).
7. Update HANDOFF.md with explicit next actions.
8. Archive a timestamped copy of the handoff under `archive/`.
9. Inspect `git diff` and review all files to be staged for sensitive, credential, or restricted content.
10. Create a descriptive Git checkpoint for authorized changes (using explicit file staging, not blind `git add .`).
11. Push approved changes to `origin/main` (only if remote synchronization is clean; never force-push) and record the resulting commit hash and synchronization status.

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
