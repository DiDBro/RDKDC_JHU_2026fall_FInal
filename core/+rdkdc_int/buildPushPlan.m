function plan = buildPushPlan(g1, cfg)
% Key poses and straight-line waypoints of the push task
% g1: start pose (1)   plan: poses and segments A, B, C
rdkdc_ik.pose(g1);
d  = [cfg.pushDir(:); 0];
up = [0; 0; cfg.liftHeight];
h  = cfg.waypointSpacing;

% key poses
gAbove1    = shiftPose(g1, up);
gEnd       = shiftPose(g1, cfg.pushTravel * d);
gAboveEnd  = shiftPose(gEnd, up);
g2         = shiftPose(gEnd, (cfg.cubeWidth + cfg.approachGap) * d);
gAbove2    = shiftPose(g2, up);
gBack      = shiftPose(g2, -(cfg.pushTravel + cfg.approachGap) * d);
gAboveBack = shiftPose(gBack, up);

plan = struct( ...
    'pushDir',    d, ...
    'g1',         g1, ...
    'gAbove1',    gAbove1, ...
    'gEnd',       gEnd, ...
    'gAboveEnd',  gAboveEnd, ...
    'g2',         g2, ...
    'gAbove2',    gAbove2, ...
    'gBack',      gBack, ...
    'gAboveBack', gAboveBack);

% A: above (1) -> (1)
plan.segA = linearSegment(gAbove1, g1, h);
% B: push -> lift -> over cube -> down to (2)
plan.segB = cat(3, ...
    linearSegment(g1, gEnd, h), ...
    linearSegment(gEnd, gAboveEnd, h), ...
    linearSegment(gAboveEnd, gAbove2, h), ...
    linearSegment(gAbove2, g2, h));
% C: push back -> lift
plan.segC = cat(3, ...
    linearSegment(g2, gBack, h), ...
    linearSegment(gBack, gAboveBack, h));
end

% move a pose by dp
function g = shiftPose(g, dp)
g(1:3, 4) = g(1:3, 4) + dp(:);
end

% waypoints every spacing from ga to gb
function W = linearSegment(ga, gb, spacing)
dist = norm(gb(1:3, 4) - ga(1:3, 4));
n = max(1, ceil(dist / spacing));
W = zeros(4, 4, n);
for k = 1:n
    W(:, :, k) = gb;
    W(1:3, 4, k) = ga(1:3, 4) + (k / n) * (gb(1:3, 4) - ga(1:3, 4));
end
end
