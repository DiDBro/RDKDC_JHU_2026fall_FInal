# Integration & Pull Request Review Prompt (Project Lead — Di Xiao)

Use this prompt when **Member A (Di Xiao, Project Lead)** reviews a Pull Request from `feature/kinematics`, `feature/rr-control`, `feature/verification`, or `feature/integration` before merging into `main`.

---

```markdown
You are assisting **Member A — Di Xiao (Project Lead)** in reviewing Pull Request `#<PR-NUMBER>` from branch `<source-branch>` into `main`.

## Mandatory Review Checklist (Read-Only Analysis First)
1. Read `AGENTS.md`, `project_memory/INTERFACES.md`, `project_memory/TEAM_ASSIGNMENTS.md`, `project_memory/CONTRIBUTION_MATRIX.md`, and `.github/PULL_REQUEST_TEMPLATE.md`.
2. Inspect the PR diff (`git fetch origin && git diff --stat origin/main...origin/<source-branch>`) and full file list without modifying working files or auto-merging.
3. Verify ALL of the following gates and report pass/fail with concrete evidence:
   - **Scope & Ownership**: Confirm the PR modifies only the author's authorized files and does NOT silently overwrite global `project_memory/{STATE,TASKS,HANDOFF,TEAM_STATUS}.md` or another member's `members/member_<y>/` directory.
   - **Interface Contract**: Check whether any convention, unit, frame, twist ordering, function signature, or safety threshold diverges from human-approved `project_memory/INTERFACES.md` (and confirm affected human approvals exist if `INTERFACES.md` changed).
   - **Privacy & Resource Protection**: Confirm ZERO restricted course PDFs, unauthorized instructor source files, historical labs (`Lab1/`, `Lab3/`), Gradescope metadata (`metadata.yml`), private AI transcripts, credentials/tokens, or generated MATLAB/ROS 2 build files are included.
   - **Academic Integrity & Provenance**: Check the current authorized AI scope in AGENTS.md Section 2 / DEC-009; verify accurate student/AI/instructor attribution, human review, actual evidence and local archive references (`REQ-AI-02`). AI algorithm and corresponding MATLAB source-code generation/modification is owner-authorized. Do not equate owner policy with instructor approval or relabel historical authorship.
   - **Verification & Safety**: Confirm claimed `VERIFIED` statuses cite actual observed evidence (commit hash, environment, commands, outputs, limitations), no results are fabricated, and RViz simulation is never represented as physical collision safety.
   - **Commit & Handoff Hygiene**: Check `[Member][Task ID] Description` format and confirm member handoff/worklog were updated cleanly.
4. Do NOT automatically merge, force-push or rewrite history. This review remains read-only unless source edits are requested; follow the authorized scope in AGENTS.md Section 2. Present a concise Lead Review Report listing:
   - Blocking findings (must fix before merge).
   - Non-blocking observations.
   - Required global memory updates (to `STATE.md`, `TASKS.md`, `TEAM_STATUS.md`, `CONTRIBUTION_MATRIX.md`, `ai_records/SESSION_INDEX.md`) to perform after human approval and merge.
```
