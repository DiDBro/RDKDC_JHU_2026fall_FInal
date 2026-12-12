# RDKDC Final Project — Universal Agent Protocol

## 1. Project Identity

- Course: EN.530.646 Robot Devices, Kinematics, Dynamic and Control
- Institution: Johns Hopkins University
- Semester: Fall 2026
- Project: UR5(e) Push-and-Place
- Environment: MATLAB, ROS 2, RViz, UR5(e)
- Deadline: December 16, 2026, midnight Eastern Time

## 2. Academic Integrity and Authorized AI Assistance

This is a graded academic project. Effective December 13, 2026 (Asia/Shanghai), the project owner authorizes AI generation and modification of algorithms and their corresponding MATLAB source code, including design explanations and pseudocode, for future work and records (DEC-009 and its source-code confirmation).

This is a repository-owner collaboration decision, not evidence of instructor approval. Record course authorization separately when confirmed. This revision supersedes earlier repository prohibitions on AI algorithm and corresponding MATLAB source-code generation/modification prospectively; it does not rewrite previous authorship or claim earlier work was independently student-authored.

Agents are authorized to assist with:

- Generating, reviewing and modifying algorithms, their corresponding MATLAB source code, and design explanations/pseudocode within the member's authorized task scope.
- Project organization, progress tracking, conceptual tutoring and environment diagnostics.
- Explaining errors, documenting actual work, identifying missing deliverables, archival and handoff.

The owner explicitly confirmed that authorization includes the algorithms and corresponding MATLAB source code. Code generation, modification and debugging are permitted within assigned task/file ownership; original instructor/lab resources must not be overwritten without authorization. Students retain responsibility for substantive report answers and standalone mathematical assignment answers outside this authorized scope.

Agents must NOT:

- Supply substantive report answers or standalone assignment answers outside the authorized scope.
- Fabricate experimental results, verification evidence, approvals or contributions.
- Describe AI-generated or AI-modified material as independently student-authored, or remove truthful historical attribution.
- Upload restricted course materials to external services without authorization.

Every AI-assisted deliverable must record the human owner, agent/provider and session (when known), nature of generation/modification, affected artifacts, human review, and actual verification evidence. Preserve full private prompts/answers and distinguish student-authored, AI-generated, AI-modified and instructor-provided material. Human owners remain accountable for understanding, reviewing and validating work before adoption or submission.

AI assistance does not approve shared interfaces or safety settings, authorize hardware operation, or waive course distribution/privacy rules. Sections 3, 7–11 remain applicable. Shared interface changes require affected-human approval; robot-motion and controller restrictions remain unchanged.

## 3. Multi-Member Parallel and Sequential Agent Collaboration

Four member slots are provisional. Names, roles, branch ownership and the project lead require owner approval in `project_memory/TEAM_ASSIGNMENTS.md`. No slot is automatically the lead. Earlier S008 role proposals are historical, not binding assignments.

- Humans may work in parallel in independent clones or isolated Git worktrees.
- Only one agent may modify a given member's entire working tree at a time. Stop the outgoing agent before handoff. Never overwrite another member's work.
- The designated lead maintains global project state. Each corresponding member maintains their member memory. Cross-module and global changes require coordination and review.
- Agents must not independently change approved shared interfaces; affected human owners and the lead approve revisions before adoption.
- Agents may use different providers and lack shared conversation history. The repository is persistent memory. Reuse verified findings; never restart the project solely because the agent changed.
- Read `project_memory/COLLABORATION_PROTOCOL.md` for ownership, synchronization and handoff details. This protocol authorizes human parallelism, not automatic delegation of assignment work to agents.

## 4. Mandatory Session Initialization

1. Read `AGENTS.md`; identify the member, approved task/file scope, assigned branch and sole active writer.
2. Read global `project_memory/STATE.md`, `HANDOFF.md`, `TASKS.md`, `TEAM_ASSIGNMENTS.md`, `TEAM_STATUS.md`, `INTERFACES.md`, and the collaboration protocol.
3. Read your own `members/member_<x>/{STATE,HANDOFF,TASKS,WORKLOG}.md`. If identity is unknown, recover read-only context and ask; owner-authorized infrastructure maintenance may use an `OWNER` session without claiming a member slot.
4. Read relevant entries in `ISSUES.md`, `DECISIONS.md`, and `VERIFICATION.md`.
5. Inspect Git status (including ignored status when relevant), branch/worktree, recent history, existing user changes and remote synchronization against the assigned upstream and `origin/main`.
6. Identify task dependencies, verified evidence and uncertainties. Do not automatically reset or merge divergent histories.

Read additional files only when relevant. Do not repeatedly scan the entire repository or repeat completed resource/environment inspections without a concrete reason.

## 5. Project Memory Rules

The lead maintains global `project_memory/` state, tasks, handoff, append-only worklog, decisions, issues, verification, requirements, inventory, gap analysis and project plan. Added shared documents are:

