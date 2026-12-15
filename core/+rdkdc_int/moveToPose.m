function moveToPose(io, g, cfg)
% Slow joint move to the safe IK solution of pen pose g closest to now
qNow = io.read();
qGoal = rdkdc_int.safeIK(g, cfg, qNow);
rdkdc_int.moveJointsSafe(io, qNow, qGoal, cfg, false);
end
