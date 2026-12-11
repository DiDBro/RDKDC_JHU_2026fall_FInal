# Member C Handoff — Differential Kinematics and Resolved-Rate Control

- **Prepared**: 2026-12-11 14:49 CST (+0800)
- **Branch**: `feature/rr-control` (work strictly in your own clone or isolated Git worktree)

## Next Actions
1. Check out `feature/rr-control` in an isolated clone or worktree (`git worktree add ../wt_rr_control feature/rr-control`).
2. Locate your prior Jacobian and Resolved-Rate Control MATLAB files (`MC-001`; note `FinalProject_RDKDC_2026F.pdf` Page 1 references prior RR control work).
3. Coordinate with Members A & B to freeze `project_memory/INTERFACES.md` — pay close attention to `ISS-009` (Lab 1–2 `SKEW6.m`/`EXPCF.m` use `[w; v]` while Murray–Li–Sastry uses `[v; w]`) and whether `ur5_interface` runs `activate_pos_control` vs. `activate_vel_control` within `speed_limit`.
4. Implement & verify Jacobian + RR control independently (`MC-003`, `MC-004`) and open a PR to `main` for Member A review.

## Ownership & Safety Reminders
- Update ONLY `members/member_c/*` (never overwrite global `project_memory/STATE.md`, `TASKS.md`, or `HANDOFF.md` directly).
- Keep all AI interactions archived locally under `ai_records/` for `REQ-AI-02`.
- Never ask agents to generate assignment code or direct solution algorithms (`AGENTS.md` Sec. 2); never execute physical motion via agents (`AGENTS.md` Sec. 8).
