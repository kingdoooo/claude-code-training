# claude-code-training

Claude Code 基础培训配套资料 —— 面向公司内部工程师的半天工作坊（Claude Code on Bedrock）。

本仓库收录培训用得上的**公开参考资料**、**练习卡**、**可复制模板**和一份**状态栏脚本**。

## 目录

| 目录 | 内容 |
|------|------|
| [`references/`](references/) | 官方文档 + Anthropic/AWS 最佳实践 + 工作流框架 README（按主题打 Tag，见 [references/README.md](references/README.md)） |
| [`exercises/`](exercises/) | 四个模块的配套练习卡 |
| [`templates/`](templates/) | 可直接拿走的模板：`team-settings.json`（团队权限配置）、`format-hook.sh`（保存即格式化 hook） |
| [`statusline/`](statusline/) | Claude Code 状态栏脚本（模型 / 上下文用量 / git 分支 / 会话） |

## 培训模块

1. **认识与上手** — 环境跑起来、第一次对话、对话即操作
2. **核心工作流** — 计划先行 + 随时纠偏
3. **项目级配置** — CLAUDE.md + settings.json 两件套
4. **扩展与自动化** — 从痛点出发选 Skills / Hooks / MCP

## 使用约定

- 面向 **Claude Code on Bedrock**，已剔除个人账号订阅相关内容。
- 参考资料以**官方文档为准**，第三方内容可能滞后。
- `references/` 下框架 README 为对应开源项目的转载，版权归原作者。

## License

本仓库自有内容（练习卡、模板、状态栏脚本、说明文档）以 MIT 许可。`references/` 下转载的官方文档与框架 README 版权归各自原作者，仅作培训参考，不适用本仓库 License。
