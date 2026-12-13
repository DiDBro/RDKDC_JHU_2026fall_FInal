# Contribution Matrix

Updated: 2026-12-12T10:32:00+08:00 · Session: `OWNER-20261212T103200+0800-02811af0` · Requirement Ref: `REQ-SUB-03` (PDF report must clearly state team members and workload distribution)

Owner-approved proposed assignments are recorded below (`DEC-007`, pending individual acknowledgement by Members B, C, and D). Record actual student-authored work only from verified commits, PRs, test logs, and human confirmation; **never derive contribution percentages from commit counts or credit agent infrastructure as student technical implementation.**

| Member | Primary Tasks & Approved Scope | Planned Student Deliverables | Actual Human-Authored Technical Work | Agent Assistance (Provider / Session) | Commit / PR | Verification Evidence | Human Confirmation / Workload Share |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Member A — Di Xiao (DX)** *(Project Lead)* | `TASK-007`, `TASK-009`, `TASK-010`, `TASK-014`, `TASK-018` (`feature/integration`) | TA ambiguity resolution, `INTERFACES.md` coordination, `ur_project.m`, freedrive teach-`(1)`/compute-`(2)`, safety checks, PR reviews, supervised demo & ZIP check | Not yet implemented (owner setup & governance authorizations `DEC-001`–`DEC-007` only) | Owner maintenance: `S001–S008` (Antigravity/Gemini), `OWNER-20261211T145338+0800-9b0cff9c` & `OWNER-20261212T095305+0800-2b791994` (Codex), `OWNER-20261212T103200+0800-02811af0` (Antigravity/Gemini) | Infrastructure only (`c98c178`..`64bc8ff`, `TASK-018`) | `VER-001`–`VER-013` (infrastructure/audits only) | Owner-approved; workload share `TBD` |
| **Member B — Chuhan Zhang (CZ)** | `TASK-008`, `TASK-012` (`feature/kinematics`) | Aligned FK (`base_link`→`tool0`), optional `tool0`↔`pen_tip` transform, official FK-vs-IK test validation, `urInvKin.m` integration & IK "best" selector + report rationale | Not yet recorded | None attributed yet | — | — | Pending Member B acknowledgement; share `TBD` |
| **Member C — Zixuan Chen (ZC)** | `TASK-011` (`feature/rr-control`) | Numerically verified Body/Spatial Jacobian, twist/unit alignment, RR push-and-place controller & singularity handling + report write-up | Not yet recorded | None attributed yet | — | — | Pending Member C acknowledgement; share `TBD` |
| **Member D — Ruihan Zhang (RZ)** | `TASK-006`, `TASK-013`, `TASK-015` (`feature/verification`) | Multi-pose RViz simulation tests (`gst1`, `gst2`, workbench poses), observed $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ logs in `results/`, final PDF report, team redacted AI transcript PDF | Not yet recorded | None attributed yet | — | — | Pending Member D acknowledgement; share `TBD` |

