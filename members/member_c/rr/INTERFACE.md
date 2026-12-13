# 给 A/B/D 的接口说明

## 统一约定

- `q`：6×1 double，rad；顺序为 shoulder_pan、shoulder_lift、elbow、wrist_1、wrist_2、wrist_3。
- `T`：4×4 double，工具坐标系相对 base_link 的刚体变换。
- `J`：6×6 本体 Jacobian，twist 排列 `[v; omega]`。
- 位置 m、角度 rad、时间 s。基线仅适用于名义 UR5e，不支持把参数字符串换成 UR5 来选择型号。

## B：模型与工具变换

`[T0,J0] = cfg.model(q)` 同时返回 tool0 在 base_link 下的 FK 和 tool0 本体 Jacobian。可暂用 `@rdkdc_rr.kinematicsUR5e`，但 B 仍须确认其与官方 IK 的坐标系、零位和几何一致。

`cfg.tool` 是受控点在 tool0 下的变换；裸 tool0 显式设置 `eye(4)`，笔尖则使用实测变换。控制器会同时变换 FK 与 Jacobian，目标路点必须描述这个受控点。

## A：调用入口

```matlab
result = rdkdc_rr.follow(targets, cfg, io);
```

`targets` 为 4×4×N 的有序路点，在 base_link 下表示受控点位姿。A 负责示教、起终点推算、home、路径密度、绕行及接触几何。模块逐个到达路点，不保证仅给出稀疏端点时中间轨迹为笛卡尔直线或恒速。

| cfg 字段 | 意义 |
| --- | --- |
| `model`、`tool` | 上述模型函数与工具变换 |
| `jointLimits` | 6×2 有限关节下限/上限，rad |
| `maxSpeed` | 6×1 正的平均关节速度限制，rad/s，不能超过底层接口允许值 |
| `dt`、`gain`、`maxStep` | 指令时长 s、比例增益 1/s、每步单关节最大角增量 rad |
| `positionTolerance`、`angleTolerance` | 到点阈值，m 和 rad |
| `rotationScale` | 将角分量换算为长度的正尺度，m/rad |
| `damping` | 非负阻尼参数；0 表示不加阻尼 |
| `sigmaStop` | 加权 Jacobian 的最小奇异值停止阈值，取值依赖 rotationScale |
| `maxIterations` | 每个路点最多发出的指令数量 |
| `segmentSafe` | `safe = segmentSafe(qFrom,qTo,dt)`，只有标量逻辑 true 才允许发指令 |

安全检查应覆盖实际插值的整段运动、关节/全机械臂/工具碰撞与桌面约束。测试中的 `true` 回调只是隔离控制器行为的测试替身。速度约束是增量/时长，不保证底层样条的峰值速度和加速度。

| io 回调 | 契约 |
| --- | --- |
| `q = io.read()` | 返回新鲜的实际关节反馈；自行处理超时和关节顺序 |
| `io.move(qNext,dt)` | 提交关节位置指令；执行失败抛异常 |
| `io.wait(dt)` | 等待指令执行并允许新反馈到达 |
| `io.stop()` | 按确认的控制模式取消未完成运动，不能仅用 return/pause 代替 |

本交付包不提供 ROS/实机回调；先前尝试的本机 ROS 接入未通过验证，已排除。实验室由 A 接入老师提供的 `ur5_interface` 并验证停止和超时机制。

## D：结果及状态

- `result.success`：只有全部路点达到阈值时为 true。
- `status`：`reached`、`singularity`、`joint_limit`、`safety_rejected`、`iteration_limit`、`numerical_failure` 或 `exception`。
- `waypointsReached`、`finalJoints`：完成路点数和最后读取的关节反馈。
- `history`：每条记录包含目标编号、迭代编号、反馈关节、模型计算的位姿、`positionErrorM`、`angleErrorRad`、`rotationErrorFro`、加权 `sigmaMin` 及拟议 `jointSpeed`。
- `exception`、`stopException`：分别保存运行异常和停止回调异常。

位置误差是实际反馈经 FK 得到的端点位置与目标之差的范数；`rotationErrorFro` 是课程定义的旋转矩阵 Frobenius 距离，不要将 `angleErrorRad` 冒充这个指标。

历史记录先于动作提交，可能包含最终被安全检查拒绝的拟议单步；它不是实际命令发送日志。若需审计命令，由 A 的 I/O 适配器另外记录。无效路点/缺失接口会在动作前抛错。运行中失败调用停止回调；阻塞的回调不会被迭代上限强制中断，因此适配器必须设置自身超时。
