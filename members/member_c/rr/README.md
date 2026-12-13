# C 成员交付包：Jacobian 与 Resolved-Rate 控制

交接日期：2026-12-12。交付对象：组长 A、模型负责人 B、验证/报告负责人 D。

**本包是 C 的算法模块与离线验证交付，不是全组最终 Gradescope 提交包。** 包含已通过 MATLAB R2024b Update 9 离线测试的代码；不包含未验证通过的 ROS/RViz 接入脚本。尚未完成官方 IK 对齐、真实 ROS 闭环验证、完整推方块路径或实机验证。

## 交付清单

| 文件 | 内容 |
| --- | --- |
| `+rdkdc_rr/kinematicsUR5e.m` | UR5e 名义 FK 与本体 Jacobian；保留 Lab 3 几何/零位约定，供 B 对齐替换 |
| `+rdkdc_rr/logPose.m` | SE(3) 对数，输出 `[v; omega]`，含小角和近 π 处理 |
| `+rdkdc_rr/validatePose.m` | 刚体变换输入检查 |
| `+rdkdc_rr/step.m` | 纯数值 RR 单步、阻尼、奇异性检查、速度/角步长限制、关节范围检查 |
| `+rdkdc_rr/follow.m` | 多路点控制、实际反馈日志、安全回调、迭代上限、失败停止回调 |
| `tests/` | 可复现的离线数学与模拟接口回归测试 |
| `test_results.json`、`VERIFICATION.md` | 已实际运行的离线测试证据 |
| `INTERFACE.md` | A/B/D 的输入输出和联调契约 |
| `C_RR技术说明.md` | 控制方法、结果含义、可用于报告的事实说明 |
| `HANDOFF.md` | 可直接发给组长的交接消息与剩余工作 |

## 检查包能否运行

解压后，在 MATLAB 中进入本包目录：

```matlab
addpath(pwd);
addpath(fullfile(pwd,'tests'));
summary = run_tests;
```

无需 ROS、RViz 或 Robotics Toolbox，不会连接机器人。测试结束打印结果，并重新生成本目录 `test_results.json`。测试使用的关节范围、增益、阈值及工具偏移是合成测试设置，不是实机参数。

## 接入主项目

A 将整个 `+rdkdc_rr` 文件夹放到 MATLAB 路径下的目录中，按 `INTERFACE.md` 提供模型、工具变换、安全设置和 I/O 回调，再在 `ur_project.m` 的 RR 分支调用 `rdkdc_rr.follow`。本包不覆盖已有 `urRRcontrol.m`，也不是与旧签名兼容的直接替换文件。

当前输出全部使用 m/rad/s；原 Lab RR 返回厘米的行为不再沿用。所有计算采用本体 twist `[v; omega]`，不要直接混用 `[omega; v]` 工具函数。

## 来源与 AI 使用

几何/零位基线参考 `https://github.com/chuhandanielzhang/rdkdclab3` 的提交 `1cec0138af0d75b6da8685961a677cdb5ab2ab7d`。
