# IK Resource Recovery and Technical Qualification Audit

- **Date / Session**: 2026-12-13T04:40+08:00 · `MA-20261213T044035+0800-a7e3b912` · Member A (Di Xiao, Project Lead), agent: Antigravity / Gemini 4 Neon.
- **Repository Baseline**: `b17d605` on `feature/integration` (reusing `VER-015` and `VER-016`).
- **Safety & Integrity**: Read-only audit + strictly offline MATLAB verification (`VER-017`) on isolated copies under Git-ignored `ai_records/MA-20261213T044035+0800-a7e3b912/ik_test_copy/`. Original `ur5InvKin/` and `Lab3/` files untouched; zero ROS/RViz/hardware operations; zero assignment code generated.

---

## 1. Executive Summary

- **Recovered locally**: Extracted directory `ur5InvKin/ur5InvKin/` containing `ur5InvKin.m`, `DH.m`, and `test_ur5InvKin.m` (plus `__MACOSX/` metadata).
- **Still missing locally**: `UR5_Inverse_Kinematics.pdf` (Ryan Keating `[1]`) and the raw `.zip` archive were **not found** anywhere under `/home/ubuntu/DDBRO/RDKDC/` (searched to depth 4). No PDF equations/figures are claimed as read.
- **Major Positive Finding**: Coordinate-frame convention (`base_link` → `tool0`, joint order, axes, `theta(1)+pi` offset) between `ur5InvKin.m`/`DH.m` and Lab 3 `urFwdKin.m` (and Member C's `kinematicsUR5e`) is **100% consistent** (`max_pose_diff = 1.387e-15` across 200 random 6-DOF poses when evaluated with UR5e lengths).
- **Major Blocking Finding**: The recovered `ur5InvKin.m` (Dec 2023) is a **1-argument UR5-only** function (`ur5InvKin(gd)`), NOT the 2-argument `urInvKin(g06, "ur5"|"ur5e")` specified in `REQ-SW-04`. Running official `test_ur5InvKin.m` against Lab 3 UR5e `urFwdKin.m` **FAILS** with average joint errors `[0.214, 0.368, 0.236, 0.457, 0.123, 0.322]` rad and **6.12 cm** position error on `gst1`/`gst2`.
- **Qualification Verdict**: `ur5InvKin.m` is **`FAILED` for UR5e** (`PARTIALLY_QUALIFIED` for UR5 only); `DH.m` is **`QUALIFIED`** (function level, requires `ROTX`/`ROTZ`); `test_ur5InvKin.m` is **`PARTIALLY_QUALIFIED`** (offline-safe, calls `ur5FwdKin(q)` without `type` or $2\pi$ wrapping). `TASK-008` and `TASK-012` remain **`BLOCKED`** pending either the official UR5e `urInvKin.m` or TA permission to parameterize `ur5InvKin.m` for UR5e.

---

## 2. Complete New Resource Inventory

| File / Path (Git-ignored) | Type | Function / Signature | Documented Authorship | Dependencies | Robot Model | SHA-256 |
| --- | --- | --- | --- | --- | --- | --- |
| `ur5InvKin/ur5InvKin/ur5InvKin.m` | MATLAB | `theta = ur5InvKin(gd)` (`4x4` → `6x8`) | Long Qian; updated Jakub Piwowarczyk (2023-12-05); cites Ryan Keating | `DH.m` (`ROTX`, `ROTZ`) | **UR5 hardcoded** | `77a155ee854b4d97a02a55e08174b741fbf644b8958bfec71d07767e4685eea6` |
| `ur5InvKin/ur5InvKin/DH.m` | MATLAB | `G = DH(a, alpha, d, theta)` | Long Qian | `ROTX.m`, `ROTZ.m` | Model-agnostic | `aa2a7beddd63dafd66061c815b2b34bf108182f112584f533a0cf7e03ec2b017` |
| `ur5InvKin/ur5InvKin/test_ur5InvKin.m` | MATLAB script | Offline test (`n_tests = 1000`) | Jakub Piwowarczyk (2023-08-27) | `ur5FwdKin.m`, `ur5InvKin.m` | Assumes UR5 `ur5FwdKin(q)` | `2e7bfa053093feb7e6a589a1370df2e3e6200c9909de487d280e9f01b787dfba` |
| `ur5InvKin/__MACOSX/...` | macOS metadata | N/A | N/A | N/A | N/A | Exclude from Git & MATLAB path |
| `UR5_Inverse_Kinematics.pdf` | PDF (expected) | N/A | Ryan Keating `[1]` (referenced in PDF & `ur5InvKin.m`) | N/A | Unknown until inspected | **NOT FOUND in `/home/ubuntu/DDBRO/RDKDC/`** |
| Raw IK `.zip` archive | ZIP (expected) | N/A | N/A | N/A | N/A | **NOT FOUND in `/home/ubuntu/DDBRO/RDKDC/`** (folder already extracted) |

**Checklist**: `ur5InvKin.m` present (UR5-only); `urInvKin.m` (2-arg UR5/UR5e) **absent**; official FK **absent**; official FK-vs-IK test (`test_ur5InvKin.m`) **present**; `DH.m` **present**; simulation/demo scripts **absent**; PDF/docs **absent**.

---

## 3. PDF Technical Reference Summary (`UR5_Inverse_Kinematics.pdf`)

**Status: `BLOCKED` (File Not Present Locally).**
- Searched `/home/ubuntu/DDBRO/RDKDC/` to depth 4; `UR5_Inverse_Kinematics.pdf` is not yet in the workspace or `references/`.
- **Observed from `ur5InvKin.m` header only (not verified against PDF)**: cites Ryan Keating's *"UR5 Inverse Kinematics"*, uses standard DH (`Td * Rtheta * Ta * Ralpha`), UR5 parameters, closed-form 8-branch solution (`theta1` → `theta5` → `theta6` → `theta3` → `theta2` → `theta4`), and subtracts $\pi$ from `theta1` at line 139.
- **Action required**: Place `UR5_Inverse_Kinematics.pdf` into Git-ignored `references/` if PDF page/equation verification is needed.

---

## 4. IK Function Interface and Compatibility Table

| Property | `ur5InvKin.m` (Observed) | Lab 3 `urFwdKin.m` / `urBodyJacobian.m` | Member C `rdkdc_rr` | `FinalProject` Spec (`REQ-SW-04`) / `INTERFACES.md` | Compatibility |
| --- | --- | --- | --- | --- | --- |
| Signature | `theta = ur5InvKin(gd)` (1 arg) | `urFwdKin(q, type)` (2 args, `type` ignored) | `[T, J] = kinematicsUR5e(q)` | `urInvKin(g06, "ur5"\|"ur5e")` (2 args) | **INCOMPATIBLE** (missing `type` arg; filename `ur5InvKin` vs `urInvKin`) |
| Input / Output | `4x4` → `6x8` double | `6x1` → `4x4` / `6x6` | `6x1` → `4x4`, `6x6` | `4x4` → `6x8` | **COMPATIBLE** (shapes) |
| Robot Model | **UR5 hardcoded** | **UR5e hardcoded** | **UR5e hardcoded** | TA-reported **UR5e** (`DEC-008`, `AMB-06`) | **INCOMPATIBLE** (6.12 cm error on `gst1`/`gst2`) |
| Frame Convention | `base_link` → `tool0` (`theta1 - pi`) | `base_link` → `tool0` | `base_link` → `tool0` (+ `cfg.tool`) | `base_link` → `tool0` (`REQ-FRM-01`) | **VERIFIED COMPATIBLE** (`1.387e-15`) |
| Joint Order & Units | `q1..q6`, rad, wrapped `(-pi, pi]` | `ur5_interface.joint_names`, rad | Same, rad | SI (`m`, `rad`, `s`) candidate | **COMPATIBLE** |
| Unreachable Poses | `theta = real(theta)` **silently drops imaginary parts** (returns bogus real `6x8`) | N/A | N/A | Must reject infeasible branches (`REQ-CTL-03`) | **HAZARD** — wrapper MUST validate via FK residual |
| Wrist Singularity (`θ5=0`) | Unprotected `/sin(t5)` → `NaN` (16 NaNs + singular matrix warnings) | `manipulability` detects `1.6e-17` | Damping / `sigmaStop` | Singularity handling (`REQ-SAFE-01`) | **HAZARD** — wrapper MUST filter `NaN`/`Inf` |
| External Deps | `DH.m` → `ROTX.m`, `ROTZ.m` | `SKEW3.m` | Self-contained | Canonical helper path (`ISS-009`) | Needs canonical `ROTX`/`ROTZ` path |

---

## 5. UR5 versus UR5e Model Comparison

| Parameter (m) | `ur5InvKin.m` (UR5) | Lab 3 `urFwdKin.m` & `ur_description` (UR5e) | Difference (UR5e − UR5) |
| --- | --- | --- | --- |
| `d1` (`L1`) | `0.089159` | `0.1625` | **`+0.073341 m` (+73.3 mm)** |
| `a2` (`-L2`) | `-0.425` | `-0.425` | `0.000000 m` |
| `a3` (`-L3`) | `-0.39225` | `-0.3922` | `+0.000050 m` |
| `d4` (`L4`) | `0.10915` | `0.1333` | **`+0.024150 m` (+24.2 mm)** |
| `d5` (`L5`) | `0.09465` | `0.0997` | `+0.005050 m` (+5.1 mm) |
| `d6` (`L6`) | `0.0823` | `0.0996` | **`+0.017300 m` (+17.3 mm)** |

---

## 6. FK and IK Coordinate-Frame Consistency Findings

- **Verified (`VER-017`)**: Evaluating `DH.m` with `ur5InvKin.m`'s `alpha = [pi/2, 0, 0, pi/2, -pi/2, 0]` and `theta(1) + pi` offset:
  - At `q = 0` (UR5 params vs Lab 3 UR5e): rotation matrix difference `||R_dh(0) - R_lab3(0)|| = 1.369e-16`.
  - Over 200 random `q in [-pi, pi]` with UR5e link lengths plugged into `DH.m`: `max ||T_dh_ur5e(q) - urFwdKin(q, "ur5e")|| = 1.387e-15`.
- **Conclusion**: Lab 3 `urFwdKin.m`, Member C's `kinematicsUR5e`, and `ur5InvKin.m`/`DH.m` share the **exact same `base_link` → `tool0` coordinate-frame convention, joint ordering, and zero configuration**. The discrepancy is **solely** UR5 vs. UR5e link lengths.

---

## 7. Actual Verification Evidence (`VER-017`)

Executed in MATLAB `25.2.0.3312555 (R2025b) Update 6`, strictly offline in `ai_records/MA-20261213T044035+0800-a7e3b912/ik_test_copy/` (log: `ik_verify.log`, `rng(42)`):

1. **Official `test_ur5InvKin.m` (`n_tests = 1000`) with Lab 3 UR5e `urFwdKin.m`**:
   - Result: `The Average Joint Errors are: [0.214, 0.368, 0.236, 0.457, 0.123, 0.322]` rad → **FAIL for UR5e** (caused by UR5 vs. UR5e link-length mismatch).
2. **UR5 DH Self-Consistency (`N = 200` random `q`, modulo-$2\pi$ wrapped)**:
   - Result: `max_min_joint_err = 1.476e-13 rad`, `max_pose_err = 8.100e-15`, `n_nan = 0` → **PASS for UR5**.
3. **DH(UR5e params) vs Lab 3 `urFwdKin.m` (`N = 200` random `q`)**:
   - Result: `max_pose_diff = 1.387e-15` → **PASS (frame alignment verified)**.
4. **Sample Poses `gst1` & `gst2` (`REQ-SIM-02`)**:
   - Against UR5 DH FK: `min_pose_err = 1.034e-15` (`gst1`), `4.216e-16` (`gst2`).
   - Against Lab 3 UR5e `urFwdKin`: **`min_pos_err = 0.0612 m` (6.12 cm)** on both `gst1` and `gst2`.
5. **Edge Cases**:
   - Unreachable `[2, 0, 0]`: `isreal = 1`, `any_nan = 0`, `min_fk_err = 1.0928 m` (silent imaginary truncation confirmed).
   - Wrist singularity `theta5 = 0`: `any_nan = 1`, `16` NaN entries + `RCOND = NaN` warnings at lines 95, 115, 124.

---

## 8. Function-Level Qualification Statuses

| Resource | Status | Basis |
| --- | --- | --- |
| `ur5InvKin.m` (for **UR5e** target) | **`FAILED`** | Hardcodes UR5 DH lengths; 6.12 cm error on `gst1`/`gst2`; fails `test_ur5InvKin.m` vs Lab 3 UR5e FK. |
| `ur5InvKin.m` (for **UR5** only) | **`PARTIALLY_QUALIFIED`** | `1.48e-13 rad` / `8.1e-15` self-consistent; silent `real()` on unreachable poses and unprotected `/sin(t5)` require wrapper guards. |
| `DH.m` | **`QUALIFIED`** | Function-level; reproduces Lab 3 `urFwdKin` to `1.39e-15` with UR5e lengths; depends on `ROTX`/`ROTZ`. |
| `test_ur5InvKin.m` | **`PARTIALLY_QUALIFIED`** | Offline-safe; calls `ur5FwdKin(q)` (no `type`) and omits $2\pi$ wrapping. |
| `UR5_Inverse_Kinematics.pdf` | **`BLOCKED`** | Not present in local workspace. |

---

## 9. Updated Requirement and Task Coverage

- **`TASK-008` (Member B)** — remains **`BLOCKED`**:
  - *Verified sub-requirement*: `base_link` → `tool0` frame convention between Lab 3 `urFwdKin.m` and instructor `ur5InvKin.m`/`DH.m` matches to `1.39e-15` (`VER-017`).
  - *Still blocked*: Official UR5e FK-vs-IK test requires UR5e-capable `urInvKin.m` (or TA approval to update DH lengths); `pen_tip` measurement (`AMB-04`) and `INTERFACES.md` sign-off remain open.
- **`TASK-012` (Member B)** — remains **`BLOCKED`**:
  - *Progress*: Legacy UR5 `ur5InvKin.m` recovered and edge-case failure modes (`real()` silent truncation, `sin(t5)=0` NaNs) documented for selector design.
  - *Still blocked*: UR5e-capable IK source (`ISS-004`), `INTERFACES.md` sign-off, and student implementation of IK wrapper/best-solution selector + report rationale.
- **`TASK-007` (Member A)** — remains **`BLOCKED`**: adds concrete TA question: *"Is there an updated UR5e `urInvKin.m`, or may we update the 6 DH parameters in `ur5InvKin.m` to UR5e?"*

---

## 10. Remaining Technical Deficiencies

1. **UR5-only IK vs. UR5e target** (6.12 cm pose error — cannot be used on UR5e unmodified).
2. **Silent imaginary truncation** (`theta = real(theta)`) in `ur5InvKin.m` — IK selector MUST reject branches whose FK residual exceeds tolerance.
3. **Unprotected wrist singularity** (`/sin(t5)`) in `ur5InvKin.m` — IK selector MUST filter `NaN`/`Inf`.
4. **Missing `UR5_Inverse_Kinematics.pdf`** locally.
5. **Unused `type` argument** in Lab 3 `urFwdKin.m` and `urBodyJacobian.m`.
6. **Canonical `ROTX.m`/`ROTZ.m` path** not yet frozen (`Lab1/Lab1_Code` vs `Lab1_Work`/`Lab2_Work` differ bytewise, `VER-016`).

---

## 11. Resolved and Unresolved Blockers

- **Partially Resolved (`ISS-004`)**: Legacy UR5 `ur5InvKin.m`, `DH.m`, and `test_ur5InvKin.m` are now recovered locally (Git-ignored); `base_link` → `tool0` frame alignment is verified (`VER-017`).
- **Unresolved (`ISS-004`)**: Official UR5e-capable `urInvKin(g06, "ur5e")` (or TA approval to update `ur5InvKin.m` DH constants) and `UR5_Inverse_Kinematics.pdf` remain missing.
- **Unresolved (`ISS-006`, `ISS-009`, `INTERFACES.md`)**: `AMB-01`/`04`/`06`/`08`/`10`, `INTERFACES.md` sign-off, `ur_mid_control` position-vs-velocity mode decision (D4/D5), and workbench safety measurements (`AMB-07`).

---

## 12. Proposed Member A and Member B Workload Redistribution (Proposal Only — Requires Human Coordination)

- **Already completed (no duplication needed)**: Lab 3 FK/Jacobian offline qualification (`VER-015`), ROS 2 bridge/path audit (`VER-016`), and DH-to-POE `base_link` → `tool0` frame alignment (`VER-017`).
- **Proposed Member A (Di Xiao) takeover (safe, non-duplicative)**:
  - Lead TA clarification for UR5e `urInvKin.m` vs. DH-parameter update approval (`ISS-004`, `TASK-007`).
  - Freeze canonical helper path (`ROTX`/`ROTZ`/`SKEW3`/`FINV`/`ur5_interface`/`tf_frame`) and `INTERFACES.md` draft with B/C/D.
  - Own `ur_project.m` state orchestration, I/O adapter, and safety checks (`TASK-009`, `TASK-010`).
- **Proposed Member B (Chuhan Zhang) focused scope**:
  - Once UR5e IK resolution is confirmed by TA, run the final UR5e FK-vs-IK test (`TASK-008`) and verify `g_tool0_pen` if pen gripper is selected.
  - Focus primary coding effort on **`TASK-012`**: IK wrapper (with mandatory FK-residual reachability check + NaN/Inf filter), "best" solution selector (joint limits, table clearance, continuity), and written selection rationale for Member D's report.
- *Status*: Proposal only; Member B's `WORK_PACKAGE.md` and `TEAM_ASSIGNMENTS.md` are **not** altered without human coordination.

---

## 13. Recommended Next Three Engineering Actions

1. **Ask TA/Instructor immediately (`ISS-004`)**: Confirm whether a UR5e `urInvKin(g06, "ur5e")` exists on Canvas or if updating the 6 DH parameters in `ur5InvKin.m` to UR5e is authorized (and resolve `AMB-01`/`04`/`06`/`08`/`10`).
2. **Copy `UR5_Inverse_Kinematics.pdf` into `references/`** (if available locally outside `RDKDC/`) and open PR `feature/integration` → `main` so B/C/D can sync.
3. **Unblock parallel coding**: Member B designs the IK wrapper/selector with mandatory FK-residual + NaN filtering (`TASK-012`); Member A decides D4/D5 (position vs. velocity mode & `io.stop()`) and drafts `ur_project.m` / safety adapter specs (`TASK-009`/`010`); Member C resolves `ISS-011` and opens PR (`TASK-011`).

---

## 14. Precision Clarifications (MA-20261213T044726+0800-e52d8b41)

- **DH-to-POE alignment scope**: The `1.387e-15` match (`VER-017`) was verified **with an explicit `theta1 + pi` adjustment** (`DH(..., q(1)+pi)`, corresponding to `ur5InvKin.m` line 139 `theta(1,:) - pi`). It does **not** establish identical unadjusted DH vs. POE conventions.
- **Legacy UR5 IK scope**: `ur5InvKin.m` is a **legacy UR5 implementation**, qualified only for the tested UR5 self-consistency cases (`N=200`), **not** UR5e (`FAILED` for UR5e). Reachability (`theta = real(theta)` silent truncation) and wrist singularity (`/sin(t5)` NaNs) handling remain unresolved.
- **Keating PDF location**: `UR5_Inverse_Kinematics.pdf` is available to the project owner but has not been located within the agent's authorized local search scope (`/home/ubuntu/DDBRO/RDKDC/`).
