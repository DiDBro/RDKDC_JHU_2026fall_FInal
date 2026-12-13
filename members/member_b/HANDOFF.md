# Member B — Handoff

Prepared: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0`

- **Assigned Member**: **Chuhan Zhang (CZ)** — Kinematics and Inverse Kinematics (`feature/kinematics`, owner-approved proposal pending Member B acknowledgement).
- **Work Package**: [`members/member_b/WORK_PACKAGE.md`](WORK_PACKAGE.md) · **Agent Prompt**: [`prompts/MEMBER_B_AGENT.md`](../../prompts/MEMBER_B_AGENT.md)
- **Active Member Session**: None yet; generate `MB-YYYYMMDDTHHMMSS+0800-<8-hex>` on first Member B session.
- **Immediate Actions (Can Start Today, Dec. 12)**:
  1. Clone repository (or create isolated worktree) and switch to `feature/kinematics`; paste [`prompts/MEMBER_B_AGENT.md`](../../prompts/MEMBER_B_AGENT.md) into your chosen AI agent.
  2. Acknowledge your assignment (`MB-ONBOARD-001`) and check whether you have official `urInvKin.m`, instructor FK-vs-IK Test Function, Lab 3 handout, or Keating `[1]` locally (`ISS-004`).
  3. Start `MB-WP-001` & `MB-WP-002`: review `Lab3` `urFwdKin.m` (`type` unused / UR5e hardcoded / path-shadowing warnings in `ISS-009`), help freeze `INTERFACES.md`, and outline IK branch-selection criteria.
- **Boundaries**: Update ONLY `members/member_b/*` and kinematics files on `feature/kinematics`; never overwrite global `STATE.md`/`TASKS.md`/`HANDOFF.md`; never commit `Lab1/`, `Lab3/`, PDFs, unauthorized instructor code, or private AI transcripts; no agent-generated assignment code or robot motion.
