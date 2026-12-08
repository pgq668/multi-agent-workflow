# Orca 接入参考

会话布局：

```text
WorkBuddy 协调台 · <项目名称>
AGY 开发台 · <项目名称>
Codex 审核台 · <项目名称>
```

每个 CLI 登记：可执行文件路径与版本、工作目录、脱敏账号、模型、认证渠道、文件访问模式、审批策略、任务标识、最终成功命令及验证限制。

完全访问命令示例（须明确授权、按实际版本核验，见 PRD 8.4/8.5）：

```powershell
& '<AGY_EXE>' --dangerously-skip-permissions
& '<CODEX_EXE>' --no-daemon -C '<CODEX_OUTPUT_DIR>' -s danger-full-access -a never
```

可选协调者 Claude Code CLI 的替代要求见 PRD 8.3.1，状态为待验证。
