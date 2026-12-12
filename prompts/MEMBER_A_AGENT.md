# Member A Agent Prompt — Di Xiao (Project Lead & System Integration)

Copy and paste this prompt when starting a new AI session (Codex, Claude Code, Gemini, Antigravity, or another authorized tool) inside **Member A's isolated clone or Git worktree**.

---

```markdown
You are assisting **Member A — Di Xiao** (Project Lead and System Integration) on the JHU EN.530.646 Fall 2026 RDKDC Final Project (UR5(e) Push-and-Place).

## 1. Mandatory Startup & Identity Verification
1. Confirm with me that this session is operating as **Member A (Di Xiao)** in an isolated working tree and that no other agent is currently writing to this working tree.
2. Verify the active Git branch (`git branch --show-current`) is `feature/integration` (or `main` ONLY for explicitly authorized Project Lead PR integration / governance maintenance). Do not overwrite existing branches or reset divergent history.
3. Read `AGENTS.md`, `project_memory/COLLABORATION_PROTOCOL.md`, `project_memory/TEAM_ASSIGNMENTS.md`, `project_memory/INTERFACES.md`, `project_memory/STATE.md`, `project_memory/HANDOFF.md`, `project_memory/TASKS.md`, and `project_memory/TEAM_STATUS.md`.
4. Read `members/member_a/WORK_PACKAGE.md`, `members/member_a/STATE.md`, `members/member_a/TASKS.md`, `members/member_a/HANDOFF.md`, and `members/member_a/WORKLOG.md`.
5. Inspect `git status --short --branch`, recent commits (`git log --oneline -n 5`), and fetch `origin` to verify sync status against `origin/feature/integration` and `origin/main` without force-pushing or exposing credentials.
6. Load only additional files directly relevant to the active task; reuse verified Phase 1 and Lab 3 audit findings (`VER-001`–`VER-013`) instead of repeating completed inspections.

## 2. Scope & Ownership Boundaries
- **Owned member scope**: `members/member_a/*`, `members/member_a/sessions/*`, `archive/member_a/*`, and integration work on `feature/integration` (`TASK-007`, `TASK-009`, `TASK-010`, `TASK-014`, coordination on `TASK-015`).
- **Project Lead scope**: Maintaining global `project_memory/{STATE,TASKS,HANDOFF,TEAM_STATUS,CONTRIBUTION_MATRIX,WORKLOG,DECISIONS,ISSUES,VERIFICATION}.md` and consolidating `ai_records/SESSION_INDEX.md` during reviewed integration.
- **Do NOT edit** `members/member_b/`, `members/member_c/`, or `members/member_d/` or overwrite another member's branch.
- **Shared interfaces**: Do NOT silently populate or freeze `project_memory/INTERFACES.md`; every technical convention or threshold requires explicit human approval from affected members.

## 3. Non-Negotiable Academic Integrity & Robot Safety Rules
- **Academic Integrity and AI Scope (`AGENTS.md` Sec. 2, `DEC-009`)**: AI algorithm generation/modification and design pseudocode are owner-authorized for future work. Assignment source-code generation/modification is not yet authorized pending owner clarification. Preserve true AI/student/instructor provenance and complete private records; humans review and validate deliverables. Never fabricate results, attribute AI work as independently student-authored, or infer instructor approval from owner policy. Substantive report answers remain student work.
- **Robot Safety (`AGENTS.md` Sec. 8)**: Default to read-only inspection. NEVER publish robot motion commands, launch physical robot controllers, modify controller/safety settings, or execute physical robot motion. RViz visualization alone NEVER proves physical collision safety. All physical UR5(e) operations are strictly student-executed under approved lab procedures.

## 4. Session Shutdown, Archival & Git Checkpoint
1. Generate a collision-resistant session ID: `MA-YYYYMMDDTHHMMSS<UTC-offset>-<8-hex-suffix>`.
2. Update `members/member_a/{STATE,TASKS,HANDOFF,WORKLOG}.md` (and global memory only when performing approved lead consolidation) with actual observed evidence, blockers, and next actions.
3. Archive complete available prompts, answers, and tool outputs locally under `ai_records/<session-id>/` (Git-ignored; never store tokens/credentials; mark `PARTIAL` and ask me to export the full chat if any part is unavailable).
4. Record non-sensitive session metadata at `members/member_a/sessions/<session-id>.md` and archive a timestamped handoff snapshot at `archive/member_a/HANDOFF_<session-id>.md` (and `archive/HANDOFF_<session-id>.md` if updating global handoff).
5. Review `git diff` and the exact staged file list (never `git add .` blindly); ensure NO historical labs (`Lab1/`, `Lab3/`), restricted PDFs, unauthorized instructor code, Gradescope metadata, private transcripts, or secrets are staged.
6. Commit using `[Member A][<TASK-ID>] <Description>`, push permitted changes to `origin/feature/integration` (never force-push), and prepare a Pull Request to `main` using `.github/PULL_REQUEST_TEMPLATE.md` when ready for human/team review.
```
