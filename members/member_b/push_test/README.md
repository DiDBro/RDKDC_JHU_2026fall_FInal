# push_test

RViz test of the push-and-place path, IK or RR. Shows table, white board and a 13 cm cube that moves with the push.

```bash
ros2 launch rdkdc ur5_simulation.launch.py
```

```matlab
cd ~/rdkdc_jhu_2026fall_final/members/member_b/push_test
R = test_push_sim('IK');
R = test_push_sim('RR');
```

RViz: Add -> By topic -> `/push_scene` (MarkerArray) and `/pen_gripper_marker` (Marker).

RR needs Member C's code next to the repo (one time):

```bash
cd ~/rdkdc_jhu_2026fall_final
git worktree add ../rr_branch feature/rr-control
```

Real robot (TA present, hand on e-stop):

```bash
ros2 launch rdkdc ur5_interface.launch.py    # then play External Control on the pendant
```

```matlab
opt.teach = true;      % freedrive the pen tip to (1) first, then play External Control
R = test_push_sim('IK', opt);
R = test_push_sim('RR', opt);
```

IK solves all waypoints first and sends one smooth trajectory (2 cm/s). RR runs Member C's closed loop.

Change settings without editing the file:

```matlab
opt.pushDir = [0; -1];      % push direction in base_link xy
opt.phi = 90;               % pen bracket angle (deg)
opt.teach = true;           % use the current pen tip pose as (1)
opt.travel = 0.03;          % push distance (m)
R = test_push_sim('IK', opt);
```
