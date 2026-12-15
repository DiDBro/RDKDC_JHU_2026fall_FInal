function [Q, t, status] = ikPlan(G, cfg, q)
% IK path plan: solve every pose, pick the closest solution, check safety
% G: 4x4xn pen poses   q: start joints   Q: 6xn joints   t: time per point
n = size(G, 3);
Q = zeros(6, n);
t = zeros(1, n);
g = rdkdc_ik.model(q) * cfg.tool;
p = g(1:3, 4);
status = 'ok';
for k = 1:n
    th = real(ur5InvKin(G(:, :, k) / cfg.tool));
    th = th - 2*pi*round((th - q) / (2*pi));
    d = max(abs(th - q));
    for j = 1:8
        if ~(norm(rdkdc_ik.model(th(:, j)) * cfg.tool - G(:, :, k)) < 1e-6)
            d(j) = inf;
        end
    end
    [dmin, j] = min(d);
    if isinf(dmin)
        status = sprintf('no IK at waypoint %d', k);
        return
    end
    t(k) = max([0.05, norm(G(1:3, 4, k) - p) / cfg.ikCartSpeed, dmin / cfg.maxJointSpeed]);
    [ok, why] = rdkdc_int.segmentSafe(q, th(:, j), t(k), cfg, false);
    if ~ok
        status = sprintf('%s at waypoint %d', why, k);
        return
    end
    q = th(:, j);
    p = G(1:3, 4, k);
    Q(:, k) = q;
end
end
