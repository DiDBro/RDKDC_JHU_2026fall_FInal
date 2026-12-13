function cfg = defaultConfig(opt)
%DEFAULTCONFIG Canonical UR5 push-and-place configuration (DEC-011).
%   cfg = rdkdc_int.defaultConfig()
%   cfg = rdkdc_int.defaultConfig(opt)
%
% Targets confirmed UR5 (NOT UR5e), Pen Gripper (or optional bare tool0),
% Position Mode for both IK and RR, and 20% speed-scaling non-override rule
% strictly bounded by ur5_interface.speed_limit = 0.25 rad/s (DEC-011 /
% UR5_PARAMETER_QUALIFICATION.md).
%
% NOTE: Nominal pen length (122.28 mm) and table zMin (0.0 m) are simulation
% placeholders ONLY. Physical lab measurement is mandatory before hardware
% execution (Hardware Safety Gate H1).
%
% Provenance: Member A (Di Xiao, Project Lead); AI-generated under DEC-009
% (session MA-20261213T224411+0800-7a3e91c4).

cfg = struct();

% --- Robot & Model (DEC-011: UR5 nominal default_kinematics.yaml) ---
cfg.robotType         = 'ur5';
cfg.courseSpeedLimit  = 0.25;      % immutable ur5_interface.speed_limit [rad/s]
cfg.speedScale        = 0.20;      % DEC-011 requested 20% scaling
cfg.speedBasis        = 'course_limit'; % 'course_limit' (0.05 rad/s) or 'explicit'
cfg.maxJointSpeed     = [];        % auto-computed unless explicitly set (<= 0.25)
cfg.maxSplinePeakRadS = 0.25;      % advisory 1.5x cubic-spline peak ceiling [rad/s]
cfg.jointMoveSpeed    = 0.12;      % approach/home joint-move speed [rad/s], clamped <= 0.25

% --- Non-Singular Team Home (REQ-OBJ-05, resolves RB-03) ---
% Elbow-up (q3 = +pi/2), non-singular wrist (q5 = -pi/2), tool pointing -z.
cfg.qHome = [0; -pi/2; pi/2; -pi/2; -pi/2; 0];

% --- UR5 Joint Limits (ROS 2 Jazzy ur_description/config/ur5/joint_limits.yaml) ---
cfg.jointLimits = repmat([-2*pi, 2*pi], 6, 1);
cfg.jointLimits(3, :) = [-pi, pi]; % elbow anti-collision planning range

% --- End-Effector: Pen Gripper (DEC-011, REQ-FRM-04) ---
cfg.usePen        = true;
cfg.phiDeg        = 0;                       % bracket rotation about tool0 z [deg]
cfg.penTipLocal   = [-0.049; 0; 0.12228];    % nominal STL/drawing [m] (SHOULD MEASURE!)
cfg.tool          = [];                      % if provided (4x4), overrides usePen/phiDeg/penTipLocal
cfg.toolMeasured  = false;                   % set true ONLY after physical measurement / pivot()

% --- Workbench & Full-Arm Safety Parameters (REQ-SAFE-01, RB-01 fixed) ---
cfg.zMin              = 0.0;                 % table height in base_link [m] (placeholder)
cfg.tableMeasured     = false;               % set true ONLY after physical lab measurement
cfg.radii             = [0.060; 0.060; 0.045; 0.045; 0.045; 0.045; 0.005]; % UR5 physical_parameters.yaml
cfg.linkMarginM       = 0.010;               % extra clearance above zMin + link radius [m]
cfg.tipMarginM        = 0.003;               % extra clearance above zMin + tip radius [m]
cfg.safetySampleStep  = 0.01;                % joint-space segment interpolation step [rad]
cfg.checkLinkMidpoint = true;                % check midpoint of forearm/wrist segments
cfg.elbowSinMin       = 0.05;                % min |sin(q3)| away from elbow singularity
cfg.wristSinMin       = 0.05;                % min |sin(q5)| away from wrist singularity
cfg.rotationScale     = 0.20;                % m/rad weighting for Jacobian SVD
cfg.sigmaStop         = 1e-3;                % minimum weighted singular value abort threshold

% --- Push-and-Place Task Geometry (REQ-OBJ-01..05) ---
cfg.teachMode         = 'sim';               % 'sim' (sample/override) or 'freedrive' (REQ-SW-03)
cfg.startPose         = [0 -1 0 0.25; -1 0 0 0.60; 0 0 -1 0.10; 0 0 0 1]; % pen pointing -z near gst1
cfg.pushDir           = [1; -1] / sqrt(2);   % unit push direction in base_link xy
cfg.cubeWidth         = 0.13;                % foam cube width [m] (nominal ~13 cm)
cfg.pushTravel        = 0.03;                % push distance [m] (~3 cm)
cfg.approachGap       = 0.01;                % clearance before far-side contact [m]
cfg.liftHeight        = 0.18;                % lift clearance above push height [m] (> cube height)
cfg.waypointSpacing   = 0.003;               % Cartesian waypoint spacing [m] (fits 0.05 rad/s * 0.30 s)

