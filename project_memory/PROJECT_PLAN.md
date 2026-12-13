# Project Plan & Parallel Schedule (Dec. 12 – Dec. 16, 2026)

- **Last Updated**: 2026-12-12T10:32:00+08:00
- **Session**: `OWNER-20261212T103200+0800-02811af0`
- **Submission Deadline**: **Wednesday, December 16, 2026, midnight Eastern Time**
- **Live Physical Demo**: Presumably **Wednesday, December 16, 2026** (exact slot unconfirmed — must demonstrate complete final outcome, `REQ-DL-03`)
- **Priority Rule**: **Mandatory deliverables (`TASK-006`–`TASK-015`) strictly take precedence over optional extra credit (`TASK-016`).**
- **Lab Availability Caveat**: **Do NOT assume physical lab availability.** Schedule all physical measurements, hardware dry-runs, and live demo slots dynamically once the instructor/TAs confirm lab access, and never bypass Hardware Safety Gate H1.

---

## 1. Current Project Status & Single-Owner Work Package Map

| Phase | Tasks | Primary Owner | Status |
| --- | --- | --- | --- |
| **Phase 0** — Multi-Agent Infrastructure | `TASK-001` | Owner / Lead | `VERIFIED` |
| **Phase 1** — Spec, Git/GitHub, Environment, Inventory & Multi-Member Launch | `TASK-002`, `TASK-003`, `TASK-004`, `TASK-005`, `TASK-017`, `TASK-018` | Owner / Member A (Di Xiao) | `VERIFIED` (`Lab3` FK/Jacobian/RR consolidated in `VER-013`; `urInvKin.m`/Test Function still missing) |
| **Phase 2** — Onboarding, Official IK Acquisition, TA Clarifications & `INTERFACES.md` Freeze | `TASK-007` (A), `TASK-008` (B) | Member A (`TASK-007`), Member B (`TASK-008`) | **ACTIVE / NEXT** (Gated by `ISS-004`, `ISS-006`, `ISS-010`) |
| **Phase 3** — Parallel Student Module Development | `TASK-009` & `TASK-010` (A), `TASK-012` (B), `TASK-011` (C) | Member A, Member B, Member C | `TODO` (Starts immediately after `INTERFACES.md` freeze) |
| **Phase 4** — Integration & RViz Multi-Pose Verification ($d_{SO(3)}$, $d_{\mathbb{R}^3}$) | `TASK-013` (D, supported by A/B/C) | Member D (Ruihan Zhang) | `TODO` |
| **Phase 5** — Student-Supervised Physical UR5(e) Testing & Live Demo | `TASK-014` (A, all members participate) | Member A (Di Xiao) | `TODO` (Strictly gated by Safety Gate H1 & confirmed lab access) |
| **Phase 6** — Final Report, Redacted AI Transcript PDF & Verified Standalone ZIP | `TASK-006` (D), `TASK-015` (D, ZIP check by A) | Member D (Ruihan Zhang) | `IN_PROGRESS` (`TASK-006`) / `TODO` (`TASK-015`) |
| **Optional** — Extra Credit | `TASK-016` | Unassigned | `TODO` (Deferred post-mandatory + TA safety approval) |

---

## 2. Realistic 5-Day Parallel Schedule (Dec. 12 – Dec. 16, 2026)

*Designed so all four members work concurrently on isolated clones/worktrees from Day 1 while prioritizing the two highest-risk critical-path items: **(1) obtaining official `urInvKin.m` + FK-vs-IK Test Function** and **(2) freezing human-approved `project_memory/INTERFACES.md` + TA clarifications**.*

