function cfg = defaultConfig(opt)
% Default settings, opt fields override them
cfg = struct();

% speed limits and home
cfg.maxJointSpeed     = 0.05;
cfg.jointMoveSpeed    = 0.12;
cfg.qHome             = [pi/3; -pi/2; pi/2; -pi/2; -pi/2; 0];
cfg.jointLimits       = repmat([-2*pi, 2*pi], 6, 1);
cfg.jointLimits(3, :) = [-pi, pi];

% tool: pen gripper
cfg.usePen        = true;
cfg.phiDeg        = 270;
cfg.penTipLocal   = [-0.049; 0; 0.12228];
cfg.tool          = [];

% table and singularity margins
cfg.zMin          = 0.0;
cfg.radii         = [0.060; 0.060; 0.045; 0.045; 0.045; 0.045; 0.005];
cfg.wristSinMin   = 0.05;
cfg.rotationScale = 0.20;
cfg.sigmaStop     = 1e-3;

% task geometry
cfg.teachMode       = 'sim';
cfg.startPose       = [0 -1 0 0.25; -1 0 0 0.60; 0 0 -1 0.10; 0 0 0 1];
cfg.pushDir         = [1; -1] / sqrt(2);
cfg.cubeWidth       = 0.13;
cfg.pushTravel      = 0.03;
cfg.approachGap     = 0.01;
cfg.liftHeight      = 0.18;
cfg.waypointSpacing = 0.003;

% extra task: writing
cfg.writeStart      = [0 -1 0 0.35; -1 0 0 0.45; 0 0 -1 0.01; 0 0 0 1];
cfg.letterHeight    = 0.05;
cfg.penUp           = 0.02;

% controller settings
cfg.dt                = 0.30;
cfg.maxStep           = 0.04;
cfg.sampleStep        = 0.01;
cfg.positionTolerance = 0.002;
cfg.angleTolerance    = 0.01;
cfg.jointTolerance    = 0.01;
cfg.fkPositionTol     = 1e-6;
cfg.fkRotationTol     = 1e-6;
cfg.rrGain            = 3.0;
cfg.rrDamping         = 1e-3;
cfg.rrMaxIterations   = 80;
cfg.rrSpeed           = 0.15;
cfg.rrSpacing         = 0.01;
cfg.waitMarginS       = 0.05;
cfg.ikCartSpeed       = 0.02;

% run options
cfg.offline           = false;
cfg.mockDriftRad      = 0.0;
cfg.showRviz          = true;
cfg.confirmBeforeMove = true;
cfg.saveResults       = true;
cfg.resultsDir        = '';
cfg.ifaceDir          = '';

% apply user options
if nargin >= 1 && ~isempty(opt)
    fields = fieldnames(opt);
    for k = 1:numel(fields)
        cfg.(fields{k}) = opt.(fields{k});
    end
end

cfg.maxJointSpeed  = min(cfg.maxJointSpeed, 0.25);
cfg.jointMoveSpeed = min(cfg.jointMoveSpeed, 0.25);
cfg.maxSpeed       = cfg.maxJointSpeed * ones(6, 1);

% pen tip transform from tool0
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
cfg.pushDir = cfg.pushDir(:) / norm(cfg.pushDir(:));
end
