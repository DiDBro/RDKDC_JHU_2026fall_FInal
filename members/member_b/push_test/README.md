# push_test

RViz test of the push-and-place path, IK or RR.

```bash
ros2 launch rdkdc ur5_simulation.launch.py
```

```matlab
cd ~/rdkdc_jhu_2026fall_final/members/member_b/push_test
R = test_push_sim('IK');
R = test_push_sim('RR');
```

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
