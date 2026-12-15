function goHome(io, cfg)
% Back to home, then arm straight up (ur5_interface home)
rdkdc_int.moveJointsSafe(io, io.read(), cfg.qHome, cfg, true);
qUp = [0; -pi/2; 0; -pi/2; 0; 0];
qNow = io.read();
T = max(4, max(abs(qUp - qNow)) / cfg.jointMoveSpeed);
io.move(qUp, T);
io.wait(T);
end
