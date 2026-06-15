# statusline

Claude Code 状态栏脚本，在终端底部常驻显示：

```
󰉋 cwd | 󰘬 branch | 󰙴 Model·effort (200k) | ▰▰▰▱▱▱▱▱▱▱ 32% | 󰞷 session
```

依次是：当前目录 / git 分支（或 worktree）/ 模型名·effort 档位（非 1M 上下文时标注窗口大小）/ 上下文用量进度条（绿→橙→红）/ 会话名或 ID。

## 安装

1. 复制脚本到 `~/.claude/`：
   ```bash
   cp statusline-command.sh ~/.claude/statusline-command.sh
   chmod +x ~/.claude/statusline-command.sh
   ```
2. 在 `~/.claude/settings.json` 里挂上：
   ```json
   {
     "statusLine": {
       "type": "command",
       "command": "~/.claude/statusline-command.sh"
     }
   }
   ```

## 依赖

- `jq`（脚本从 stdin 的会话状态 JSON 里取值）
- 图标字形需要 Nerd Font（如 JetBrainsMono Nerd Font）；没有也能用，只是图标位显示为方框。

## 说明

脚本自包含、无任何密钥或个人路径，所有数据都从 Claude Code 每次刷新喂给 stdin 的 JSON 读取。会把 Bedrock 原始模型 id（如 `global.anthropic.claude-fable-5[1m]`）规范化成友好名（`Fable 5`）。不满意直接改脚本，或 `/statusline delete` 恢复默认。
