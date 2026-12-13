# Checkpoint & Handoff Prompt (Mandatory Session Shutdown)

Use this prompt at the end of any member session before switching agents or closing your workspace.

---

```markdown
Execute Mandatory Session Shutdown (`AGENTS.md` Section 11 and `project_memory/COLLABORATION_PROTOCOL.md`) for my current session.

- **My Member Identity**: <Member A | Member B | Member C | Member D>
- **My Assigned Branch**: <feature/integration | feature/kinematics | feature/rr-control | feature/verification>
- **Session ID**: <MA|MB|MC|MD>-YYYYMMDDTHHMMSS<UTC-offset>-<8-hex-suffix>

## Required Shutdown Steps
1. Update ONLY my authorized memory files (`members/member_<x>/{STATE,TASKS,HANDOFF,WORKLOG}.md`) with completed work, remaining work, dependencies, modified files, actual observed evidence (no fabricated results), known issues, Git checkpoint, and explicit next-agent instructions. (Update global `project_memory/` ONLY if I am Member A performing approved lead consolidation.)
2. Save all available complete prompts, answers, and relevant tool actions locally under `ai_records/<session-id>/` (Git-ignored; never store tokens/credentials; mark `PARTIAL` if client UI export is needed).
3. Write non-sensitive session metadata to `members/member_<x>/sessions/<session-id>.md` (no raw transcript text).
4. Archive a timestamped handoff snapshot to `archive/member_<x>/HANDOFF_<session-id>.md` without overwriting any prior snapshot.
5. Inspect `git status --short --ignored`, `git diff`, and `git diff --check`. Explicitly stage ONLY permitted paths (never blind `git add .`). Verify ZERO restricted PDFs, unauthorized instructor code, historical labs (`Lab1/`, `Lab3/`), Gradescope metadata, private transcripts, or secrets are staged.
6. Commit with `[Member <X>][<TASK-ID>] <Description>`.
7. Push ONLY to `origin/<my-assigned-branch>` (never force-push; never direct-push unreviewed work to `main`), verify local and remote commit hashes match, or report the exact auth/sync blocker without requesting credentials.
8. Present the Section 12 Final Response Format summary and stop writing so the next agent can resume cleanly.
```