| Date | Member A — Di Xiao (`feature/integration`) | Member B — Chuhan Zhang (`feature/kinematics`) | Member C — Zixuan Chen (`feature/rr-control`) | Member D — Ruihan Zhang (`feature/verification`) | Sync / Gate Milestone |
| --- | --- | --- | --- | --- | --- |
| **Sat, Dec 12** *(Day 1 — Unblock & Freeze)* | Send TA questions (`AMB-01`/`04`/`06`/`08`/`10`), obtain `urInvKin.m` + Test Function (`ISS-004`), collect member acks + `TEAM#`, convene `INTERFACES.md` review (`MA-WP-001`–`003`) | Clone/worktree `feature/kinematics`, ack role, check local/Canvas for `urInvKin.m`, audit `Lab3` `urFwdKin.m` (`type`/UR5e), design IK selector criteria (`MB-WP-001`–`002`) | Clone/worktree `feature/rr-control`, ack role, audit `Lab3` `urBodyJacobian`/`getXi`/`urRRcontrol` (`[v; w]`, cm vs. m), run offline finite-diff Jacobian check (`MC-WP-001`–`002`) | Clone/worktree `feature/verification`, ack role, create report outline in `report/`, propose `results/` error schema & RViz test plan, start team AI transcript audit (`MD-WP-001`–`003`) | **Target EOD Dec 12**: All 4 members onboarded; `urInvKin.m` + Test Function obtained; **Human Sign-Off on `INTERFACES.md`** |
| **Sun, Dec 13** *(Day 2 — Core Modules in Parallel)* | Implement `ur_project.m` skeleton (IK/RR selector, freedrive teach-`(1)`, `(end)→(2)` trajectory planner) & safety-check module (`MA-WP-004`); review early PRs | Verify analytical FK vs. `urInvKin.m` using official Test Function (`M1`, `MB-WP-003`); implement IK branch selector & tool-transform helper (`MB-WP-004`); open PR to `main` | Adapt Jacobian & RR push-and-place controller to SI units, confirmed model (`ur5`/`ur5e`), safety/singularity hooks (`MC-WP-003`); run offline unit checks; open PR to `main` | Verify $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ metric utility on synthetic poses; confirm RViz launch stack (system Python 3.12); draft methodology/interface sections in `report/` | **Target EOD Dec 13**: **M1 (FK-vs-IK)** & **M2 (Safety Unit Tests)** passed; `feature/kinematics` & `feature/rr-control` PRs open for Lead review |
| **Mon, Dec 14** *(Day 3 — Integration & RViz Verification)* | Review & merge Member B & C PRs into `main` (`INTEGRATION_REVIEW.md`); complete end-to-end `ur_project.m` integration & PR into `main`; coordinate any confirmed lab-measurement slot | Support integration debugging (`tool0`/`pen_tip`, IK branch continuity); deliver written IK "best"-solution rationale to Member D | Support RR convergence & gain/step tuning in RViz; deliver RR & singularity write-up to Member D | Execute full RViz verification suite (`TASK-013`, `gst1`, `gst2` + multi-pose workbench sweeps across all required modes); log observed $d_{SO(3)}$ & $d_{\mathbb{R}^3}$ in `results/` & propose `VERIFICATION.md` entry | **Target EOD Dec 14**: **M3 (RViz Simulation Verification)** passed on `main` across all required modes; **Hardware Safety Gate H1** ready |
| **Tue, Dec 15** *(Day 4 — Supervised Hardware & Report Draft)* | *(Contingent on confirmed lab access)* Lead student-supervised physical workbench/cube/pen measurements, air-test above table, and physical UR5(e) push-and-place dry-runs (`TASK-014`); update measured offsets if needed | Participate in supervised hardware kinematics/tool-offset verification (`pen_tip` measurement if used); refine IK tolerances if observed in lab | Participate in supervised hardware RR speed/singularity verification; tune conservative gains if needed | Record actual hardware observations; populate `report/` with verified simulation tables/plots, hardware notes, and human-confirmed `CONTRIBUTION_MATRIX.md` workload shares; collect team AI exports & check Turn 4 redaction | **Target EOD Dec 15**: Hardware dry-run verified (as lab access permits); complete report draft & redacted AI transcript PDF ready for review |
| **Wed, Dec 16** *(Day 5 — Live Demo, Final Freeze & Submission)* | Lead final live physical demonstration (`M4`, `REQ-DL-03`); run standalone dry-run of unzipped `FinalProject_TEAM#_MemberInitials.zip` in clean MATLAB path (`M5`); approve final PRs | Support live demo; verify all required FK/IK files & comments included in ZIP | Support live demo; verify all required Jacobian/RR files & comments included in ZIP | Finalize `FinalProjectReport_TEAM#_MemberInitials.pdf` + redacted AI prompts/answers PDF (`TASK-006`, `TASK-015`); verify single team member submits both ZIP & PDF to Gradescope before **midnight ET** | **Hard Deadlines**: **M4 (Live Demo)** & **M5 (Gradescope ZIP + PDF Report by 23:59 ET)** |

---

## 3. Task Dependency Chain

