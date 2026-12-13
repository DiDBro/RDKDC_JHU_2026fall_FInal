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

Change settings without editing the file:

```matlab
opt.pushDir = [0; -1];      % push direction in base_link xy
opt.phi = 90;               % pen bracket angle (deg)
opt.teach = true;           % teach (1) with freedrive
R = test_push_sim('IK', opt);
```
