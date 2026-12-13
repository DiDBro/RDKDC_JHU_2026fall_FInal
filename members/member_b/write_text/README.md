# write_text (extra task)

The pen writes letters on the white board. IK control: every waypoint is solved with `ur5InvKin` and checked (table, singularity, joint jumps) before the robot moves; each stroke is sent as one smooth trajectory.

Only after the main push task works, and with TA approval.

## Simulation

```bash
ros2 launch rdkdc ur5_simulation.launch.py
```

```matlab
cd ~/rdkdc_jhu_2026fall_final/members/member_b/write_text
opt.teach = false;
R = write_text('JHU', opt);
```

RViz: Add -> By topic -> `/write_path` (MarkerArray) to see the planned strokes.

## Real robot

```bash
ros2 launch rdkdc ur5_interface.launch.py    # then play the control program on the pendant
```

```matlab
cd ~/rdkdc_jhu_2026fall_final/members/member_b/write_text
R = write_text('JHU');
```

1. TEACH: hold Freedrive, pen vertical (pointing down), tip just touching the board. This point is the bottom-left corner of the first letter. Press Enter.
2. Check `/write_path` in RViz, then Enter.
3. The robot lifts, goes home, writes every stroke, goes home.

## Options

```matlab
opt.height  = 0.05;      % letter height (m)
opt.press   = 0.001;     % push the pen 1 mm into the board if the line is too light
opt.textDir = [1; 0];    % writing direction in base_link xy ([] = reader facing the robot)
opt.vCart   = 0.02;      % pen speed (m/s)
R = write_text('HI', opt);
```

Letters: J H U L T E F I (add more in `font()`).
