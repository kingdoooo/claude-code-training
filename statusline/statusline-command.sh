#!/usr/bin/env bash
# Claude Code statusLine script
# Shows: cwd | branch | worktree | model | ctx | session

input=$(cat)

# --- cwd (basename) ---
cwd_full=$(echo "$input" | jq -r '.cwd // .workspace.current_dir // empty')
cwd=""
[ -n "$cwd_full" ] && cwd=$(basename "$cwd_full")

# --- Git branch (only if inside a git repo) ---
branch=""
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  branch=$(git -c core.fsmonitor= --no-optional-locks symbolic-ref --short HEAD 2>/dev/null || git -c core.fsmonitor= --no-optional-locks rev-parse --short HEAD 2>/dev/null)
fi

# --- Worktree name (if in a worktree) ---
worktree=$(echo "$input" | jq -r '.worktree.name // .workspace.git_worktree // empty')

# --- Model display name ---
model=$(echo "$input" | jq -r '.model.display_name // empty')
# Normalize raw Bedrock model ids (e.g. global.anthropic.claude-fable-5[1m]) to friendly names
if [[ "$model" == *"anthropic.claude-"* ]]; then
  raw="${model##*anthropic.claude-}"
  raw="${raw%%\[*}"                                     # drop [1m]
  raw="${raw%-v1:0}"                                    # drop Bedrock revision
  raw=$(printf '%s' "$raw" | sed -E 's/-[0-9]{8}$//')   # drop date stamp
  family="${raw%%-*}"
  ver="${raw#*-}"
  if [ "$ver" != "$raw" ]; then
    model="$(printf '%s' "${family:0:1}" | tr '[:lower:]' '[:upper:]')${family:1} ${ver//-/.}"
  fi
fi
# Drop the trailing "(1M context)" suffix; we surface the window size only when it's NOT extended
model="$(printf '%s' "$model" | sed -E 's/ *\([^)]*context\)$//')"

# --- Reasoning effort level (low/medium/high/xhigh/max); absent on models without the param ---
effort=$(echo "$input" | jq -r '.effort.level // empty')

# --- Context window size (200000 default, 1000000 for extended) ---
ctx_size=$(echo "$input" | jq -r '.context_window.context_window_size // empty')

# --- Context window usage ---
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

# --- Session: name if set, else full session_id ---
session_name=$(echo "$input" | jq -r '.session_name // empty')
session_id=$(echo "$input" | jq -r '.session_id // empty')
if [ -n "$session_name" ]; then
  session="$session_name"
else
  session="$session_id"
fi

# --- Build output ---
parts=()
if [ -n "$worktree" ]; then
  parts+=("󰙅 $worktree")
elif [ -n "$cwd" ]; then
  parts+=("󰉋 $cwd")
fi
[ -n "$branch" ] && parts+=("󰘬 $branch")
if [ -n "$model" ]; then
  model_str="$model"
  # middot (U+00B7) via byte-escape + braces: bash 3.2 mangles "$var·" otherwise
  mid=$'\xc2\xb7'
  [ -n "$effort" ] && model_str="${model_str}${mid}${effort}"
  # Only hint at the window size when it's not the extended 1M context
  if [ -n "$ctx_size" ] && [ "$ctx_size" != "1000000" ]; then
    yellow=$'\e[33m'; reset=$'\e[0m'
    if [ "$ctx_size" = "200000" ]; then
      hint="200k"
    else
      hint="$((ctx_size / 1000))k"
    fi
    model_str="$model_str ${yellow}(${hint})${reset}"
  fi
  parts+=("󰙴 $model_str")
fi
if [ -n "$used" ]; then
  pct=$(printf '%.0f' "$used")
  width=10
  filled=$(( (pct + 9) / 10 ))
  [ "$filled" -gt "$width" ] && filled=$width
  [ "$filled" -lt 0 ] && filled=0
  fill_bar=""
  for ((i = 0; i < filled; i++)); do fill_bar+="▰"; done
  rest_bar=""
  for ((i = filled; i < width; i++)); do rest_bar+="▱"; done
  if [ "$pct" -le 30 ]; then
    color=$'\e[32m'   # green
  elif [ "$pct" -le 50 ]; then
    color=$'\e[38;5;208m'  # orange (256-color)
  else
    color=$'\e[31m'   # red
  fi
  dim=$'\e[38;5;240m'  # dark gray for unused portion
  reset=$'\e[0m'
  parts+=("${color}${fill_bar}${dim}${rest_bar}${reset} ${pct}%")
fi
[ -n "$session" ] && parts+=("󰞷 $session")

out=""
for p in "${parts[@]}"; do
  if [ -z "$out" ]; then
    out="$p"
  else
    out="$out | $p"
  fi
done

echo "$out"
