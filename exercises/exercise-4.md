# 练习 4：扩展机制上手（25 分钟，分层）

> 配套模块 4。先所有人跑通同一个 Hook，再按兴趣自选进阶路径。

## 目标

亲手配置 Skills 或 Hooks 之一，看到它真实生效。

## 前置条件

- 练习 1-3 已完成（示例项目里已有 `.claude/settings.json`）。
- 拿到 `templates/format-hook.sh` 和 `templates/team-settings.json`（讲师发放）。
- **格式化工具已预装**（课前清单项）：`jq`、`black`（Python）或 `prettier`（TS/JS）。hook 找不到工具会在界面上报错提示，按提示安装即可。

## 步骤

### 默认路径（所有人先做，约 10 分钟）

在**示例项目**上操作：

1. 安装 hook 脚本：

   ```bash
   mkdir -p .claude/hooks
   cp 【定稿后填充：发放的 format-hook.sh 路径】 .claude/hooks/
   chmod +x .claude/hooks/format-hook.sh   # 在你自己的终端跑（settings 模板 deny 了让 Claude 跑 chmod）
   ```

2. 把 `templates/team-settings.json` 里的 `hooks` 段加回示例项目的 `.claude/settings.json`（练习 3 删掉的就是它——现在脚本就位了，在 JSON 顶层加回 `hooks` 键）：

   ```json
   "hooks": {
     "PostToolUse": [
       {
         "matcher": "Edit|Write|MultiEdit",
         "hooks": [
           {
             "type": "command",
             "command": "${CLAUDE_PROJECT_DIR}/.claude/hooks/format-hook.sh"
           }
         ]
       }
     ]
   }
   ```

3. 重启 `claude`，让 Claude 修改项目里任意一个 .py 或 .ts 文件（比如"把 X 文件里的某个函数加一行注释"）。

4. **验收**：观察文件在 Claude 写入后被自动格式化（缩进/引号/空行被格式化工具统一）。

### 进阶路径（完成默认路径后自选其一，真实项目）

**A. 让官方插件给你的项目提配置建议**

```
/plugin install claude-code-setup@claude-plugins-official
```

然后在**自己的真实项目**里跑：

```
/claude-code-setup
```

按其中一条建议完成配置。
验收：给邻座讲清这条建议是什么、为什么对你的项目有用。
注意：**大仓库跑 claude-code-setup 会很慢，选个小项目。**

**B. 把默认路径的 hook 适配自己的技术栈**

把 `format-hook.sh` 里 case 分支的格式化命令换成你技术栈的（如 `gofmt -w`、`rustfmt`），在自己的真实项目里照默认路径装上。
验收：在真实项目里触发一次自动格式化。

**C. 体验 superpowers 的头脑风暴**

```
/plugin install superpowers@claude-plugins-official
```

然后对一个真实的小需求说："用 brainstorming 帮我设计 X"。
验收：向邻座展示它的提问过程（它会先问你问题而不是直接动手）。

### **fallback 规则（重要）**

> **进阶路径 5 分钟内没跑通（权限 / 网络 / 依赖问题）→ 立刻回到默认路径深化：给 format-hook.sh 加一种新的文件类型支持（比如 `*.go` 用 `gofmt -w`，`*.json` 用 `jq . 文件` 重排）。不要现场排障。**

## 验收标准

- 默认路径：亲眼看到文件被 hook 自动格式化；
- 进阶路径（如果做了）：完成所选路径各自的验收项。

## 卡壳怎么办

- **hook 没触发** → 依次检查四件事：
  1. 脚本有可执行位：`ls -l .claude/hooks/format-hook.sh`，没有就 `chmod +x`；
  2. settings.json 里 matcher 写的是 `"Edit|Write|MultiEdit"`（匹配的是**工具名**，精确名或竖线列表，不是文件路径，别写成 `src/**` 之类）；
  3. `jq` 是否安装：`which jq`，没有就 `brew install jq`【定稿后填充：按公司机器环境替换安装命令】；
  4. 格式化工具本身是否可用：新版脚本找不到工具会直接在界面报错（"black 未安装"/"prettier 未安装"），按提示安装即可；自查命令：`python3 -m black --version`（注意是 python3，hook 跑在非交互 bash 里没有你 shell 的 alias）、`npx --no-install prettier --version`。
- **改了 settings.json 不生效** → hook 配置在会话启动时加载，退出 `claude` 重新启动。
