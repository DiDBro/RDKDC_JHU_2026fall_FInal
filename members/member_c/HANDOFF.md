# Member C — Handoff

Prepared: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0`

- **Assigned Member**: **Zixuan Chen (ZC)** — Differential Kinematics and Resolved-Rate Control (`feature/rr-control`, owner-approved proposal pending Member C acknowledgement).
- **Work Package**: [`members/member_c/WORK_PACKAGE.md`](WORK_PACKAGE.md) · **Agent Prompt**: [`prompts/MEMBER_C_AGENT.md`](../../prompts/MEMBER_C_AGENT.md)
- **Active Member Session**: None yet; generate `MC-YYYYMMDDTHHMMSS+0800-<8-hex>` on first Member C session.
- **Immediate Actions (Can Start Today, Dec. 12)**:
  1. Clone repository (or create isolated worktree) and switch to `feature/rr-control`; paste [`prompts/MEMBER_C_AGENT.md`](../../prompts/MEMBER_C_AGENT.md) into your chosen AI agent.
  2. Acknowledge your assignment (`MC-ONBOARD-001`).
  3. Start `MC-WP-001` & `MC-WP-002`: audit local `Lab3/rdkdclab3/Lab3_Code/{urBodyJacobian.m,getXi.m,manipulability.m,urRRcontrol.m}` (note `[v; w]` vs. Lab 1–2 `[w; v]`, unused `type`, and `finalerr` cm vs. m!), perform offline finite-difference Jacobian checks (no robot commands), and help freeze `INTERFACES.md`.
- **Boundaries**: Update ONLY `members/member_c/*` and RR-control files on `feature/rr-control`; never overwrite global `STATE.md`/`TASKS.md`/`HANDOFF.md`; never commit `Lab1/`, `Lab3/`, PDFs, or private AI transcripts; no agent-generated assignment code or robot motion.
