function plan = buildPushPlan(g1, cfg)
%BUILDPUSHPLAN Programmatically compute push-and-place poses & SE(3) segments.
%   plan = rdkdc_int.buildPushPlan(g1, cfg)
%
% Implements REQ-OBJ-03, REQ-OBJ-04, REQ-OBJ-05:
%   - Start pose (1): g1 (base_link <- controlled frame)
%   - End of push 1:  gEnd  = shift(g1, pushTravel * d)
%   - Start of push 2 (computed from gEnd):
%                     g2    = shift(gEnd, (cubeWidth + approachGap) * d)
%   - Return push:    gBack = shift(g2, -(pushTravel + approachGap) * d)
%
% Segments:
%   segA: above(1) -> (1)
%   segB: (1) -> (end) -> above(end) -> above(2) -> (2)
%   segC: (2) -> (back) -> above(back)
%
% Provenance: Member A (Di Xiao, Project Lead); AI-generated under DEC-009
% (session MA-20261213T224411+0800-7a3e91c4).

rdkdc_ik.pose(g1);
d  = [cfg.pushDir(:); 0];
up = [0; 0; cfg.liftHeight];
h  = cfg.waypointSpacing;

gAbove1    = shiftPose(g1, up);
gEnd       = shiftPose(g1, cfg.pushTravel * d);
gAboveEnd  = shiftPose(gEnd, up);
g2         = shiftPose(gEnd, (cfg.cubeWidth + cfg.approachGap) * d);
gAbove2    = shiftPose(g2, up);
gBack      = shiftPose(g2, -(cfg.pushTravel + cfg.approachGap) * d);
gAboveBack = shiftPose(gBack, up);

plan = struct();
plan.pushDir    = d;
plan.g1         = g1;
plan.gAbove1    = gAbove1;
plan.gEnd       = gEnd;
plan.gAboveEnd  = gAboveEnd;
plan.g2         = g2;
plan.gAbove2    = gAbove2;
plan.gBack      = gBack;
plan.gAboveBack = gAboveBack;

plan.segA = linearSegment(gAbove1, g1, h);
plan.segB = cat(3, ...
    linearSegment(g1, gEnd, h), ...
    linearSegment(gEnd, gAboveEnd, h), ...
    linearSegment(gAboveEnd, gAbove2, h), ...
    linearSegment(gAbove2, g2, h));
plan.segC = cat(3, ...
    linearSegment(g2, gBack, h), ...
    linearSegment(gBack, gAboveBack, h));
end

function g = shiftPose(g, dp)
g(1:3, 4) = g(1:3, 4) + dp(:);
end

function W = linearSegment(ga, gb, spacing)
% Straight-line Cartesian waypoints in SE(3) excluding ga, including gb.
dist = norm(gb(1:3, 4) - ga(1:3, 4));
n = max(1, ceil(dist / spacing));
W = zeros(4, 4, n);
for k = 1:n
    W(:, :, k) = gb;
    W(1:3, 4, k) = ga(1:3, 4) + (k / n) * (gb(1:3, 4) - ga(1:3, 4));
end
end
