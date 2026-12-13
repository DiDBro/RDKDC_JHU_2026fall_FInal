# Lab 3 Qualification Audit for Final Project Reuse

- Date: 2026-12-13T04:20–04:35+08:00 · Session `MA-20261213T042032+0800-c41f6a2e` · Member A (Di Xiao), agent: Antigravity / Claude Opus 5.5.
- Scope: `Lab3/rdkdclab3/Lab3_Code/` (Git-ignored, unmodified). Combined SHA-256 of all 10 `.m` files (sorted `sha256sum` output, piped again): `555d16da…1342d`. Per-file hashes in VER-015.
- Method: **static inspection** of every listed file + **offline numerical diagnostics** (VER-015) on a byte-identical isolated copy under `ai_records/<session>/lab3_copy/`. No ROS node, RViz, controller or robot was started. `lab3.m`, `urRRcontrol.m`, `tf_frame.m`, `ur5_interface.m` were **not executed** (they create ROS nodes and/or publish motion).
- There are **no existing offline Lab 3 test scripts**: the historical tests live inside `lab3.m`, which commands motion. The diagnostics are agent-written, generic property checks (SE(3) validity, finite-difference Jacobian, log/exp round trip), not instructor acceptance tests. They are recorded verbatim (`diag_cmd.m`, `diag.log`, private).

## 1–2. Audited functions and qualification

