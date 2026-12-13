# Member B · UR5 运动学与 IK 位置控制

适用于团队 DEC-011 的 UR5。主入口是 `rdkdc_ik.follow`。模块接收 A 给出的有序笛卡尔路点和反馈接口，返回每个路点的实测关节、位姿、误差及失败原因。包内默认入口只运行离线测试，不连接机器人。

## 直接复测

在 MATLAB 中将 Current Folder 切到本 README 所在文件夹，运行

```matlab
s = run_member_b_tests();
```

脚本运行随附的原始 1,000 组测试、独立雅可比检查、标定与异常检查，以及三条有反馈的模拟轨迹。运行会刷新 results 中的离线 CSV 和 summary.json。依赖的逆解、DH、旋转函数都在 deps 中，勿用 genpath 加载整个课程目录。

本机额外联调可运行 `check_team_integration()`。它读取同级的 member_b_handoff/lab 和 member_c_handoff。单独解压时可以把两个目录作为参数传入，此项不影响核心测试。MATLAB 验证版本为 R2026a Update 5。

在装有 Jazzy、ur_description、xacro、tf2_ros、robot_state_publisher 及 RViz 的 Ubuntu 上，可从包根目录运行 `bash tests/replay_tf.sh`。没有图形界面时加 `--headless`。脚本复核已有模拟 CSV，使用本机 ROS 域 88 和独立的 /mb_fixture 话题，不启动驱动。回放速度与模拟时长无关。

## 文件索引

| 文件 | 用途 |
| --- | --- |
| [接口说明](INTERFACE.md) | A 的接入方式、C 的模型接口、D 的误差字段和标定 |
| [算法和验证说明](METHOD.md) | 分支选择依据、证据、局限 |
| [模型](+rdkdc_ik/model.m) | UR5 的 FK、体雅可比和连杆参考点 |
| [选解](+rdkdc_ik/select.m) | 逐列核验、等效角度、连续性和安全约束 |
| [预检](+rdkdc_ik/plan.m) 与 [控制器](+rdkdc_ik/follow.m) | 整条路径预检、逐点反馈、停止和记录 |
| [标定](+rdkdc_ik/pivot.m) | 用共同触点估计安装后的笔尖平移 |
| [结果](results/summary.json) | 离线数值摘要，长度 m，角度 rad |
| [TF 对照](results/tf_check.csv) | 三条轨迹的独立 ROS 2 模型检查 |
| [对接测试](check_team_integration.m) | 本机 Lab 与 C 的原模块均无需改写 |

## 使用边界

- 这是供本组私下复核的 B 模块。保留了随包资源及作者注释，公开仓库中不应上传这些课程文件。deps 中的 2023 版单参数逆解与当前 UR5 几何相符，其学期适用性需向课程方确认。
- tests/fixture.m 和 demoPath.m 仅生成测试条件。两条推回循环的起点、工具尺寸、桌面、速度、间隙和测试回调均为模拟输入。不可作为现场配置。图纸 122.28 mm 只有演示用途。
- A 提供示教、接触几何、起终点、home、完整全臂碰撞检查、受控的机器人接口与停止策略。C 提供 RR，D 负责系统级记录。B 没有改写他们的文件。
- 仍需实测安装变换、核准桌面与关节边界，在实际集成程序中确认停止和超时，再进行规定的现场验收。当前证据未覆盖实体、安全认证或真实接触效果。
