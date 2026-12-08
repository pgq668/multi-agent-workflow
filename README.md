# Multi-Agent Workflow

[English](README.en.md)

一套可复用的多 Agent 协作规范：用户与 Hermes 定任务并批准，协调者（WorkBuddy 或 Claude Code）在 Orca 中派发 AGY 开发、Codex 独立审核，收齐原始结果卡后汇总，轮次结束停下交回用户验收。

## 为什么

- 每轮只集中批准一次，不手动搬卡、逐个启动执行者
- 角色职责固定，阻塞时停下报告，不擅自接管
- 开发、审核、汇总都有原始结果卡，结论可追溯到产物与检查
- 失败、超时、范围冲突有明确停止条件，不自动续轮

## 角色

| 角色 | 职责 |
|---|---|
| 用户 | 定方向、批准、验收 |
| Hermes | 需求澄清、拟卡、登记批准、验收汇报 |
| 协调者 | 派发、观察、核验交接、汇总（不代开发/审核） |
| AGY | 按卡开发、自测、写完工卡 |
| Codex | 独立审核实际产物、写审核卡 |
| Orca | 承载 CLI 会话、派发与状态展示 |

## 快速开始

1. 复制 `templates/` 下四张输入卡到你的项目 `control/` 目录
2. 填项目路径、轮次、任务范围，算 SHA-256 写进批准记录
3. 用户批准后，协调者按 `docs/round-lifecycle.md` 推进一轮
4. 结果卡写到 `outputs/`，汇总后停止，等用户验收

## 文档

- [PRD 全文](docs/PRD.md)
- [角色与边界](docs/roles-and-boundaries.md)
- [轮次生命周期](docs/round-lifecycle.md)
- [Orca 接入](docs/orca/setup.md)

## 状态

v0.1 规范与模板版。流程已在试点项目中基本跑通；最终成功命令与整轮证据仍在归档复核中，未验证方案在文档中明确标注。

## License

MIT
