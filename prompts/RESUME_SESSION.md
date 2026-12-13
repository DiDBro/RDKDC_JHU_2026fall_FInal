# Resume Session Prompt (Cross-Agent Sequential Handoff)

Use this prompt when resuming work in an existing member workspace after switching AI providers or starting a fresh chat (after confirming the outgoing agent has stopped).

---

```markdown
Resume my existing RDKDC Final Project session in this isolated workspace.

- **My Member Identity**: <Member A (Di Xiao) | Member B (Chuhan Zhang) | Member C (Zixuan Chen) | Member D (Ruihan Zhang)>
- **My Assigned Branch**: <feature/integration | feature/kinematics | feature/rr-control | feature/verification>
- **Outgoing Agent Confirmed Stopped**: Yes

## Startup Instructions
1. Read `AGENTS.md`, `project_memory/COLLABORATION_PROTOCOL.md`, `project_memory/TEAM_ASSIGNMENTS.md`, `project_memory/INTERFACES.md`, `project_memory/STATE.md`, and `project_memory/HANDOFF.md`.
2. Read my member work package and memory files: `members/member_<x>/{WORK_PACKAGE,STATE,TASKS,HANDOFF,WORKLOG}.md`.
3. Verify `git branch --show-current`, `git status --short --branch`, `git log --oneline -n 5`, and `git fetch origin` (do NOT reset, force-push, or silently resolve divergent history).
4. Reuse verified findings from `project_memory/VERIFICATION.md` and `environment/ENVIRONMENT_STATUS.md`; do not re-scan the whole repository without cause.
5. Report in one concise summary:
   - Confirmed identity, branch, and sync status against `origin/<assigned-branch>` and `origin/main`.
   - Active task, immediate dependencies/blockers, and any uncommitted local edits.
   - Proposed next step within my authorized file scope.
6. Wait for my go-ahead before editing files. Follow `AGENTS.md` Section 2 (`DEC-012` full AI permissions) and Robot Safety (`AGENTS.md` Sec. 8) rules strictly.
```