| File | Purpose / interface | Conventions | Evidence | Status |
| --- | --- | --- | --- | --- |
| `urFwdKin.m` | POE FK; `q` 6×1 rad → 4×4 `g` tool0 in base_link | UR5e lengths hard-coded `[0.1625 0.425 0.3922 0.1333 0.0997 0.0996]` m; **`type` ignored** (D6 = 0); joint order = `ur5_interface.joint_names` | D1 FK(0)=documented `gst0` exactly; D2 500 random q: ‖RᵀR−I‖ ≤ 1.3e-15, \|det R−1\| ≤ 8.9e-16, last row exact. D1b FK(`ur.home`) = [I-like R, p=(0, 0.2329, 1.0794)] consistent with upright arm (L1+L2+L3+L5, L4+L6). Lengths match `ur_description/config/ur5e/default_kinematics.yaml` (static). Historical `lab3_output.txt`: FK vs RViz `base_link→tool0` 3.4e-10 and 2.2e-10 on 2 configs (not hash-bound; log paths point to a different checkout). | **PARTIALLY_QUALIFIED** |
| `urBodyJacobian.m` | Body Jacobian 6×6 of tool0 | twist **[v; ω]**; same geometry as FK; `type` ignored | D3 500 random q: max ‖J_b − J_fd‖_F = 1.1e-9 (central diff, h=1e-6). Historical 3.7e-10. | **PARTIALLY_QUALIFIED** |
| `getXi.m` | SE(3) log → unnormalized twist [v; ω] | atan2 angle; π-branch at π−θ < 1e-4; small-angle series < 1e-3 | D4 500 random poses ≤ 7.2e-14; D8 θ = π−1e-3, π−1e-6, π: ≤ 1.3e-13 | **QUALIFIED** (function level; adoption needs [v; ω] approval) |
| `manipulability.m` | σ_min / det / inverse condition | — | D9 elbow q3=0: σ_min 2.4e-17; D10 wrist q5=0: 1.6e-17 (detects both singularity families) | **QUALIFIED** (function level; threshold unapproved) |
| `FINV.m`, `SKEW3.m` | SE(3) inverse; hat map | — | D5 ‖FINV(g)g − I‖ ≤ 1.3e-15; SKEW3 exercised by D2–D4 | **QUALIFIED** (function level). Path-shadowing hazard vs Lab2 variants remains (ISS-009) |
| `urRRcontrol.m` | Single-goal RR loop driving `ur` directly | finalerr **cm**, hist m; thresholds v<2 mm, ω<0.01 rad, σ_min<0.01 (unit-mixed); `J\ξ` undamped; avg joint speed ≤0.15 rad/s via `dt`; open-loop `pause(dt)`; 300 iterations; returns −1 for both singularity and non-convergence | Not executable offline (calls `move_joints`). Historical sim only: 0.163 cm converge; singular start → −1. No joint-limit/table/collision checks; no stop on error. Superseded in design by Member C module. | **UNVERIFIED** (historical only) |
| `tf_frame.m` | RViz frame publisher/reader (instructor) | ROS 2 topic `rdkdc/tf_msg`; `read_frame` timeout 10 s | Byte-identical to course workspace (VER-009); historical RViz use only | **UNVERIFIED** (needs ROS; useful for D's RViz checks) |
| `ur5_interface.m` | Required robot API (REQ-SW-02) | joint names order; `speed_limit 0.25` compared to rad/s; see TASK-010 notes in Member A HANDOFF | Historical Lab 2/3 sim use; static review only | **PARTIALLY_QUALIFIED** (stop/timeout/completion semantics unverified) |
| `lab3.m` | Lab 3 driver; publishes motion | — | Not executed by policy | not a reusable module |
| `urInvKin.m` / `ur5InvKin.m`, FK-vs-IK Test Function, Lab 3 handout, Keating [1] | — | — | Searched `/home/ubuntu/DDBRO` and `/home/ubuntu/rdkdc_ws` (filename + `.m` content): **not found** | **BLOCKED** (ISS-004) |

## 3. New cross-resource observation

- D7: Member C's `rdkdc_rr.kinematicsUR5e` equals Lab 3 FK exactly (max diff 0) and Body Jacobian to 1.6e-15 over 500 random q. So C's model **is the Lab 3 model**, not an independent check. Model correctness still rests on the historical RViz tf match plus the pending official FK-vs-IK test (RG-02 unchanged). C's source was copied, not modified.

## 4. Requirement coverage

| Requirement | Covered by | Status |
| --- | --- | --- |
| REQ-FRM-01/02 (base_link→tool0, UR5e) | urFwdKin | Partially: offline SE(3) validity + historical RViz match; official IK consistency BLOCKED; `pen_tip` (REQ-OBJ-06) not covered |
| REQ-SW-06 (FK vs official IK test) | — | BLOCKED |
| REQ-SW-04, REQ-CTL-03 (IK mode) | — | BLOCKED |
| REQ-CTL-02, REQ-MATH-02 (RR, Jacobian) | urBodyJacobian, getXi, manipulability, FINV | Math helpers verified offline; controller integration via C module (TASK-011) |
| REQ-SAFE-01 (singularity part) | manipulability | Detection verified; threshold, joint limits, table checks absent |
| REQ-SW-02 | ur5_interface | Available; runtime semantics unverified |
| REQ-SIM-01, REQ-ERR-01 | tf_frame (visualization) | Not started |

## 5. Reusable resources

getXi, FINV, SKEW3, manipulability (as-is, once [v; ω] and the canonical helper set are approved); urFwdKin and urBodyJacobian for UR5e/tool0 only, with documentation that `type` is ignored; ur5_interface and tf_frame as instructor APIs. urRRcontrol is reference material only (unit, safety and multi-waypoint gaps).

## 6. Remaining deficiencies

1. Official IK + FK-vs-IK test missing (ISS-004).
2. `type` argument ignored in FK/Jacobian (confirmed numerically): misleading if the team ever passes `"ur5"`.
3. No tool offset (`pen_tip`) support in Lab 3 FK/Jacobian; C's module adds `cfg.tool`.
4. urRRcontrol: cm/m units, ambiguous −1 return, unit-mixed σ_min threshold, no safety or stop handling.
5. Historical evidence not bound to file hashes; RViz tf match only re-checkable by D in simulation.
6. Joint limits in ur_description (±360°, elbow ±180°) are model limits, not team-approved safety limits.

## 7. Tasks that can be marked VERIFIED

**None.** Function-level results are recorded as sub-evidence; no Final Project task's full acceptance criteria are met.

## 8. Tasks requiring student development

- TASK-008 (B): official FK-vs-IK test; decide `type` handling and tool frame; document frame agreement.
- TASK-011 (C): RC-01/ISS-011, interface adoption, runtime/RViz evidence.
- TASK-012 (B): IK wrapper and best-solution selector after official IK arrives.
- TASK-009/010 (A): `ur_project.m` organization, I/O adapter and safety checks (table, joint limits, singularity threshold, stop).
- TASK-013 (D): RViz multi-pose runs; can reuse `tf_frame` to re-check FK vs `tool0`.

## 9. Critical blockers

- ISS-004 official IK/test (external TA).
- INTERFACES approval ([v; ω], units, tool, helper set, safety thresholds).
- Workbench measurements for safety limits.
