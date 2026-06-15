# 参考资料库

为 Claude Code 基础培训课程收集的参考资料，抓取于 2026-06-11。每个文件头部有 HTML 注释记录标题、来源 URL 和备注。

> 本目录仅收录**官方文档**与**公开的最佳实践 / 框架 README**。培训中另收集的第三方公众号实战文章因版权原因未公开。

**使用场景约定**：本资料库面向 Claude Code on Bedrock，已剔除个人账号订阅相关内容。

## 目录结构

- `official/` — Claude Code 官方文档（code.claude.com/docs，markdown 原文，20 篇）
- `best-practices/` — Anthropic 与 AWS 官方最佳实践（3 篇）
- `frameworks/` — 工作流框架 README（6 篇：SuperPowers / GSD Core / GitHub Spec Kit / OpenSpec / GStack / ECC，进阶课对比素材）

## Tag 说明

文件名前缀 Tag 标记主题，与培训模块对应：

| Tag | 培训模块 |
|-----|----------|
| [安装配置] [入门] [交互] | 模块 1：认识与上手 |
| [权限] [斜杠命令] [工作流] | 模块 2：核心工作流 |
| [CLAUDE.md] [Settings] [Statusline] | 模块 3：项目级配置 |
| [Skills] [Hooks] [MCP] [Subagents] [Plugins] [多会话] [自动化] | 模块 4：扩展与自动化 |
| [Bedrock] [成本] [模型配置] | 企业接入 |
| [最佳实践] | 贯穿全场 |
| [框架] | 进阶课（第二期） |

## official/（官方文档）

| 文件 | 内容 |
|------|------|
| [入门] quickstart | 快速上手 |
| [安装配置] setup | 安装与高级设置 |
| [交互] interactive-mode | 交互模式与快捷键 |
| [工作流] common-workflows | 常见工作流 |
| [权限] permission-modes | 六种权限模式 |
| [斜杠命令] commands | 内置命令完整参考 |
| [CLAUDE.md] memory | 记忆系统与 CLAUDE.md 层级 |
| [Settings] settings | settings.json 完整参考 |
| [Hooks] hooks / hooks-guide | Hooks 参考与入门指南 |
| [Skills] skills | Skills 体系 |
| [MCP] mcp | MCP 接入 |
| [Subagents] sub-agents | 子代理 |
| [多会话] agent-view | Agent View 面板 |
| [自动化] headless | 非交互模式（claude -p） |
| [Plugins] plugins | 插件体系 |
| [Statusline] statusline | 状态栏 |
| [Bedrock] amazon-bedrock | CC on Bedrock 官方配置 |
| [成本] costs | 用量与成本管理 |
| [模型配置] model-config | 模型配置 |

## best-practices/

- [最佳实践] Anthropic 官方 Claude Code Best Practices — 课程方法论的主要来源
- [Bedrock][最佳实践] AWS 官方部署模式与最佳实践 — 企业接入方式的权威参考
- [Bedrock] AWS Guidance：企业级认证部署方案（OIDC IdP 联邦 + 用量监控）

## frameworks/（进阶课模块 C：框架对比）

对比基线是 **CC 原生 Plan Mode**（零安装零学习成本，见 official/ 下权限与工作流文档）。

- [框架][SuperPowers] obra superpowers README — 工程纪律 skills 集（基础课模块 4 已介绍入门）
- [框架][GSD] GSD Core README — context engineering + spec-driven（原 get-shit-done，已迁移至 open-gsd/gsd-core）
- [框架][SpecKit] GitHub Spec Kit README — Spec-Driven Development 五步流（`/speckit.*`）
- [框架][OpenSpec] Fission-AI OpenSpec README — 轻量 spec 层（`/opsx:propose`，比 Spec Kit 轻）
- [框架][GStack] garrytan gstack README — Garry Tan 的"虚拟工程团队"工作流（30+ skills，autoplan/多角色评审/ship/qa/retro）
- [框架][ECC] everything-claude-code README — agent harness 全家桶（250+ skills/60+ agents，跨 CC/Cursor/Codex/OpenCode）

> 各 README 为对应开源项目的转载，版权归原作者；请以各项目官方仓库为准。
