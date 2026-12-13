# UR5 kinematics and IK selection · engineering notes

## Frames and geometry

All transforms map coordinates from the named child frame into its parent. With S = base_link and T = tool0, the FK starts from a fixed rotation of π about the base z axis and multiplies six standard DH transforms. The lengths in metres are d₁ = 0.089159, a₂ = −0.425, a₃ = −0.39225, d₄ = 0.10915, d₅ = 0.09465 and d₆ = 0.0823. The twists are [π/2, 0, 0, π/2, −π/2, 0]. This matches the supplied UR5 inverse convention, including its correction to joint 1. The body Jacobian expresses each joint's linear and angular velocity at tool0 in tool0 coordinates.

Let X be tool0 ← pen_tip. The tip pose is FK(q) X. A requested tip pose G is converted to the tool0 goal G X⁻¹. For a bare tool0 goal, use X = I. The two course sample frames are already expressed for tool0.

Pivot calibration uses multiple observations of a fixed point. For each observed tool pose (Rᵢ,pᵢ), the unknown translation t and common point b obey Rᵢ t + pᵢ = b. A stacked least-squares fit estimates both quantities. The routine rejects poor orientation diversity and returns fit residuals. The tip's rotation must be supplied independently.

## Choosing a branch

A nearby joint solution reduces discontinuities when successive Cartesian targets are close. The controller evaluates motion relative to the most recent feedback, since the previous command can differ from the actual state.

1. Query the supplied solver with the tool0 target. Check the 6×8 output and reject nonfinite or nonreal columns individually. For each joint, choose the nearest equivalent angle differing by an integer number of complete turns inside its allowed interval. Never clip a solution at a joint bound.
2. Recompute the controlled pose from every candidate. The supplied solver applies real() internally. In one unreachable test it produced eight finite columns with position errors exceeding one metre. Translation and rotation residual checks prevent these columns from being accepted.
3. Enforce task bounds, wrist and scaled body-Jacobian singularity thresholds, tool and joint reference heights, increment and average speed limits. Screen interior samples, reject elbow and wrist sine sign changes, and require the external full-segment check to return scalar logical true. A failed candidate cannot win on cost.
4. Among feasible columns minimize the Euclidean norm of the six joint changes divided componentwise by their individual speed budgets over the command duration. This dimensionless cost penalizes a joint that consumes a larger fraction of its budget. Ties retain the first column. It is a local continuity criterion. It does not guarantee a globally optimal branch sequence.
5. Preflight every waypoint before issuing the first command. A failed plan discards its prefix. During execution, recompute from fresh feedback and verify the measured controlled pose and joint deviation after completion. A failure requests a stop and retains both the original and any stop exception.

The selector expects dense targets. It rejects an excessive gap instead of clipping or silently slowing a Cartesian path. Actual collision geometry, peak interpolation speed and transport deadlines depend on A's adapters. The internal reference-point screen and finite sampling alone cannot certify a physical path.

## Measured software results

MATLAB R2026a Update 5, Ubuntu 24.04. The bundled inverse test ran 1,000 random inputs with seed 42. Maximum mean absolute joint error was 1.923e−14 rad. An independent body-Jacobian central difference over 30 configurations had maximum Frobenius error 4.084e−10. The test suite also checked 22 selection, constraint and feedback cases, a singular crossing, cost ranking and a synthetic pivot fit. See [summary](results/summary.json).

The following tests inject 1e−6 rad of joint-1 feedback offset after each simulated command. Errors describe the simulated feedback at the controlled point. Rotation uses the Frobenius norm of the difference of rotation matrices.

| Test | Reached | Start position (m) | Start rotation | End position (m) | End rotation | Worst position (m) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [tool0 sample line](results/samples.csv) | 151/151 | 2.63e−16 | 2.95e−15 | 6.02e−7 | 1.414e−6 | 6.49e−7 |
| [push and return](results/cycle.csv) | 321/321 | 4.91e−16 | 2.95e−15 | 6.05e−7 | 1.414e−6 | 6.87e−7 |
| [second start and rotated tool](results/alternate.csv) | 321/321 | 2.94e−16 | 1.40e−15 | 6.02e−7 | 1.414e−6 | 7.15e−7 |

The first path connects the two sample tool0 poses. Each push cycle starts from a different synthetic seed and uses a 30 mm push, 80 mm lift, 130 mm traverse, descent, reverse push and return to the initial pose. The first test tool uses a provisional [49, 0, 122.28] mm offset with identity rotation. The second uses [−10, 12, 105] mm and a 90° z rotation. Neither tool is calibrated. For cycle endpoints at the contacts rather than the full loop, see the last rows of phases 1 and 5. These fixtures omit physical contact, latency and actual cube motion.

[ROS 2 comparison](results/tf_summary.txt) independently replayed the 793 logged states through the Jazzy UR5 robot_state_publisher with RViz running. Maximum controlled-point position difference between TF and MATLAB was 5.056e−11 m. This checks geometry on the logged states. It does not measure a trajectory controller's tracking error.

[Team compatibility](results/team_check.txt) compared the model with the local modified Lab 3 UR5 functions on 1,000 inputs. The maximum FK and body-Jacobian matrix differences were 1.737e−15 and 2.496e−15. With the new model passed to C's existing RR callback, three mock goals were reached in 40 simulated commands. Replacing only the model name string in the original UR5e function would leave its hardcoded geometry unchanged.

## Remaining evidence

The physical tool, table, approved safety bounds, taught trajectory, live feedback and stop behavior must be validated separately. The bundled one-input IK dates to 2023. Confirm its course applicability or bind a reviewed two-input equivalent through cfg.solver. No robot driver or hardware command was used in these tests.