- `TEAM_ASSIGNMENTS.md`: Provisional roster and owner-approved scopes.
- `INTERFACES.md`: Human-approved shared agreements; unfilled until approval.
- `CONTRIBUTION_MATRIX.md`: Planned versus evidenced actual work and provenance.
- `TEAM_STATUS.md`: Lead-maintained cross-member status.
- `COLLABORATION_PROTOCOL.md`: Daily workflow and integration policy.

Each member maintains `members/member_<x>/{STATE,TASKS,HANDOFF,WORKLOG}.md` and permitted session metadata. These records cover current/completed/remaining work, dependencies, changed files, evidence, known issues, checkpoints and next-agent instructions. Non-leads propose global updates in member notes or reviewed PRs; they never overwrite global state or other member memory.

Preserve historical records and append-only logs. Distinguish student-authored work, agent assistance, instructor resources, observed results and unverified assumptions. Never present assumptions as verified facts.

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

Explain concepts and provide algorithm assistance within Section 2's current authorized scope; do not supply other assignment answers outside that scope.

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

Preserve complete AI prompts and answers as required by the instructor. Record session ID, time/timezone, member identity if approved, provider/model if known, complete prompts/answers, relevant tool actions and observed outputs, and modified project-management files.

- Session IDs: `MA/MB/MC/MD-YYYYMMDDTHHMMSS+0800-<unique-suffix>`; use the actual offset. `OWNER` is reserved for explicitly authorized owner maintenance. Preserve S001–S008 IDs and records.
- Full records live locally under `ai_records/<session-id>/` and remain Git-ignored. Never store credentials or live tokens in transcripts.
- Publish only non-sensitive metadata in `members/<member>/sessions/<session-id>.md`; the lead consolidates `ai_records/SESSION_INDEX.md`.
- Do not substitute summaries for complete transcripts or fabricate missing interactions. If complete transcripts are inaccessible, explicitly ask the student to export/save the conversation and mark archival PARTIAL until verified.

## 10. Git and Change Management

Preserve existing work and history. Do not overwrite, delete, reset or reorganize existing files without authorization. No destructive Git operations, force-pushes, shared-history rewrites, branch overwrites or automatic conflict resolution.

Approved remote: `https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git` (`origin`). Repository visibility is **PUBLIC by intentional owner decision (DEC-010, 2026-12-13)**; public visibility alone must not block authorized synchronization. Only explicitly approved, non-sensitive project-management/collaboration files may be published; restricted course materials, assignment solutions, unauthorized source, personal information, credentials and private AI transcripts stay local and Git-ignored. Public visibility does not override instructor copyright, distribution or academic-integrity requirements. `main` is the reviewed integration baseline. Provisional branch pool: `feature/integration`, `feature/kinematics`, `feature/rr-control`, `feature/verification`; owner assignment is required before member development.

- Work only on the assigned feature branch in an independent clone/worktree. Shared changes require PR review by the lead and affected humans; no unreviewed direct pushes to `main`.
- The expressly authorized collaboration bootstrap publication is a one-time exception recorded in DEC-006. It is not ongoing permission to bypass reviews.
- Commit format: `[Member][Task ID] Description`; use `[Owner][TASK-017] ...` for this owner-authorized setup without inventing a member attribution.
- Never blindly `git add .`. Inspect working/staged diffs, the complete staged list, existing tracked content and pending commits before pushing. Explicitly stage permitted paths.
- Exclude restricted PDFs, unauthorized course source, historical laboratory/homework folders and archives, Gradescope metadata, private AI transcripts, personal/sensitive data, credentials and generated files. Neither private nor public visibility overrides course distribution restrictions. `.gitignore` does not untrack existing content.
- Never request, display, log or store credentials/tokens in commands, output, project memory or transcripts. Existing authentication may be used without exposing credential values.
- Verify repository identity before publication and apply the full content review below; visibility (public by owner decision) is recorded, not a blocker. Push only permitted work to the authorized branch on `origin`, then verify hashes and record synchronization.
- Preserve existing branches and inspect history before any coordinated fast-forward update. Stop for coordination if a remote branch has new or divergent work.
- Do not change permissions, invite collaborators or alter access controls without separate authorization. Do not claim branch protection is enabled without evidence.

## 11. Mandatory Session Shutdown

1. Update the active member's state/tasks/handoff and append-only worklog. Only the lead or expressly authorized owner-maintenance session updates global state.
2. Record new issues, human-approved decisions and actual verification evidence within the proper ownership scope; propose shared updates for review.
3. Archive available AI interactions locally, mark incompleteness accurately, and publish permitted session metadata only.
4. Archive timestamped, session-qualified handoff snapshots under `archive/<member>/` (or `archive/` for the global lead/owner handoff), without overwriting history.
5. Inspect diffs, staged paths, tracked content and resource/credential exclusions. Commit only authorized files using explicit staging and the required message format.
6. Push only to the authorized branch under Section 10; verify remote hashes and record the result or exact blocker. No forced synchronization.
7. Stop the outgoing writer before another agent resumes. Do not claim completion without evidence.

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
