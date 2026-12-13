# Integration contract · UR5

## A · Cartesian waypoints and position feedback

Call `setup_member_b` once from the package root. Supply a 4×4×N double array of **dense, ordered** controlled-point poses in base_link. Each joint vector is a real finite 6×1 double in radians, ordered shoulder pan, shoulder lift, elbow, wrist 1, wrist 2, wrist 3. The helper `rdkdc_ik.jointOrder(names,positions)` converts parsed ROS messages by joint name.

```matlab
setup_member_b
cfg.solver = @rdkdc_ik.inverse;
cfg.tool = X;        % measured tool0 <- pen_tip, or eye(4) for tool0 tests
plan = rdkdc_ik.plan(qStart,targets,cfg);
% Only with reviewed configuration and an approved callback adapter
result = rdkdc_ik.follow(targets,cfg,io);
```

The snippet assumes the remaining fields below are supplied by the caller. The controller preflights again from the feedback state. A failed plan returns no joint path. Inspect `plan.failedIndex`, `plan.failure.reasons` and `plan.failure.residuals` when available. No automatic use of test settings or direct robot API is built in.

| cfg field | Required meaning |
| --- | --- |
| solver | Two arguments (tool0 pose, 'ur5'), returning 6×8 radians. Default integration choice above wraps the supplied function. An approved two-input solver may be passed instead. |
| tool | Controlled frame in tool0. Do not apply an offset twice. |
| jointLimits | 6×2 lower and upper bounds in rad, no wider than ±2π and elbow ±π. |
| maxSpeed, dt, maxStep | Six positive average joint speed caps in rad/s, each ≤ 0.25. Positive command duration in seconds and maximum individual increment in rad below π. Densify the input when a gap is rejected. |
| zMin, radii | Table exclusion height in base_link, then 7×1 downward allowances for DH origins 1–6 and controlled point, in metres. |
| sampleStep | Maximum joint spacing for interior screening in rad. Includes at least the midpoint. |
| rotationScale, sigmaStop, wristSinMin | Positive angular scaling in m/rad, minimum scaled body Jacobian singular value and minimum absolute wrist sine. |
| fkPositionTol, fkRotationTol | Candidate FK tolerances in m and dimensionless Frobenius distance. |
| positionTolerance, angleTolerance, jointTolerance | Feedback tolerances in m, rad and maximum individual joint deviation in rad. |
| segmentSafe | Mandatory pure function (qFrom,qTo,dt). Only logical scalar true passes. Must cover actual interpolation, full geometry, self-collision, workspace, table, singularities and peak motion constraints. May be called repeatedly during planning. |

`io.read()` returns fresh, ordered joints and must throw on timeout or stale data. `io.move(q,dt)` submits one position command. `io.wait(dt)` must verify completion with a deadline. `io.stop()` must cancel outstanding movement on failure. Timeouts must be enforced inside callbacks. A blocked call cannot be interrupted by the MATLAB loop. The mock's instantaneous feedback and test-only true callback are unsuitable for hardware.

## B · Tools and calibration

`rdkdc_ik.tool0(target,X)` converts a desired pen pose back to tool0. For measured tool poses `poses(:,:,k)` at a single common fixed tip point and an independently known tip orientation `RtoolTip`, call `[X,quality]=rdkdc_ik.pivot(poses,RtoolTip)`. Use at least three diverse orientations. Inspect the condition number, RMS and maximum residual in metres and validate on withheld observations. A point contact does not determine orientation. Do not estimate an installed offset from the STL bounding box. Record fixture revision, mounting orientation, repeated measurements and units with the team.

## C · Resolved-rate model

Set `cfg.model = @rdkdc_ik.model` in C's configuration. The first two outputs are base_link ← tool0 FK and a 6×6 body Jacobian ordered [v; ω]. C already applies `cfg.tool` to both quantities. Both modes must use the same X. Keep C's RR gain, damping and iteration parameters separate.

## D · Telemetry

`success`, `status`, `waypointsReached`, `finalJoints`, `commands`, `exception` and `stopException` describe execution. A malformed I/O contract raises before operation. Preflight failures can have empty history. For a selection failure inspect `failure.reasons` rather than treating a rejected target as executed.

History records post-wait feedback or an already-reached pose. `positionErrorM` is the translation norm. `rotationErrorFro` is the Frobenius norm of the rotation difference. `angleErrorRad` is a separate angular distance. `jointSpeed` is the proposed average, not a measured peak. Branch 0 denotes no command. CSVs store one row per waypoint. Phase 0 is the initial feedback, phases 1–8 denote push, lift, cross, descend, reverse push, lift, return and descend. The two sample tool0 poses use phase 0 throughout.
