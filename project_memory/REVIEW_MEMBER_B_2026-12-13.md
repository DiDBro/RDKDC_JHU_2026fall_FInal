# Member B Deliverable Acceptance & Integration Review

- **Date / Session**: 2026-12-13T09:52+08:00 · `MA-20261213T095200+0800-5d9a1e47` · Reviewer: Member A — Di Xiao (Project Lead), agent: Antigravity / Gemini.
- **Verification ID**: **`VER-021`** (reusing verified baselines `VER-014`–`VER-020`; confirmed scope `DEC-011`: **UR5**, **Pen Gripper**, **RR & IK**, **Position Mode**, **20% speed scaling request**).
- **Reviewed Submission**: Local untracked directory `member_b_ik/` (39 files; combined manifest SHA-256 `2fbb72042f33bd732295aded5df8a026229f9de8c3cd3c696958ca49cb8d5a83`). Original 39 files remained 100% byte-identical before and after isolated verification.
- **Repository Baseline**: `b325b8a` on `feature/integration` (`origin/feature/kinematics` remains at `64bc8ff`, zero PRs).
- **Safety & Integrity**: Strictly read-only review; zero edits to `member_b_ik/`, `member_c_handoff/`, `members/member_b/`, or ROS controller configs; zero assignment code or new tests generated; zero robot driver/controller launches or physical hardware motion.

---

## 1. Executive Acceptance Verdict

**Overall Acceptance Classification: `CONDITIONALLY_ACCEPTED`**

- **Basis for Acceptance of Core Algorithms & Offline Module**:
  - Member B delivered a self-contained, namespaced UR5 kinematics and Position-Mode IK control package (`+rdkdc_ik/*`, `ur5FwdKin.m`, `setup_member_b.m`, `README.md`, `INTERFACE.md`, `METHOD.md`) that cleanly implements nominal UR5 DH forward kinematics, `[v; omega]` Body Jacobian, two-input UR5 IK wrapping (`ur5InvKin.m`), `tool0`↔`pen_tip` frame conversion and pivot calibration, constrained 8-branch IK selection (guarding `real()`, NaN/`Inf`, `2π` wrapping, joint limits, singularities, interior screening, and `segmentSafe`), full-path preflight planning, and closed-loop Position-Mode sequencing.
  - **Independently reproduced (`VER-021`)** on an isolated copy with zero edits:
    - **MATLAB R2025b Update 6 (`run_member_b_tests()`, exit 0)**: unmodified `test_ur5InvKin.m` (`n_tests = 1000`, `rng(42)`) mean abs joint error **`≤ 1.923e-14 rad`**; 30-config central-FD Body Jacobian max Frobenius error **`4.083e-10`**; **22/22** guard/failure tests pass; selection/singular-crossing and synthetic pivot calibration (`5.99e-17 m`) pass; all 3 mock-feedback trajectories (`samples` 151/151, `cycle` 321/321, `alternate` 321/321) pass with `maxPositionM ≤ 7.15e-7 m` and `maxRotationFro ≤ 1.414e-6`.
    - **Headless ROS 2 Jazzy UR5 URDF TF replay (`replay_tf.sh --headless`, isolated `ROS_DOMAIN_ID=88`, `LOCALHOST`, `robot_state_publisher` only, exit 0)**: exact bit-for-bit match to delivered `tf_summary.txt` across all **793 logged states** (`FK mismatch ≤ 5.056e-11 m` vs. `/opt/ros/jazzy/share/ur_description/urdf/ur.urdf.xacro ur_type:=ur5`).
  - `[T, Jb] = rdkdc_ik.model(q)` is **directly drop-in compatible** with Member C's `+rdkdc_rr` (`cfg.model`), providing ONE canonical UR5 FK + Body Jacobian across both IK and RR.
- **Why Conditional (Cannot Mark `ACCEPTED` or Close `TASK-008`/`TASK-012` as `VERIFIED`)**:
  1. **No live ROS 2 controller / `ur5_simulation.launch.py` RViz execution** (`replay_tf.sh` checks kinematic URDF TF only — zero `joint_trajectory_controller`, `ur_mid_control_node`, `ur5_interface.m`, tracking, timeout, or stop testing).
  2. **Technical integration caveats identified (`RB-01`–`RB-04`)**: fixed shoulder `O_1` height (`0.089159 m`) coupled to scalar `zMin` caps usable `zMin` at `0.029159 m` (`state.m:14`); 150–320 separate single-point `io.move(x, dt)` calls trigger zero-velocity stops and $1.5\times$ spline peak velocity in `ur5_interface.move_joints`; `ur5_interface.home` (`q3=0, q5=0`) is rejected as singular; mock tolerances (`1e-5 m`) are 10× tighter than UR5 `±0.1 mm` repeatability.
  3. **Unverified external & physical gates (`RB-05`–`RB-06`)**: physical Pen Gripper $g_{\text{tool0},\text{pen\_tip}}$ unmeasured; official Fall 2026 confirmation of 2023 `ur5InvKin.m` pending (`ISS-004`); `check_team_integration.m` could not be re-executed here (missing `../member_b_handoff/lab`); `INTERFACES.md` unsigned (`ISS-010`); no commit/PR on `origin/feature/kinematics`, `members/member_b/*` untouched, and **authorship/AI provenance (`DEC-009` / `REQ-AI-02`) not yet recorded**.

---

## 2. Actual Submitted File Inventory (`member_b_ik/`, 39 Files, Untracked/Unmodified)

Combined manifest SHA-256 (`original_manifest_before.sha256` == `after`): `2fbb72042f33bd732295aded5df8a026229f9de8c3cd3c696958ca49cb8d5a83`.

