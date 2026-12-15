function moveJointsSafe(io, qFrom, qTo, cfg, allowSingularStart)
% Slow joint move with safety check (home and approach moves)
vSafe = min(cfg.jointMoveSpeed, 0.25);
maxDq = max(abs(qTo - qFrom));
if maxDq <= 1e-6
    return;
end
T = max(2.0, maxDq / vSafe);
moveCfg = cfg;
moveCfg.maxSpeed = vSafe * ones(6, 1);
[ok, reason] = rdkdc_int.segmentSafe(qFrom, qTo, T, moveCfg, allowSingularStart);
assert(ok, 'rdkdc:UnsafeJointMove', 'Blocked joint transition (%s).', reason);
io.move(qTo, T);
io.wait(T);
% real robot can be slower (pendant speed slider): wait until it arrives
tic;
while max(abs(io.read() - qTo)) > cfg.jointTolerance && toc < T + 5
    pause(0.2);
end
if max(abs(io.read() - qTo)) > cfg.jointTolerance
    warning('Joint move did not reach the goal (%.3f rad off).', max(abs(io.read() - qTo)));
end
end
