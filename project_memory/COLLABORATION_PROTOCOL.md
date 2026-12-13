# Collaboration Protocol

## Governance and isolation

`AGENTS.md` is authoritative. Four member slots are provisional; the owner approves identities, lead, responsibilities, branch assignments, and file scopes in `TEAM_ASSIGNMENTS.md`. Branch names alone confer no ownership. The lead maintains global project memory and integrates reviewed changes. Members own their respective memory after identity confirmation.

Use separate clones or isolated Git worktrees. Only one agent may write any given working tree at a time, including code and memory. Stop and hand off the outgoing agent before starting another. Never edit another member's working tree. Worktrees share Git refs and configuration: coordinate Git operations affecting those shared objects. Do not check out the same branch in two worktrees or use force options to bypass that restriction.

For an already-existing local assigned branch, an example isolated worktree is:

```bash
git worktree list
git worktree add ../rdkdc-kinematics feature/kinematics
```

Use that example only after the owner assigns that branch and confirms it is not already checked out elsewhere. Separate clones are also supported.

## Start each session

1. Identify the member, assigned branch, approved task/file scope, and outgoing-agent handoff. If ownership is unknown, perform read-only recovery and request the missing identity; do not guess.
2. Read global `AGENTS.md`, `STATE.md`, `HANDOFF.md`, `TASKS.md`, `TEAM_ASSIGNMENTS.md`, `TEAM_STATUS.md`, and `INTERFACES.md`; read your member's four memory files. Read relevant issues, decisions, and verification entries.
3. Inspect `git status --short --branch`, recent commits, and remote refs. Fetch `origin` without pruning or resetting. Compare assigned branch, upstream, and `origin/main`. Preserve existing edits.
4. With a clean working tree, fast-forward from the assigned remote branch when possible. If history diverges, coordinate; never reset, force-push, or silently resolve conflicts.
5. Reuse verified findings. Inspect only relevant changed resources; do not restart completed environment/resource work.

## Session and task identifiers

Use `<member-prefix>-YYYYMMDDTHHMMSS<UTC-offset>-<unique-suffix>` for sessions, for example `MB-20261211T160000+0800-a81f03c2`. Prefixes are `MA`, `MB`, `MC`, `MD`; use `OWNER` only for expressly authorized owner-level maintenance with no member assignment. Generate a new unique suffix for each session, record the timezone, provider/model if known, branch and starting commit. Do not rename or reuse S001–S008.

Use globally unique member task IDs such as `MB-ONBOARD-001`, linked to a global task or explicit owner requirement. Do not reuse retired IDs. Statuses are `TODO`, `IN_PROGRESS`, `STUDENT_IMPLEMENTED`, `TEST_PENDING`, `VERIFIED`, `BLOCKED`.

## Shared interfaces and cross-module work

`INTERFACES.md` remains unfilled until humans decide and approve its contents. Before a cross-module change, identify affected owners, document the proposed contract revision, coordinate dependent work, and obtain lead/affected-human approval through a PR. Do not silently change units, frame conventions, function signatures, dependencies, or safety assumptions. Agents may generate/modify algorithms, corresponding MATLAB source code and design pseudocode under AGENTS.md Section 2 / DEC-009 within assigned task/file scope. Human approval is still required before adopting shared contracts. Record AI provenance and actual verification; owner authorization is distinct from instructor permission.

Members place progress, issue/decision proposals, and test evidence in their own memory or permitted member session notes. They do not overwrite global state or another member's memory. The lead consolidates approved facts into global state, team status, contribution matrix, and session index. Shared files and interfaces require review even when the lead authors the change; arrange an affected-member or owner review.

## Daily Git and review workflow

- `main` is the reviewed integration baseline. Develop on the assigned feature branch. The branch pool is `feature/integration`, `feature/kinematics`, `feature/rr-control`, `feature/verification`.
- Fetch and inspect before synchronizing. Use fast-forward-only updates from your own upstream on a clean working tree. Bring reviewed `origin/main` changes into your branch through a coordinated merge; inspect conflicts and stop for human coordination instead of automatically selecting either side.
- Inspect working and staged diffs, the entire staged file list, and existing tracked content. Explicitly stage permitted paths. `.gitignore` is preventive only; it does not remove tracked sensitive content.
- Commit format: `[Member][Task ID] Description`. Example: `[Member B][MB-ONBOARD-001] Record workspace handoff`. Owner maintenance uses `[Owner][TASK-017] ...` without attributing work to an unassigned member.
- Push only the explicitly assigned branch to the approved `origin` (public by owner decision DEC-010; publish only reviewed non-sensitive management/collaboration files); never force-push, rewrite shared history, delete/reset others' work, or overwrite existing remote branches.
- Open a PR to `main` with scope, provenance, interface impact, actual verification, remaining risks, and updated member handoff. Use the PR template. The lead and affected owners review before integration. No unreviewed direct pushes, automatic merges, or automatic conflict resolution.
- The current owner-authorized infrastructure bootstrap is the sole documented direct-to-main exception (DEC-006). It does not authorize future bypasses.
- No server-side branch protection has been verified or configured. Workflow documents do not establish GitHub enforcement. Permission changes, invitations and access controls require separate owner authorization.

## Resource and verification rules

Keep instructor PDFs, unauthorized course source, historical lab/homework folders and bundles, Gradescope metadata, private transcripts, credentials, and generated files out of Git. Use local ignored folders for restricted resources. Never upload them to external services. Repository visibility (private or public) does not override distribution restrictions. If tracked content is questionable, preserve history and request an owner decision; do not silently delete or rewrite it.

Record each check's task, exact tested commit, environment, commands/actions, input provenance, observed output, acceptance source, and limitations. `VERIFIED` requires supporting evidence. Distinguish static inspection, simulation, and physical observation. No fabricated results; RViz alone never proves physical collision safety. All physical operation is student-only under approved lab procedures. Agents do not launch hardware controllers, publish motion, or modify safety settings.

## Shutdown and handoff

1. Update your member state, tasks, handoff, and append-only worklog with completed/remaining work, dependencies, changed files, checks, issues, and Git checkpoint.
2. Save complete available prompts, answers, and relevant tool actions locally at `ai_records/<session-id>/`. Never put full transcripts into a tracked file. If any material is missing/truncated, mark PARTIAL and ask the student to export/save the chat; summaries are not substitutes.
3. Create permitted metadata at `members/<member>/sessions/<session-id>.md` with provider/model, timezone, task IDs, modified paths, evidence references, archive completeness and checkpoint (no transcript text). The lead consolidates `ai_records/SESSION_INDEX.md` to avoid concurrent edits.
4. Archive member handoffs at `archive/<member>/HANDOFF_<session-id>.md`; global owner/lead handoffs use distinct session-qualified filenames. Never overwrite an older snapshot.
5. Review, explicitly stage and commit authorized files; push the assigned branch if authorized and safe. Verify remote hashes and record the result, or accurately document the blocker.
6. Stop the writer. The next agent resumes from the handoff, not from assumed chat memory. Report what changed, actual evidence, open issues, next actions, Git sync and archival completeness.