| Relative Path (`member_b_ik/...`) | Function / Artifact & Signature | Purpose | Dependencies | SHA-256 | Project Task | Source / Authorship Info |
| --- | --- | --- | --- | --- | --- | --- |
| `+rdkdc_ik/model.m` | `[T, Jb, points] = rdkdc_ik.model(q)` | Nominal UR5 DH FK (`base_link`←`tool0`), `[v; ω]` Body Jacobian, 6 DH origins `O_1..O_6` | MATLAB core | `8fb990fa8f3e0c3ef43bdf2c5bf36f390cfb871a160c6251aa9d68ae1f3b69e1` | `TASK-008`, `TASK-011` | Member B delivery *(AI vs. student split undeclared)* |
| `+rdkdc_ik/inverse.m` | `Q = rdkdc_ik.inverse(T, type)` | 2-arg UR5-only adapter wrapping `ur5InvKin(T)`; rejects `'ur5e'` | `pose`, `deps/ur5InvKin` | `d7cc82855232965419c1d6df16bb6b2834c49145e8427f08323a65d335b4ce55` | `TASK-012` | Member B delivery |
| `+rdkdc_ik/select.m` | `[next, d] = rdkdc_ik.select(q, target, c)` | 8-branch IK validation (`real()` FK check, NaN/Inf, `2π` wrap, limits, table, singularity, crossing, interior, `segmentSafe`) & budget-weighted min-norm selector | `checkConfig`, `tool0`, `state`, `c.solver`, `c.segmentSafe` | `0c5779ed095307a58b7aeef62aafd8ed38de7c62e1f00bd1c571a8c5846eda6a` | `TASK-012` | Member B delivery |
| `+rdkdc_ik/plan.m` | `p = rdkdc_ik.plan(q, targets, c)` | Full-path offline preflight; discards prefix if any waypoint fails | `checkConfig`, `pose`, `select` | `986bd6dbca4416afe26d83e4eb726adb4a3ad5276342518a21dfaa417c2ed282` | `TASK-012`, `TASK-009` | Member B delivery |
| `+rdkdc_ik/follow.m` | `r = rdkdc_ik.follow(targets, c, io)` | Position-Mode closed-loop sequencer via A's `read/move/wait/stop`; updates `finalJoints` immediately on every `read()` | `plan`, `select`, `state`, `io` callbacks | `fbcf4f3f73edabba071a0fc06cf35e1a3712b00138e48843153c24776a14864e` | `TASK-012`, `TASK-009` | Member B delivery |
| `+rdkdc_ik/state.m` | `d = rdkdc_ik.state(q, target, c)` | Evaluates controlled pose, `d_R3`, `d_SO3` (`rotationErrorFro`), `angleErrorRad`, scaled `sigmaMin`, height `clearanceM`, limits/table/singularity | `model` | `a136442564e9e62788f4c38632ba0477a1e1279e3eaa16be70c175192c1ed929` | `TASK-008`, `TASK-010`, `TASK-012` | Member B delivery |
| `+rdkdc_ik/tool0.m` | `T = rdkdc_ik.tool0(target, X)` | Converts `base_link`←`pen_tip` target back to `base_link`←`tool0` (`target * inv(X)`) | `pose` | `416e82cb8628b1f3cf2add9e4e5b47ba5d8a3e92eae2b21bb7b24b2871a0150d` | `TASK-008`, `TASK-012` | Member B delivery |
| `+rdkdc_ik/pivot.m` | `[X, info] = rdkdc_ik.pivot(poses, RtoolTip)` | Least-squares fixed-point pivot calibration for mounted Pen Gripper translation | `pose` | `395e587a5accbca7d318eed6c0e7975616cbd56a272dc95a5af6361da0a3a1b3` | `TASK-008` | Member B delivery |
| `+rdkdc_ik/checkConfig.m` | `rdkdc_ik.checkConfig(c)` | Strict config validator (`jointLimits ≤ [2;2;1;2;2;2]π`, `maxSpeed ≤ 0.25`, positive scalars, handles) | `pose` | `8f754d3cdcc2551b4d88a613b16e691f4690db8376b7c02dac301897b0d93db8` | `TASK-010`, `TASK-012` | Member B delivery |
| `+rdkdc_ik/pose.m` | `rdkdc_ik.pose(T)` | Strict `SE(3)` validator (finite real 4×4, row 4 `<1e-10`, `‖R'R-I‖_F<1e-8`, `|det-1|<1e-8`) | MATLAB core | `133b1e747d1550dd6a2e473249ee736eaa0b26c6c676175ba07995a79f7165c0` | `TASK-008`, `TASK-012` | Member B delivery |
| `+rdkdc_ik/jointOrder.m` | `q = rdkdc_ik.jointOrder(names, positions)` | Reorders ROS `/joint_states` vector to UR5 `ur5_interface.joint_names` | MATLAB core | `1d4aec3071f63cdbf9ef765b63503f448eb77624d5dc0217c7e35b41ab490203` | `TASK-009`, `TASK-010` | Member B delivery |
| `ur5FwdKin.m` | `T = ur5FwdKin(q)` | 1-arg compatibility wrapper calling `rdkdc_ik.model(q)` for unmodified `test_ur5InvKin.m` | `rdkdc_ik.model` | `639ee8a505670af3b0e457ef5441a756396a8dff368f5fdd23647992aa767e03` | `TASK-008` | Member B delivery |
| `setup_member_b.m` | `setup_member_b()` | Adds root & `deps` to path and asserts `which()` path hygiene | MATLAB `addpath`/`which` | `5391427ccb83500fbfabaec1bef15ec12c3b0a27b43ea69e91e3b996f4b517af` | `TASK-008`, `ISS-009` | Member B delivery |
| `deps/ur5InvKin.m`, `deps/DH.m`, `deps/test_ur5InvKin.m` | `ur5InvKin(gd)`, `DH(a,α,d,θ)`, test script | Bundled instructor 2023 UR5 IK, DH helper, and 1,000-test script (**byte-identical** to `ur5InvKin/ur5InvKin/*`) | `deps/ROTX`, `deps/ROTZ`, `ur5FwdKin` | `77a155ee...`, `aa2a7bed...`, `2e7bfa05...` | `TASK-008`, `TASK-012` | Instructor-provided (Long Qian / Jakub Piwowarczyk 2023; **keep out of Git**) |
| `deps/ROTX.m`, `deps/ROTZ.m` | `R = ROTX(a)`, `R = ROTZ(a)` | 4-line standard right-handed elementary rotations | MATLAB core | `34e6c393...`, `169528fe...` | `TASK-008` | Member B utility copy (mathematically identical to Lab 1) |
| `run_member_b_tests.m` | `s = run_member_b_tests()` | Strictly offline MATLAB regression suite (writes `results/*.csv`, `summary.json`) | `+rdkdc_ik`, `deps`, `tests/*.m` | `20d2df81ab16080cfd641b0c13d9afda54235ae49dcb4cf0b7c07c66ca4ac680` | `TASK-008`, `TASK-012` | Member B test suite |
| `check_team_integration.m` | `s = check_team_integration(labDir, memberCDir)` | Cross-checks `rdkdc_ik.model` vs. sibling UR5 Lab 3 & runs Member C `rdkdc_rr.follow` | Missing `../member_b_handoff/lab`, `../member_c_handoff` | `ca886f94a1cfad1c06f5c56c037919771cac191613adfc32ec22cab5fed7420b` | `TASK-008`, `TASK-011` | Member B integration test |
| `tests/{Bench,checkFailures,demoPath,fixture}.m` | Mock robot, 22 guard tests, synthetic cycle, synthetic cfg | Strictly offline test fixtures (no ROS/hardware) | `+rdkdc_ik` | `3840231d...`, `2777c982...`, `fea2905f...`, `52ee0d47...` | `TASK-008`, `TASK-012` | Member B test fixtures |
| `tests/replay_tf.{py,sh}` | Headless/RViz UR5 URDF TF replay | Spawns `robot_state_publisher` (`ur_type:=ur5`) on isolated `ROS_DOMAIN_ID=88` `LOCALHOST` `/mb_fixture/*` (no driver/controller) | ROS 2 Jazzy `ur_description`, `xacro`, `robot_state_publisher`, `tf2_ros` | `77063be2...`, `12b259c7...` | `TASK-008`, `TASK-013` | Member B verification harness |
| `README.md`, `INTERFACE.md`, `METHOD.md` | Package guide, A/B/C/D contract, IK selection rationale | Documents interfaces, branch-selection algorithm (`REQ-CTL-03`), measured results & boundaries | None | `fd69dcfa...`, `99d82f03...`, `5e060d2e...` | `TASK-008`, `TASK-012`, `TASK-015` | Member B documentation |
| `results/{summary.json,offline.txt,team_check.txt,tf_summary.txt,rviz.txt,state_publisher.txt,samples.csv,cycle.csv,alternate.csv,tf_check.csv}` | Self-reported test artifacts (10 files) | Delivered R2026a Update 5 + ROS 2 Jazzy replay evidence | Generated by tests | `5bc32a3d...` et al. (full hashes in private manifest) | `TASK-008`, `TASK-012` | Member B self-reported outputs |