```text
[ISS-004: Official urInvKin.m + Test Function] + [TASK-007: TA Answers (AMB-01..10)] + [ISS-010: Member Acks]
                                                    │
                                                    ▼
                               [Human Sign-Off: project_memory/INTERFACES.md]
                           ┌────────────────────────┼────────────────────────┐
                           ▼                        ▼                        ▼
           Member B (feature/kinematics)   Member C (feature/rr-control)   Member A (feature/integration)
           TASK-008 (FK-vs-IK, M1)         TASK-011 (Jacobian + RR)        TASK-009 + TASK-010 (ur_project + Safety, M2)
           TASK-012 (IK Selector)                   │                        │
                           └────────────────────────┼────────────────────────┘
                                                    ▼ (PRs reviewed & merged into main by Member A)
                                     Member D (feature/verification)
                                     TASK-013 (RViz Multi-Pose Verification & d_SO(3)/d_R3, M3)
                                                    │
                                   ═════════ HARDWARE SAFETY GATE H1 ═════════
                                   (RViz ≠ physical safety; lab access confirmed; E-stop ready)
                                                    │
                                                    ▼
                                     Member A + Team (TASK-014: Supervised Physical Test & Live Demo, M4)
                                                    │
                                                    ▼
                                     Member D + Member A (TASK-006 + TASK-015: Report, Redacted AI PDF & ZIP, M5)
```

---

## 4. Verification Milestones & Safety Gates

- **M1 — Kinematics & Frame Verification (`TASK-008`, Member B)**: Official instructor FK-vs-IK Test Function run by student showing consistent residuals for the confirmed robot model; twist ordering & optional `tool0`↔`pen_tip` round-trip verified.
- **M2 — Safety Check Unit Tests (`TASK-010`, Member A)**: Offline MATLAB tests proving table-collision ($z < z_{\min}$), joint-limit, speed-limit, and singularity checks reject unsafe inputs without issuing motion commands.
- **M3 — RViz Simulation Verification (`TASK-013`, Member D)**: All required control modes verified in RViz (`ur5_simulation.launch.py` or `ur5e_simulation.launch.py`, system Python 3.12 if Conda conflicts) across `gst1`, `gst2`, and varied workbench poses; actual $d_{SO(3)}$ and $d_{\mathbb{R}^3}$ logged under `results/`.
- **Hardware Safety Gate H1 (`AGENTS.md` Sec. 8)**: **RViz visualization alone NEVER proves physical collision safety.** No physical UR5(e) run until M1–M3 pass, lab access is confirmed, workbench height & cube/pen dimensions are physically measured, `ur5_interface` speed limits are verified, and a human team member holds E-stop during air-tests before contacting the cube.
- **M4 — Live Physical Demonstration (`TASK-014`, Member A + Team)**: Student-operated demo showing final push-and-place outcome to instructor/TAs (`REQ-DL-03`).
- **M5 — Submission Freeze (`TASK-006`, `TASK-015`, Member D + Member A)**: Clean-path MATLAB test of unzipped `FinalProject_TEAM#_MemberInitials.zip`; complete `FinalProjectReport_TEAM#_MemberInitials.pdf` including verified workload distribution and full exported AI prompts/answers PDF (with Turn 4 revoked token redacted); single team submitter uploads to Gradescope before **Dec. 16, 2026 midnight ET**.

---

## 5. Outstanding Instructor / TA Questions (`TASK-007` / `ISS-006`)

1. **`AMB-01` (Urgent)**: Pages 1, 3, 5 specify **two** control methods (RR and IK), while Page 6 says *"all **three** algorithm cases."* Are only RR and IK required, or is a third controller expected?
2. **`AMB-04` (Urgent)**: Is bare `tool0` permitted, or is the pen gripper (`pen_tip`, `122.28 mm` marked `SHOULD MEASURE`) required?
3. **`AMB-06`**: Which physical robot is used for our team's demo — **UR5** or **UR5e**?
4. **`ISS-004` (Urgent)**: Where can we obtain official `urInvKin.m` (or `ur5InvKin.m`), the instructor FK-vs-IK Test Function, and Lab 3 handout / Keating `[1]`?
5. **`AMB-02` & `AMB-03`**: Confirm only `(1)` is taught via freedrive and `(2)` is computed from `(end)` (ignoring legacy "pick-and-draw" / "second line" phrasing).
6. **`AMB-08` & `AMB-10`**: Confirm exact lab access windows, Dec. 16 demo slot, and whether the mandatory AI prompts/answers PDF (`REQ-AI-02`) should be appended into `FinalProjectReport_TEAM#_MemberInitials.pdf`.