% --- Controller Tuning (Position Mode, Realistic UR5 Tolerances per RB-04) ---
cfg.dt                = 0.30;                % Position-Mode command step duration [s]
cfg.maxStep           = 0.04;                % max single-step joint increment [rad]
cfg.sampleStep        = 0.01;                % IK interior screening step [rad]
cfg.positionTolerance = 0.002;               % 2 mm (UR5 repeatability +/-0.1 mm)
cfg.angleTolerance    = 0.01;                % 0.01 rad (~0.57 deg)
cfg.jointTolerance    = 0.01;                % IK post-move tracking check [rad]
cfg.fkPositionTol     = 1e-6;                % IK real() reachability verification [m]
cfg.fkRotationTol     = 1e-6;                % IK real() reachability verification [Fro]
cfg.rrGain            = 2.5;                 % RR proportional gain [1/s]
cfg.rrDamping         = 1e-3;                % RR damped least-squares lambda
cfg.rrMaxIterations   = 80;                  % RR per-waypoint iteration limit

% --- Position-Mode ROS 2 I/O Timeouts & Stop Semantics (ISS-013) ---
cfg.readTimeoutS      = 1.0;                 % bounded receive() timeout [s]
cfg.maxStampAgeS      = 0.50;                % max stale /joint_states age [s]
cfg.waitSettlePosRad  = 0.005;               % settled joint position tolerance [rad]
cfg.waitSettleVelRadS = 0.01;                % settled joint velocity tolerance [rad/s]
cfg.waitPollS         = 0.04;                % /joint_states wait polling interval [s]
cfg.waitExtraTimeoutS = 1.5;                 % extra completion margin beyond dt [s]
cfg.stopHoldDtS       = 0.25;                % hold-current-position command dt [s]
cfg.stopRetries       = 1;                   % retry count if joint speed still nonzero

% --- Execution / Visualization / Saving ---
cfg.offline           = false;               % true: use internal mock Position-Mode robot (no ROS)
cfg.mockDriftRad      = 0.0;                 % optional offline mock J1 drift [rad]
cfg.showRviz          = true;                % display tf_frames, pen gripper & /push_scene in RViz
cfg.confirmBeforeMove = true;                % pause for Enter after RViz preview
cfg.saveResults       = true;                % save MAT summary under results/
cfg.resultsDir        = '';                  % defaults to <repoRoot>/results
cfg.ifaceDir          = '';                  % defaults to ~/rdkdc_ws/src/rdkdc/ur5e_interface

% --- Apply caller overrides ---
if nargin >= 1 && ~isempty(opt)
    assert(isstruct(opt) && isscalar(opt), 'rdkdc_int:Opt', 'opt must be a scalar struct.');
    fields = fieldnames(opt);
    for k = 1:numel(fields)
        cfg.(fields{k}) = opt.(fields{k});
    end
end

% --- Enforce UR5-only model & non-override speed rules ---
assert(strcmpi(cfg.robotType, 'ur5'), 'rdkdc_int:RobotType', ...
    'Confirmed project robot is UR5 (DEC-011); got %s.', string(cfg.robotType));

if isempty(cfg.maxJointSpeed)
    if strcmpi(cfg.speedBasis, 'course_limit')
        v = cfg.speedScale * cfg.courseSpeedLimit; % 20% of 0.25 = 0.05 rad/s
    else
        v = min(cfg.speedScale * pi, cfg.courseSpeedLimit);
    end
    cfg.maxJointSpeed = v;
end
% Non-override ceiling: never exceed course ur5_interface.speed_limit (0.25 rad/s).
cfg.maxJointSpeed  = min(cfg.maxJointSpeed, cfg.courseSpeedLimit);
cfg.jointMoveSpeed = min(cfg.jointMoveSpeed, cfg.courseSpeedLimit);
validateattributes(cfg.maxJointSpeed, {'double'}, {'real','finite','scalar','>',0,'<=',0.25});
validateattributes(cfg.jointMoveSpeed, {'double'}, {'real','finite','scalar','>',0,'<=',0.25});
cfg.maxSpeed = cfg.maxJointSpeed * ones(6, 1);

% --- Build tool transform (tool0 <- controlled point) ---
if isempty(cfg.tool)
    if cfg.usePen
        c = cosd(cfg.phiDeg);
        s = sind(cfg.phiDeg);
        Rmount = [c -s 0; s c 0; 0 0 1];
        cfg.tool = [Rmount, Rmount * cfg.penTipLocal(:); 0 0 0 1];
    else
        cfg.tool = eye(4);
    end
end
rdkdc_ik.pose(cfg.tool);
rdkdc_ik.pose(cfg.startPose);
validateattributes(cfg.qHome, {'double'}, {'real','finite','size',[6 1]});
cfg.pushDir = cfg.pushDir(:) / norm(cfg.pushDir(:));
end
