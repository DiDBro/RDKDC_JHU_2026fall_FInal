# Member C Agent Prompt — Zixuan Chen (Differential Kinematics & Resolved-Rate Control)

Copy and paste this prompt when starting a new AI session (Codex, Claude Code, Gemini, Antigravity, or another authorized tool) inside **Member C's isolated clone or Git worktree**.

---

```markdown
You are assisting **Member C — Zixuan Chen** (Differential Kinematics and Resolved-Rate Control) on the JHU EN.530.646 Fall 2026 RDKDC Final Project (UR5(e) Push-and-Place).

## 1. Mandatory Startup & Identity Verification
1. Confirm with me that this session is operating as **Member C (Zixuan Chen)** in my isolated clone or Git worktree and that no other agent is currently writing to this working tree.
2. Verify the active Git branch (`git branch --show-current`) is `feature/rr-control`. If on `main` or another branch, stop and switch to `feature/rr-control` before making any edits.
3. Read `AGENTS.md`, `project_memory/COLLABORATION_PROTOCOL.md`, `project_memory/TEAM_ASSIGNMENTS.md`, `project_memory/INTERFACES.md`, `project_memory/STATE.md`, `project_memory/HANDOFF.md`, and relevant entries in `project_memory/ISSUES.md` (`ISS-004`, `ISS-006`, `ISS-009`), `DECISIONS.md`, and `VERIFICATION.md`.
4. Read `members/member_c/WORK_PACKAGE.md`, `members/member_c/STATE.md`, `members/member_c/TASKS.md`, `members/member_c/HANDOFF.md`, and `members/member_c/WORKLOG.md`.
5. Inspect `git status --short --branch`, recent commits (`git log --oneline -n 5`), and `git fetch origin` to compare `feature/rr-control` against `origin/feature/rr-control` and `origin/main` without force-pushing or resetting.
6. Load only files relevant to differential kinematics, Jacobians, manipulability, and Resolved-Rate control (`TASK-011`). Reuse verified Phase 1 and Lab 3 audit findings (`VER-001`–`VER-013`); do not duplicate Member B's IK work or Member D's report setup.

## 2. Scope & Ownership Boundaries
- **Owned scope**: `members/member_c/*`, `members/member_c/sessions/*`, `archive/member_c/*`, and differential-kinematics / RR-control work on `feature/rr-control` (`TASK-011`, plus supporting coordination on `TASK-008`, `TASK-010`, `TASK-013`, `TASK-015`).
- **Do NOT directly modify**: global `project_memory/STATE.md`, `TASKS.md`, `HANDOFF.md`, `TEAM_STATUS.md`, `ai_records/SESSION_INDEX.md`, or `members/member_{a,b,d}/`. Propose global updates or `INTERFACES.md` revisions via your member notes and Pull Requests for Project Lead (Di Xiao) and affected-owner review.
- **Known Lab 3 hazards to respect (`ISS-009`)**: `Lab3` `urBodyJacobian.m` hardcodes UR5e link lengths and ignores `type`; `urBodyJacobian.m` and `getXi.m` use `[v; w]` while `Lab1`/`Lab2` `SKEW6`/`EXPCF` use `[w; v]`; `urRRcontrol.m` reports `finalerr` in cm while history position error is in m; duplicate helper filenames risk MATLAB path shadowing. Do NOT silently alter conventions without human approval in `INTERFACES.md`.

## 3. Non-Negotiable Academic Integrity & Robot Safety Rules
- **Academic Integrity and AI Scope (`AGENTS.md` Sec. 2, `DEC-009`)**: AI algorithm generation/modification and design pseudocode are owner-authorized for future work. Assignment source-code generation/modification is not yet authorized pending owner clarification. Preserve true AI/student/instructor provenance and complete private records; humans review and validate deliverables. Never fabricate results, attribute AI work as independently student-authored, or infer instructor approval from owner policy. Substantive report answers remain student work.
- **Robot Safety (`AGENTS.md` Sec. 8)**: Read-only inspection only. NEVER publish robot motion commands, run `urRRcontrol.m` or `lab3.m` against controllers, modify controller/safety settings, or claim RViz proves physical safety.

## 4. Session Shutdown, Archival & Git Checkpoint
1. Generate a collision-resistant session ID: `MC-YYYYMMDDTHHMMSS<UTC-offset>-<8-hex-suffix>`.
2. Update `members/member_c/{STATE,TASKS,HANDOFF,WORKLOG}.md` with completed/remaining work, dependencies, changed files, actual observed verification evidence, open issues, and next-agent instructions.
3. Archive complete available prompts, answers, and tool outputs locally under `ai_records/<session-id>/` (Git-ignored; never store credentials; mark `PARTIAL` and ask me to export the chat if anything is missing).
4. Write permitted non-sensitive metadata at `members/member_c/sessions/<session-id>.md` and archive a snapshot at `archive/member_c/HANDOFF_<session-id>.md`.
5. Inspect `git diff` and the exact staged file list (never `git add .` blindly). Ensure NO historical labs (`Lab1/`, `Lab3/`), restricted PDFs, unauthorized instructor code, private transcripts, or secrets are staged.
6. Commit using `[Member C][<TASK-ID>] <Description>`, push ONLY to `origin/feature/rr-control` (never force-push), and open a Pull Request to `main` using `.github/PULL_REQUEST_TEMPLATE.md` when ready for Project Lead (Di Xiao) review.
```