*(Supporting cross-member contributions are detailed in each member's `WORK_PACKAGE.md`. Optional extra credit `TASK-016` is deferred until all mandatory deliverables are verified.)*

## Infrastructure Provenance

- `S001`–`S008`: Historical agent-assisted Phase 0/1 setup and initial multi-member proposal (Antigravity/Gemini); retained in Git history and `ai_records/SESSION_INDEX.md`.
- `OWNER-20261211T145338+0800-9b0cff9c`: OpenAI Codex completed provisional collaboration bootstrap (`TASK-017`, `VER-012`); infrastructure assistance, not student technical work.
- `OWNER-20261212T095305+0800-2b791994`: OpenAI Codex performed read-only audit of local `Lab3/rdkdclab3/`; local archive only.
- `OWNER-20261212T103200+0800-02811af0`: Antigravity (Gemini) consolidated Lab 3 findings, recorded owner-approved team allocation (`DEC-007`), created work packages/prompts, updated `INTERFACES.md`, `README.md`, and Dec. 12–16 parallel schedule (`TASK-018`); infrastructure assistance, not student technical work.

## Transcript Collection Status (`REQ-AI-02`, Lead & Member D Coordinate; Private Records Stay Local)

| Member / History | Archive State | Required Next Action |
| --- | --- | --- |
| Legacy `S001`–`S008` | `PARTIAL` (`S004` redacted for revoked GitHub PAT) | Export complete client conversations & redact Turn 4 revoked token before PDF submission (`ISS-005`) |
| `OWNER-*` maintenance sessions | `PARTIAL` (local folders under `ai_records/OWNER-*/`) | Verify complete client exports for all 3 `OWNER-*` sessions |
| **Member A (Di Xiao)** | No `MA-*` technical sessions yet | Use `MA-YYYYMMDDTHHMMSS+0800-<8-hex>`, save under local `ai_records/`, publish metadata in `members/member_a/sessions/` |
| **Member B (Chuhan Zhang)** | No `MB-*` sessions yet | Use `MB-YYYYMMDDTHHMMSS+0800-<8-hex>`, save under local `ai_records/`, publish metadata in `members/member_b/sessions/` |
| **Member C (Zixuan Chen)** | No `MC-*` sessions yet | Use `MC-YYYYMMDDTHHMMSS+0800-<8-hex>`, save under local `ai_records/`, publish metadata in `members/member_c/sessions/` |
| **Member D (Ruihan Zhang)** | No `MD-*` sessions yet | Use `MD-YYYYMMDDTHHMMSS+0800-<8-hex>`, save under local `ai_records/`, coordinate final team PDF compilation (`TASK-006`) |

## Audit & Redistribution Update — 2026-12-13 (`MA-20261213T044726+0800-e52d8b41`)

- **Member A (Di Xiao)**: Agent-assisted read-only audits & offline diagnostics `VER-014`–`VER-018` (`MA-20261213T034108`..`MA-20261213T044726`, Codex / Claude / Gemini). Audit/qualification evidence only — not counted as student-authored assignment implementation. Proposed takeover of `TASK-008a–e` FK sub-requirements pending Member B coordination.
- **Member B (Chuhan Zhang)**: Retains UR5e IK, IK control/selector, final FK-vs-IK verification, and `TASK-012` (original `TASK-008` ownership history preserved).
- **Member C (Zixuan Chen)**: Local untracked `member_c_handoff/` offline-verified (`VER-014`, AI-assisted provenance confirmed per `DEC-009`; `ISS-011` and PR pending).

## Member B Delivery & Review Update — 2026-12-13 (`MA-20261213T095200+0800-5d9a1e47`, `VER-021`)

- **Member B (Chuhan Zhang)**: Delivered local untracked `member_b_ik/` (39 files; manifest SHA-256 `2fbb7204...`; UR5 FK/Body-Jacobian/IK wrapper/selector/planner/follower/pivot calibration, docs & tests) for `TASK-008` and `TASK-012`. Independently reproduced on MATLAB R2025b Update 6 & headless ROS 2 Jazzy UR5 URDF TF replay (`VER-021`, **`CONDITIONALLY_ACCEPTED`**, `TASK-008`/`012` → `TEST_PENDING`). **Provenance notice**: student vs. AI generation/modification attribution (`DEC-009` / `REQ-AI-02`) is NOT yet declared inside `member_b_ik/` — Member B must explicitly confirm authorship provenance, archive private AI chats (`TASK-006`), update `members/member_b/*`, and open PR on `feature/kinematics`. Original `TASK-008`/`TASK-012` primary ownership preserved.
- **Member A (Di Xiao)**: Completed independent read-only technical acceptance review (`VER-021`, [REVIEW_MEMBER_B_2026-12-13.md](REVIEW_MEMBER_B_2026-12-13.md)) and `VER-020` parameter qualification (`MA-20261213T064157`, `MA-20261213T095200`; Antigravity / Gemini — review & PM evidence, not student MATLAB implementation).

## Standalone UR5 Integration Update — 2026-12-13 (`MA-20261213T224411+0800-7a3e91c4`, `VER-022`, `DEC-009`)

- **Member A (Di Xiao, Project Lead — AI-assisted under `DEC-009`)**: Directed and authorized standalone UR5 full-system integration in `/home/ubuntu/DDBRO/RDKDC/RDKDC_JHU_2026fall_FInal-feature-kinematics` (Antigravity / Gemini, session `MA-20261213T224411+0800-7a3e91c4`):
  - **AI-generated MATLAB source (human owner Di Xiao)**: root `ur_project.m`, `members/member_a/integration/+rdkdc_int/{setupPaths,defaultConfig,segmentSafe,buildPushPlan,computePoseError,createMockIo,createRosIo}.m`, `run_integration_tests.m`, `README.md`.
  - **AI-modified targeted integration fixes (human owner Di Xiao)**: `RB-01` fix in standalone `members/member_b/ik/+rdkdc_ik/state.m` + `tests/checkFailures.m` + `members/member_b/push_test/test_push_sim.m`; `ISS-011` fix in standalone `members/member_c/rr/+rdkdc_rr/follow.m` + `tests/run_tests.m`.
  - **Verification**: Independently executed on MATLAB R2025b Update 6 (`VER-022`); offline mock only (not claimed as student-only authorship or RViz/physical verification).
- **Member B (Chuhan Zhang)**: Pushed `origin/feature/kinematics` up to `3640100` (UR5 IK, pen gripper STL/marker, RViz `push_test`, course `deps/`); student vs. AI provenance still undeclared.
- **Member C (Zixuan Chen)**: Switched `origin/feature/rr-control` (`1b67a7a`) to UR5 (`kinematicsUR5.m`); AI-assisted provenance recorded under `DEC-009`.
