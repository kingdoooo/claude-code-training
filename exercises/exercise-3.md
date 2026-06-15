# 练习 3：Harness 两件套（15 分钟）

> 配套模块 3。为示例项目配出 CLAUDE.md 和 settings.json——这是把 Claude Code 从"能用"变成"好用"的两个文件。

## 目标

从一份杂乱的团队约定清单里，筛出该进 CLAUDE.md 的内容写成 ≤20 行的 CLAUDE.md，并基于团队模板配出本项目的 `.claude/settings.json`。

## 前置条件

- 练习 1 已完成，示例项目可用。
- 拿到 `templates/team-settings.json`（讲师发放）。

## 输入材料：团队约定清单（10 条）

> 1. 金额相关计算一律用整数"分"，禁止浮点数
> 2. 所有 API 响应包在 `{ data, error }` 结构里
> 3. 跑测试用 `npm test`【定稿后按技术栈替换】
> 4. 组件/模块文件用 named export，不用 default export
> 5. 提交信息遵循 Conventional Commits（feat/fix/docs...）
> 6. 新建一个 API 路由要执行 8 个固定步骤（查重→schema→handler→测试→...）
> 7. 发布前要跑一遍完整回归检查清单（15 项）
> 8. 数据库迁移文件的生成、命名、回滚流程
> 9. 本项目 2023 年从 Express 迁移到 Fastify 的决策背景与讨论记录
> 10. 团队成员名单与各自负责的模块分工

**注意：这 10 条里有的该进 CLAUDE.md，有的不该。筛选本身就是练习的核心。**

## 步骤

1. 从清单里挑出你认为该进 CLAUDE.md 的条目，在示例项目根目录写一份 **不超过 20 行** 的 `CLAUDE.md`。挑选时问自己：这条是"每次对话都该让 Claude 知道的规则"吗？

2. 基于 `templates/team-settings.json` 删改出本项目的 `.claude/settings.json`：
   - 把模板复制为示例项目的 `.claude/settings.json`；
   - **先删掉整个 `hooks` 段**——它依赖的脚本要到练习 4 才安装，现在留着每次编辑都会报错（练习 4 会加回来）；
   - 按示例项目实际情况删掉用不上的 allow 条目、补上缺的；
   - deny 段保留对 `.env` 和危险命令的拦截。

3. **邻座互查**（各 2 分钟）：
   - 对方的 CLAUDE.md 里有没有混进工作流（要列步骤才说得清的事）或废话（Claude 不需要知道的背景）？
   - 对方的 deny 有没有盖住 `.env`（注意：光 deny `Read(.env*)` 不够，`cat .env` 走的是 Bash，要连 `Bash(cat *.env*)` 一起 deny）和危险命令（`rm`、`sudo`、`git push`）？

## 验收标准

- 两个文件就位：项目根目录的 `CLAUDE.md`（≤20 行）和 `.claude/settings.json`；
- 重启 `claude`，问"这个项目里金额应该怎么表示？"——答案应是"整数分、禁止浮点数"（这条只写在你的 CLAUDE.md 里，Claude 答对就证明文件被加载了；问"跑测试用什么命令"不可靠，它读 package.json 也能答对）。

## 卡壳怎么办

- **不确定某条算规则还是工作流** → 判断标准：**一句话能说完的是规则（进 CLAUDE.md），要列步骤的是工作流（不进，模块 4 会讲它们的去处）。**
- **settings.json 改完启动报错** → 多半是 JSON 语法问题（多了逗号、少了引号），把文件内容贴给 Claude 让它找语法错误。

---

## 讲师版答案（学员先别看：完成互查后再对照）

<details>
<summary>点开对答案</summary>

- **第 1-5 条 → 进 CLAUDE.md**。它们都是一句话能说完的规则/约定，Claude 每次干活都该遵守。
- **第 6-8 条 → 不进 CLAUDE.md，该做成 Skills**。它们是多步骤工作流，写进 CLAUDE.md 会撑爆它且平时用不到——模块 4 讲 Skills 时会回收这个伏笔。
- **第 9-10 条 → 哪都不进**。迁移决策背景和团队分工是给人看的文档，Claude 改代码用不上，属于"文档废话"。

</details>