---

## 3. Function & Interface Summary Table

| Function | Inputs (Shapes, Units, Frames) | Outputs | Failure Behavior | Integration Readiness |
| --- | --- | --- | --- | --- |
| `rdkdc_ik.model(q)` | `q`: `6×1` real finite double, `rad`, `ur5_interface` order | `T` (`4×4` `base_link`←`tool0`, `m`), `Jb` (`6×6` `[v; ω]`), `points` (`3×6` DH origins `O_1..O_6`) | `validateattributes` error | **Ready for immediate reuse** by A, B, C (`cfg.model = @rdkdc_ik.model`) |
| `rdkdc_ik.inverse(T, type)` | `T`: `4×4` `SE(3)` `base_link`←`tool0`; `type`: `'ur5'` | `Q`: `6×8` raw rad matrix from `ur5InvKin(T)` | Errors on invalid `SE(3)` or `type ~= 'ur5'` | **Ready** (always wrap via `select`, never trust raw `Q`) |
| `rdkdc_ik.tool0(target, X)` | `target`: `4×4` `base_link`←`pen_tip`; `X`: `4×4` `tool0`←`pen_tip` | `T`: `4×4` `base_link`←`tool0` | `pose` validation error | **Ready** (awaiting physically measured `X`) |
| `rdkdc_ik.pivot(poses, RtoolTip)` | `poses`: `4×4×N` (`N≥3`) `base_link`←`tool0`; `RtoolTip`: `3×3` `SO(3)` | `X` (`4×4`), `info` (`fixedPointM`, `rmsM`, `maxM`, `condition`, `residualsM`) | Errors if `N<3` or `s(end)≤1e-6*s(1)` | **Ready** for lab Pen Gripper calibration |
| `rdkdc_ik.select(q, target, c)` | `q` (`6×1`), `target` (`4×4` `base`←`pen_tip`), `c` (strict config struct) | `next` (`6×1` or `[]`), `d` (status, branch, cost, `reasons{1:8}`, `residuals(2,8)`, errors, `sigmaMin`, `clearanceM`) | Fail-closed (`next=[]`, explicit status & reasons); never clamps | **Ready w/ caveats** (`RB-01` `O_1` vs. `zMin`, `RB-03` `ur.home` singular) |
| `rdkdc_ik.plan(q, targets, c)` | `q` (`6×1`), `targets` (`4×4×N`), `c` | `p` (`success`, `status`, `joints` `6×N`, `branch` `1×N`, `failedIndex`, `failure`) | Discards prefix on any failure (`joints=[]`) | **Ready** for pre-motion preflight & multi-waypoint planning |
| `rdkdc_ik.follow(targets, c, io)` | `targets` (`4×4×N`), `c`, `io` (`read/move/wait/stop` handles) | `r` (`success`, `status`, `waypointsReached`, `history`, `finalJoints`, `commands`, `preflight`, `failure`, `exception`, `stopException`) | Preflights first; updates `finalJoints` on every read; calls `io.stop()` on any abort/exception | **Conditionally ready** (needs A's bounded `io` adapter + RViz check of `RB-02` stop-start behavior & `RB-04` tolerances) |
| `rdkdc_ik.jointOrder(names, pos)` | ROS `JointState` `names` & `positions` | `q` (`6×1` ordered to UR5 joints) | Errors on missing/duplicate names | **Ready for immediate reuse** in A's `io.read()` |

---

## 4. `TASK-008` Acceptance Matrix (UR5 FK, Frame Conventions & FK-vs-IK Qualification)

| Sub-Criterion | Student Impl | Static Review | Offline / URDF Tests | Status | Evidence & Remaining Gate |
| --- | --- | --- | --- | --- | --- |
| `008-1` UR5 nominal FK (`base_link`←`tool0`) | Complete (`model.m`, `ur5FwdKin.m`) | PASS (`default_kinematics.yaml` exact 6-digit match) | PASS (`VER-021`: `test_ur5InvKin` `≤1.92e-14 rad`; Jazzy URDF TF `≤5.06e-11 m` over 793 poses) | **`VERIFIED`** (offline + URDF TF) | Live `ur5_simulation.launch.py` RViz check tracked in `TASK-013` |
| `008-2` DH-to-POE & `theta1+pi` alignment | Complete (`model.m:8`) | PASS (matches `ur_macro.xacro:278–286` & `ur5InvKin.m:130`) | PASS (`VER-017`/`020`/`021`) | **`VERIFIED`** | None |
| `008-3` Official FK-vs-IK Test Function (`REQ-SW-06`) | Complete (`ur5FwdKin.m` + `deps/test_ur5InvKin.m`) | PASS (unmodified instructor script, SHA-256 verified) | PASS (`VER-021`: 1,000 samples mean error `≤1.92e-14 rad`) | **`PARTIALLY_VERIFIED`** | Official Fall 2026 confirmation of 2023 `ur5InvKin.m` still open (`ISS-004`) |
| `008-4` Pen Gripper frame math & calibration (`REQ-FRM-04`) | Complete (`tool0.m`, `state.m`, `pivot.m`) | PASS (adjoint Jacobian matches C; `pivot` checks SVD diversity) | PASS (`VER-021`: round-trip `0`, synthetic pivot `5.99e-17 m`) | **`PARTIALLY_VERIFIED`** | Physical lab measurement of mounted Pen Gripper $g_{\text{tool0},\text{pen\_tip}}$ (`122.28 mm` `SHOULD MEASURE`) still unperformed |
| `008-5` Path hygiene & canonical helper policy (`ISS-009`) | Complete (`setup_member_b.m`) | PASS (no `genpath`; asserts `which()`) | PASS (`VER-021`) | **`PARTIALLY_VERIFIED`** | `deps/{ROTX,ROTZ}.m` add 3rd bytewise copy; human sign-off of canonical folder in `INTERFACES.md` pending (`ISS-010`) |
| `008-6` Live `ur5_simulation.launch.py` RViz & PR governance | Not yet run / no PR | N/A | Only `robot_state_publisher` replay run (no driver/controller) | **`TEST_PENDING`** | Needs Member D live UR5 RViz run (`TASK-013`), `INTERFACES.md` sign-off, and Member B commit/PR on `feature/kinematics` |
| **Overall `TASK-008`** | **Completed locally** | **Passed w/ caveats** | **Offline + URDF TF passed** | **`TEST_PENDING`** *(upgraded from `BLOCKED`)* | Cannot mark `VERIFIED` until physical `g_tool0_pen`, `ISS-004` confirmation, `INTERFACES.md` sign-off, live RViz & PR complete |

---

## 5. `TASK-012` Acceptance Matrix (UR5 IK Control, Selector & Rationale)

| Sub-Criterion | Student Impl | Static Review | Offline Tests | Status | Evidence & Remaining Gate |
| --- | --- | --- | --- | --- | --- |
| `012-1` UR5 2-arg IK wrapper (`REQ-SW-04`) | Complete (`inverse.m`) | PASS (accepts `'ur5'`, rejects `'ur5e'`, wraps `ur5InvKin.m`) | PASS (`VER-021`) | **`PARTIALLY_VERIFIED`** | Needs official confirmation of 2023 `ur5InvKin.m` (`ISS-004`); replaceable cleanly via `cfg.solver` |
| `012-2` Unreachable (`real()`), NaN/Inf & `2π` wrap guards | Complete (`select.m:20–39`) | PASS (FK residual check catches `real()`; never clips limits) | PASS (`VER-021`: `[2,0,0]` rejected, synthetic NaN/Inf/complex rejected, J6 `±π` wrap passed) | **`VERIFIED`** (offline) | Minor: `RB-07` diagnostic order & direct real-`ur5InvKin` `θ5=0` target test recommended |
| `012-3` Singularity, joint-limit & clearance filtering | Complete (`state.m`, `select.m:49–58`) | **CAVEAT (`RB-01`, `RB-03`)**: fixed `O_1` height caps scalar `zMin ≤ 0.0292 m`; `ur.home` rejected as singular | PASS (`VER-021`: 22/22 guard checks + singular crossing test) | **`PARTIALLY_VERIFIED`** | Resolve `RB-01` (`O_1` vs. operational `zMin`) & `RB-03` (non-singular home in `ur_project.m`) |
| `012-4` "Best" branch selector & report rationale (`REQ-CTL-03`) | Complete (`select.m:60–64`, `METHOD.md:11–21`) | PASS (budget-normalized L2 joint-step cost; transparent rationale & limitations) | PASS (`VER-021`: cost-ranking test selects branch 8 over branch 1) | **`VERIFIED`** (offline & draft rationale) | Member D incorporates into final report (`TASK-015`) |
| `012-5` Position-Mode sequencing (`plan.m`, `follow.m`) & speed ceiling | Complete (`checkConfig.m:9`, `plan.m`, `follow.m`) | **CAVEAT (`RB-02`, `RB-04`)**: single-point `io.move(x,dt)` × 320 risks stop-start chatter & $1.5\times$ spline peak velocity; mock `1e-5 m` tol < UR5 `±0.1 mm` | PASS (`VER-021`: 151 + 321 + 321 mock waypoints, drift `1e-6 rad`, stall/timeout/stop tests) | **`TEST_PENDING`** | Needs A's bounded `io` adapter, RViz `ur5_simulation.launch.py` smoothness/stop verification (`TASK-013`), and realistic UR5 tolerances |
| `012-6` Branch/PR, provenance & human sign-off | Incomplete (`RB-06`) | **GAP**: untracked local drop, no provenance statement, no PR on `feature/kinematics` | N/A | **`BLOCKED`** (process) | Member B declares authorship/AI provenance (`DEC-009`), updates `members/member_b/*`, pushes `feature/kinematics`, opens PR |
| **Overall `TASK-012`** | **Completed locally** | **Passed w/ `RB-01`–`07`** | **Offline passed** | **`TEST_PENDING`** *(upgraded from `BLOCKED`)* | Cannot mark `VERIFIED` until `RB-01`/`02`/`04`/`06`, `ISS-004`/`010`, and live UR5 RViz execution complete |

---

## 6. Actual Independent Verification Results (`VER-021`)

Executed in strictly isolated copy `ai_records/MA-20261213T095200+0800-5d9a1e47/offline_copy/` (original `member_b_ik/` hashes verified 100% identical before & after):

1. **MATLAB Offline Regression (`run_member_b_tests()`, exit `0`)**:
   - **Environment**: MATLAB `25.2.0.3312555 (R2025b) Update 6` (Member B delivered on R2026a Update 5); command: `matlab -nodisplay -nosplash -sd <isolated> -logfile matlab_rerun.log -batch "restoredefaultpath; s = run_member_b_tests();"`.
   - **Official `test_ur5InvKin.m` (`n_tests = 1000`, `rng(42)`)**: mean absolute joint errors = `[2.616e-16, 5.246e-15, 7.861e-15, 1.217e-14, 1.923e-14, 4.936e-15]` rad (exact match to R2026a).
   - **Body Jacobian FD check (`30` random `q`, `h = 1e-6`)**: `maxBodyJacobianError = 4.0833e-10` (Frobenius).
   - **Guard / Failure suite (`checkFailures.m`)**: **`22/22` passed** (already-reached no-move, NaN/Inf/complex/FK-residual/wrist-zero columns, J6 `±π` wrap & bound rejection, table clearance, singular start, elbow `>π` limit, speed/step limits, non-logical `segmentSafe`, preflight prefix withholding on unreachable `[2,0,0]`, `maxSpeed > 0.25` rejection, invalid solver/pose/missing field, feedback stall `tracking_error`, post-preflight joint jump, wait timeout + stop exception retention).
   - **Selection & Singular Crossing (`checkSelection`)**: elbow singular crossing rejected (`branch 2` chosen over `branch 1`); cost ranking chose lower-cost `branch 8` over `branch 1` (`norm < 1e-12`).
   - **Pen Tool & Pivot Calibration (`checkTool`)**: `tool0` round-trip error = **`0`**, synthetic 10-pose pivot translation error = **`5.992e-17 m`**, degenerate orientation diversity rejected.
   - **Simulated Closed-Loop Paths (instantaneous `Bench` mock + `1e-6 rad` J1 drift, `dt = 0.30 s`, `maxSpeed = 0.05 rad/s`)**:
     - `samples` (`gst1`→`gst2` `tool0`, 151 pts): `151/151` reached (`150` cmds), `maxPositionM = 6.495e-7 m`, `maxRotationFro = 1.414e-6`, `minClearanceM = 0.02916 m`, `minSigma = 0.1299`, `maxAvgSpeed = 0.00791 rad/s`.
     - `cycle` (synthetic push-return, `[0.049, 0, 0.12228]` m tool, 321 pts): `321/321` reached (`320` cmds), `maxPositionM = 6.868e-7 m`, `maxRotationFro = 1.414e-6`, `minClearanceM = 0.02916 m`, `minSigma = 0.0954`, `maxAvgSpeed = 0.01581 rad/s`.
     - `alternate` (second start + rotated tool `[-0.01, 0.012, 0.105]` m + 90° Z, 321 pts): `321/321` reached (`320` cmds), `maxPositionM = 7.155e-7 m`, `maxRotationFro = 1.414e-6`, `minClearanceM = 0.02916 m`, `minSigma = 0.0966`, `maxAvgSpeed = 0.02101 rad/s`.
   - **Warnings / Failures**: Zero warnings, zero failed assertions.
2. **Independent Headless ROS 2 Jazzy UR5 URDF TF Replay (`tests/replay_tf.sh --headless`, exit `0`)**:
   - **Command**: `PATH="/usr/bin:/bin:/usr/local/bin:$PATH" bash <isolated>/tests/replay_tf.sh --headless` (system Python 3.12 to avoid Conda 3.13 conflict; isolated `ROS_DOMAIN_ID=88`, `LOCALHOST`, `robot_state_publisher` only — zero driver/controller/motion).
   - **Observed Results (793 logged states, bit-for-bit match to delivered `tf_summary.txt`)**:
     - `samples` (151): max TF-vs-MATLAB FK mismatch = **`2.9007e-11 m`**.
     - `cycle` (321): max TF-vs-MATLAB FK mismatch = **`5.0555e-11 m`**.
     - `alternate` (321): max TF-vs-MATLAB FK mismatch = **`4.5192e-11 m`**.
   - **Warning (benign ROS 2 Jazzy deprecation)**: `robot_state_publisher` warns about passing URDF filename as positional CLI argument instead of `robot_description` parameter.
3. **Not Re-Executed Here (`check_team_integration.m`)**:
   - Requires sibling `../member_b_handoff/lab/urFwdKin.m` (not present in this workspace; local `Lab3/` is unmodified UR5e-hardcoded). Member B's self-reported `results/team_check.txt` (`maxFkFro = 1.737e-15`, `maxJacobianFro = 2.495e-15`, Member C RR `3` waypoints in `40` commands, `rrLastPositionM = 7.980e-6 m`) is recorded as **self-reported only**, not independently re-executed here.
4. **Coverage Gaps & Verification Limitations**:
   - No live `ur5_simulation.launch.py` (`joint_trajectory_controller` + `ur_mid_control_node` + `ur5_interface.m`) test; no Position-Mode stop/timeout/freshness test; no physical Pen Gripper/workbench/cube test; no direct real-`ur5InvKin` test on a `theta5=0` target pose; `fixture.m` uses synthetic limits & `segmentSafe = @(a,b,dt)true`.

---

## 7. UR5 Model Compatibility

- **Verified 100% consistent with confirmed UR5 (`DEC-011`)**: `model.m` uses exact ROS 2 Jazzy `ur_description/config/ur5/default_kinematics.yaml` parameters (`d1=0.089159, a2=-0.425, a3=-0.39225, d4=0.10915, d5=0.09465, d6=0.0823` m) and `diag([-1 -1 1 1])` base rotation matching `ur_macro.xacro:278–286` and `ur5InvKin.m:130`.
- Independently confirmed both algebraically against unmodified `test_ur5InvKin.m` (`≤ 1.923e-14 rad`) and geometrically against installed ROS 2 Jazzy `ur_description` UR5 URDF (`≤ 5.056e-11 m` across 793 states).
- Resolves `ISS-009` UR5e hardcoding and unused `type` argument (`rdkdc_ik.inverse` enforces `'ur5'` and rejects `'ur5e'`).

---

## 8. Pen Gripper Compatibility

- **Software architecture fully ready**: `tool0.m` converts desired `pen_tip` targets back to `tool0` (`REQ-FRM-04`); `state.m:5–8` transforms both FK and Body Jacobian using the exact `[v; ω]` adjoint convention; `pivot.m` provides a validated calibration solver for estimating mounted tip translation in lab.
- **Physical geometry remains unmeasured**: `cycle` test offset `[0.049, 0, 0.12228]` m and `alternate` offset `[-0.01, 0.012, 0.105]` m are synthetic/provisional demo values ONLY. Physical measurement (axial length, lateral sign/offset, orientation `RtoolTip`, mass/CoG) is required before hardware deployment.

---

## 9. Member B & Member C Integration Compatibility

| Dimension | Member B (`+rdkdc_ik`) | Member C (`+rdkdc_rr`) | Compatibility Verdict |
| --- | --- | --- | --- |
| **Robot Model** | **UR5** (`rdkdc_ik.model`: exact `default_kinematics.yaml`) | **UR5e** (`kinematicsUR5e`: incompatible w/ `DEC-011`) | **Directly resolvable**: set `cfg.model = @rdkdc_ik.model` in Member C (`[T0, J0] = cfg.model(q)` signature matches 100% — eliminates duplicate FK/Jacobian!) |
| **Frame, Twist & Units** | `base_link`←`tool0`, `[v; ω]`, SI (`m`, `rad`, `s`), `ur5_interface` joint order | `base_link`←`tool0`, `[v; ω]`, SI (`m`, `rad`, `s`), `ur5_interface` joint order | **100% COMPATIBLE** |
| **Pen Gripper (`cfg.tool`)** | `T = T*X`, `Jtip = Ad^{-1}(X)*J`, `tool0(target, X)` | `T = T0*cfg.tool`, `J = Ad^{-1}(cfg.tool)*J0` | **100% COMPATIBLE** — both modes share identical `X` (`g_tool0_pen`) |
| **Position Mode & `io` Contract** | `io = struct('read','move','wait','stop')` + `cfg.segmentSafe(qFrom,qTo,dt)` | `io = struct('read','move','wait','stop')` + `cfg.segmentSafe(qFrom,qTo,dt)` | **100% COMPATIBLE** — ONE Member A Position-Mode `io` adapter serves BOTH RR and IK! |
| **Exception Safety (`finalJoints`)** | Updates `r.finalJoints = q` **immediately after every `io.read()`** (`follow.m:13,21,30`) | Updates `finalJoints` after `step()` (`ISS-011` / `RC-01` still open in C) | B's `follow.m` is clean; C still needs to fix `ISS-011` |
| **Telemetry (`REQ-ERR-01`)** | Logs `positionErrorM`, `rotationErrorFro`, `angleErrorRad`, `sigmaMin`, `jointSpeed`, `clearanceM`, `branch` | Logs `positionErrorM`, `rotationErrorFro`, `angleErrorRad`, `sigmaMin`, `jointSpeed` | **COMPATIBLE** for Member D's logger (`TASK-013`/`015`) |
| **Speed Ceiling** | Enforces `maxSpeed ≤ 0.25 rad/s` in `checkConfig.m:9` | No hardcoded `0.25` cap in `step.m` (A must pass `≤ 0.25`) | Compatible; both check average speed only (spline peak check needed in A's adapter/RViz) |

---

## 10. Remaining Defects & Severity

| ID | Severity | Location | Technical Finding & Impact | Owner / Required Action |
| --- | --- | --- | --- | --- |
| **`RB-01`** | **P1 (Functional / Safety Config)** | `+rdkdc_ik/model.m:20`, `state.m:14` | `points(:,1)` is the **fixed shoulder frame `O_1`** (`z = d1 = 0.089159 m`, invariant to `q`). Applying scalar `c.zMin` to `O_1` with `radii(1)=0.060` yields `0.029159 m` max clearance — any operational whiteboard/table exclusion `zMin > 0.029159 m` falsely rejects **every** robot configuration as `'table'`. | Member B (with A): decouple fixed base/shoulder height from operational moving-link/tool `zMin` (or document separate base vs. link clearance bounds) |
| **`RB-02`** | **P1 (Motion Quality / Speed)** | `+rdkdc_ik/follow.m:28` vs. `ur5_interface.m:157` | Sending 150–320 dense single-point `io.move(x, dt)` calls triggers zero-velocity stops at every waypoint (stop-start chatter, ~96 s/cycle at `dt=0.30 s`) and $1.5\times v_{\text{avg}}$ cubic-spline peak speeds (`0.375 rad/s` if `maxSpeed=0.25`). | Member A & D (with B): benchmark `rdkdc_ik.follow` vs. `rdkdc_ik.plan` + multi-waypoint `move_joints` in live `ur5_simulation.launch.py` RViz (`TASK-013`) and maintain peak-velocity margin |
| **`RB-03`** | **P1 (Integration / Startup)** | `+rdkdc_ik/state.m:19`, `select.m:49` vs. `ur5_interface.m:14` | `ur5_interface.home = [0 -pi/2 0 -pi/2 0 0]'` sits simultaneously at elbow (`q3=0`) and wrist (`q5=0`) singularities and is rejected as `'singularity'`. | Member A (`TASK-009`): define a non-singular team `"home"` (`REQ-OBJ-05`) or transition via joint-space move before invoking IK/RR |
| **`RB-04`** | **P2 (Hardware Readiness)** | `tests/fixture.m:5–6`, `follow.m:37–39` | Synthetic `positionTolerance = 1e-5 m` is 10× tighter than UR5 `±0.1 mm` repeatability, and `follow.m` aborts immediately on `'tracking_error'`. | Member A/B/D: qualify realistic RViz (`~1 mm`) and hardware (`~2 mm`, `0.01 rad`) tolerances per `UR5_PARAMETER_QUALIFICATION.md` |
| **`RB-05`** | **P2 (Verification & Resource Gaps)** | `check_team_integration.m:4`, `deps/ur5InvKin.m`, `METHOD.md:35` | `check_team_integration.m` relies on missing sibling `../member_b_handoff/lab` (not independently re-executed here); physical Pen Gripper $g_{\text{tool0},\text{pen\_tip}}$ unmeasured; official Fall 2026 confirmation of 2023 `ur5InvKin.m` pending (`ISS-004`). | Member A/B: confirm 2023 `ur5InvKin.m` w/ TA; measure Pen Gripper via `pivot.m` in lab; re-verify B+C integration cleanly without external sibling path |
| **`RB-06`** | **P2 (Governance / Provenance)** | `origin/feature/kinematics`, `members/member_b/*` | Untracked local folder drop; `origin/feature/kinematics` untouched (`64bc8ff`); `members/member_b/*` unupdated; `MB-ONBOARD-001` ack & `INTERFACES.md` sign-off pending; **student vs. AI provenance (`DEC-009` / `REQ-AI-02`) undeclared** and AI transcript unarchived. | Member B: record truthful provenance & private AI archive (`TASK-006`), update `members/member_b/*`, commit approved non-restricted files on `feature/kinematics`, open PR |
| **`RB-07`** | **P3 (Minor Diagnostics / Tests)** | `+rdkdc_ik/select.m:33–39`, `follow.m:17`, `tests/checkFailures.m` | (a) `select.m` checks `s.status` before `fk_residual`, masking `fk_residual` as reason when a bogus `real()` branch also violates table/singularity; (b) no direct test of real `ur5InvKin(gd)` on a `θ5=0` target; (c) `follow.m` calls `io.stop()` on pre-motion preflight failure (`io.stop()` must be idempotent when idle); (d) `deps/{ROTX,ROTZ}.m` add a 3rd bytewise copy. | Member B (diagnostics/test polish); Member A (ensure idempotent `io.stop()`) |

---

## 11. Resolved & Unresolved Blockers

- **Substantially Mitigated (Not Fully Closed)**:
  - **`ISS-009` (UR5 Model / Twist / Path Hazards)**: Member B's `+rdkdc_ik/model.m` resolves the UR5e-hardcoded FK/Body-Jacobian gap for BOTH B and C (`cfg.model = @rdkdc_ik.model`), unifies `[v; ω]` and SI units, and enforces `setup_member_b.m` path hygiene. Remains **OPEN** for human sign-off of canonical helper set in `INTERFACES.md` and Member C switching off `kinematicsUR5e.m`.
- **Unresolved (Remain `OPEN`)**:
  - **`ISS-004`**: Official Fall 2026 instructor confirmation of the bundled 2023 1-arg `ur5InvKin.m` and local placement of `UR5_Inverse_Kinematics.pdf` (Keating `[1]`).
  - **`ISS-010` / `INTERFACES.md`**: Member B, C, D role acknowledgements & human team sign-off of the 8-item checklist (`INTERFACES.md` remains **DRAFT**).
  - **`ISS-011`**: Member C's `finalJoints` exception-path bug (`RC-01`), UR5 model switch (`cfg.model = @rdkdc_ik.model`), PR on `feature/rr-control`, and RViz verification.
  - **`ISS-013`**: 20% speed scaling vs. unscaled `joint_trajectory_controller` & `ur5_interface.speed_limit = 0.25 rad/s`; **UNVERIFIED** Position-Mode stop/cancel/timeout/completion behavior; missing `ur5_calibration.yaml` check; unmeasured physical Pen Gripper & workbench $z_{\text{table}}$. *(Offline IK tests do NOT close hardware/runtime safety blockers.)*
  - **`ISS-005` / `ISS-006`**: Team AI transcript exports (including Member B provenance/transcript), Turn 4 redaction, `AMB-01` (3rd case), `AMB-08` (`TEAM#`/demo slot), `AMB-10` (AI PDF bundling).

---

## 12. Tasks That Can Legitimately Be Closed

- **Global tasks eligible to be marked `VERIFIED` / closed**: **NONE.**
- **Status upgrades supported by `VER-021` evidence**:
  - **`TASK-008`**: `BLOCKED` → **`TEST_PENDING`** (UR5 FK, Body Jacobian, `test_ur5InvKin`, and 793-state ROS 2 Jazzy URDF TF check verified; awaiting physical `g_tool0_pen`, `ISS-004` TA confirmation, `INTERFACES.md` sign-off, live `ur5_simulation.launch.py` RViz check, and Member B PR).
  - **`TASK-012`**: `BLOCKED` → **`TEST_PENDING`** (UR5 IK wrapper, 8-branch selector, preflight planner, Position-Mode follower, and report rationale implemented and offline-verified; awaiting `RB-01`–`RB-06` closure, `ISS-004`/`010`, and live UR5 RViz execution).

---

## 13. Resources Member A Can Immediately Reuse (Local Workspace Only — Keep Out of Public Git)

1. **`rdkdc_ik.model(q)`** — Single canonical UR5 nominal FK (`base_link`←`tool0`), `[v; ω]` Body Jacobian, and DH origins for BOTH IK and Member C's RR (`cfg.model = @rdkdc_ik.model`).
2. **`rdkdc_ik.jointOrder(names, positions)`** — Ready-made ROS `/joint_states` name-to-index mapper for Member A's bounded `io.read()`.
3. **`rdkdc_ik.tool0(target, X)` & `rdkdc_ik.pivot(poses, RtoolTip)`** — Pen Gripper frame conversion and physical lab pivot-calibration utility.
4. **`rdkdc_ik.plan`, `rdkdc_ik.select`, `rdkdc_ik.follow`, `rdkdc_ik.inverse`** — Position-Mode IK planning/execution stack sharing the exact `io` (`read/move/wait/stop`) and `segmentSafe` callback contract as Member C's `rdkdc_rr.follow` (observing `RB-01`–`RB-04` and idempotent `io.stop()`).
5. **`member_b_ik/METHOD.md`** — Draft IK branch-selection rationale for Member D's report (`REQ-CTL-03`, `TASK-015`).

---

## 14. Remaining Student Actions

- **Member B (Chuhan Zhang)**: Fix or clarify `RB-01` (fixed `O_1` vs. scalar `zMin`) & `RB-07` (optional diagnostic order + `θ5=0` real-IK test); declare truthful authorship/AI provenance & archive private AI chat (`DEC-009`, `TASK-006`); update `members/member_b/*` (acknowledge `MB-ONBOARD-001`); commit permitted files on `feature/kinematics` (excluding restricted instructor `deps/{ur5InvKin,DH,test_ur5InvKin}.m` from public Git) and open PR; sign off `INTERFACES.md`.
- **Member A (Di Xiao)**: Open PR `feature/integration` → `main`; send narrowed TA message (`AMB-01`/`08`/`10` + 2023 `ur5InvKin.m` confirmation); confirm 20% speed-scaling basis (`ISS-013`); implement student-authored Position-Mode `ur_project.m` (`TASK-009d`, non-singular `"home"` per `RB-03`) and unified bounded `io` adapter + full-segment UR5+pen `segmentSafe` (`TASK-010d`, idempotent `io.stop()`); measure physical workbench/cube/Pen Gripper (using `rdkdc_ik.pivot`) and check lab UR5 calibration/controller config before Gate H1.
- **Member C (Zixuan Chen)**: Adopt `cfg.model = @rdkdc_ik.model` (or matching UR5 model), fix `ISS-011` (`finalJoints`), align UR5 tolerances, update `members/member_c/*`, push `feature/rr-control`, and open PR.
- **Member D (Ruihan Zhang)**: Run live `ur5_simulation.launch.py` (`ur_type:=ur5`, `125 Hz`) RViz verification (`TASK-013`) testing UR5 FK-vs-`tool0`, Position-Mode stop/timeout/smoothness (`RB-02`), and RR + IK `d_SO3`/`d_R3` across `gst1`/`gst2` and workbench poses; coordinate all-member AI transcript PDF export (`TASK-006`).

---

## 15. Recommended Next Three Engineering Actions

1. **Unblock Team Integration Baseline Now**: Member A opens PR `feature/integration` → `main` (`PR_FEATURE_INTEGRATION_TO_MAIN.md`), notifies Members B/C/D of `RB-01`–`RB-06` and the shared `cfg.model = @rdkdc_ik.model` + unified Position-Mode `io` contract, and collects human sign-off on `INTERFACES.md`.
2. **Build & RViz-Test Unified Position-Mode Adapter (`TASK-009d`/`010d`/`013`)**: Member A authors the bounded Position-Mode `io` adapter (`read` w/ timeout & stamp freshness, `move`, `wait` w/ deadline & settled check, idempotent `stop`) + full-segment `segmentSafe` + non-singular `"home"` in `ur_project.m`; Member D executes live `ur5_simulation.launch.py` RViz tests verifying Position-Mode stop behavior, `RB-02` step smoothness, and both IK (`rdkdc_ik`) and RR (`rdkdc_rr` w/ `rdkdc_ik.model`) on `gst1`/`gst2` and workbench poses.
3. **Close Lab & Course Gates Before Gate H1 (`TASK-007`/`010c`/`014`)**: Send the narrowed TA confirmation (`AMB-01`/`08`/`10` + 2023 `ur5InvKin.m`), physically measure lab workbench $z_{\text{table}}$, cube, and mounted Pen Gripper (`rdkdc_ik.pivot`), and inspect the lab UR5 workstation's active calibration YAML and controller config prior to any hardware motion.
