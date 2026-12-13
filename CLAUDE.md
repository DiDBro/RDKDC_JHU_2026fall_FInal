# Claude Agent Entry Point

Read and follow [AGENTS.md](AGENTS.md), the authoritative protocol, before acting.

1. Identify the approved member, branch, task scope and single active writer. Each human uses an independent clone or isolated worktree; agents hand off sequentially.
2. Read global state, handoff, tasks, team assignments/status, interfaces and [collaboration protocol](project_memory/COLLABORATION_PROTOCOL.md), then the active member's state/tasks/handoff/worklog. Read relevant issues, decisions and evidence; reuse verified findings.
3. Inspect Git status/history/upstream; preserve existing edits. Maintain only the assigned member scope. The lead owns global state; cross-module/interface changes require coordination and human review.
4. Follow the current full AI-assistance permissions in AGENTS.md Section 2 / DEC-012: AI generation, modification, debugging, analysis, and report/documentation drafting are fully owner-authorized. Record real verification honestly with no fabricated results. No autonomous physical robot motion commands, hardware launches or controller/safety changes.
5. Use member-specific session IDs, save complete private AI records locally, update member memory and archive the handoff. Mark incomplete transcripts PARTIAL and request client export.
6. Explicitly stage permitted files, use `[Member][Task ID] Description`, and push the assigned feature branch. Shared changes enter `main` through reviewed PRs. Never force-push, rewrite shared history or automatically resolve conflicts.

These instructions apply alongside `AGENTS.md`; do not duplicate technical decisions or infer role assignments. Owner-authorized bootstrap maintenance follows the documented exception in DEC-006.
