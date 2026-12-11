# Member B Handoff — Kinematics and IK

- **Prepared**: 2026-12-11 14:49 CST (+0800)
- **Branch**: `feature/kinematics` (work strictly in your own clone or isolated Git worktree)

## Next Actions
1. Check out `feature/kinematics` in an isolated clone or worktree (`git worktree add ../wt_kinematics feature/kinematics`).
2. Locate missing Lab 3 / `urInvKin.m` / FK-vs-IK Test Function / Keating `[1]` files (`MB-001`; keep restricted/unauthorized instructor files Git-ignored).
3. Coordinate with Member A & C to fill in and sign off on `project_memory/INTERFACES.md` (especially `[w; v]` vs. `[v; w]` twist ordering and `base_link`/`tool0`/`pen_tip` transforms).
4. Once `INTERFACES.md` is approved, independently verify FK-vs-IK consistency (`MB-003`) and implement IK branch selection (`MB-004`), then open a PR to `main` using `.github/PULL_REQUEST_TEMPLATE.md`.

## Ownership & Safety Reminders
- Update ONLY `members/member_b/*` (never overwrite global `project_memory/STATE.md`, `TASKS.md`, or `HANDOFF.md` directly).
- Keep all AI interactions archived locally under `ai_records/` for `REQ-AI-02`.
- Never ask agents to generate assignment code or direct solution algorithms (`AGENTS.md` Sec. 2).
