#!/bin/bash
# PostToolUse format hook — 从 stdin 读 Claude Code 的 JSON 输入，
# 按文件扩展名格式化。依赖 jq。
# 格式化器缺失时向 stderr 报错并 exit 1（transcript 可见），不静默失败。
INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')
[ -z "$FILE_PATH" ] && exit 0
case "$FILE_PATH" in
  *.py)
    if command -v black >/dev/null 2>&1; then
      black "$FILE_PATH"
    elif python3 -m black --version >/dev/null 2>&1; then
      python3 -m black "$FILE_PATH"
    else
      echo "format-hook: black 未安装（pip install black）" >&2
      exit 1
    fi
    ;;
  *.ts|*.tsx|*.js|*.jsx)
    if npx --no-install prettier --version >/dev/null 2>&1; then
      npx --no-install prettier --write "$FILE_PATH"
    else
      echo "format-hook: prettier 未安装（npm install -D prettier）" >&2
      exit 1
    fi
    ;;
esac
exit 0
