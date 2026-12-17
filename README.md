# 知识库整理 · knowledge-base-tidy

让被 AI Agent 写乱的知识库重新清爽，并建立持续有效的写入规矩。

这是一个面向 Codex 的中文 Agent Skill，适用于 Obsidian 知识库、文档文件夹和项目 `docs/`。它指导 Agent 先盘点、再解释、经用户确认后分步整理，重点处理重复规则、冗余索引、过期模块和操作流水账。

> 本项目提供整理工作流，不是独立清理软件。实际读写文件、修改脚本和检查链接由你使用的 Agent 及其运行环境完成。

## 能解决什么问题

- 首页、AGENTS、MEMORY 和规则主文档反复抄写同一组规则。
- 进度页越写越长，当前状态淹没在操作记录里。
- 人看的资料、Agent 指令、程序数据混在一起。
- 草稿、旧版、作废模块和派生页面持续堆积。
- 整理完又被 Agent 写乱，缺少明确的写入约束。

## 整理原则

**删字不删规则，保护正文，先挪后删，逐步确认。**

作品、脚本和笔记原文属于保护范围；待删除文件先移入 `_待删/`，确认后再清空。规则主文档先出草稿，经审核再替换。涉及脚本和索引的目录移动，需要同步修脚本、修链接并检查结果。

这些是对 Agent 的行为要求，不是操作系统级保护。开始前应保留可恢复的备份，并明确正文目录与排除范围。

## 快速开始

### 1. 获取项目

在 GitHub 点击 **Code → Download ZIP** 并解压，或执行：

```sh
git clone https://github.com/hanyuchengap90/knowledge-base-tidy.git
cd knowledge-base-tidy
```

### 2. 安装到 Codex

默认安装到用户级技能目录 `~/.agents/skills/knowledge-base-tidy`。安装脚本仅复制技能文件，不会开始整理知识库；若已有同名版本，会先将其移到技能目录之外的备份目录。

**Windows / PowerShell**（在解压后的项目目录运行）：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**macOS / Linux**：

```sh
sh ./install.sh
```

也可手动将仓库中的整个 `knowledge-base-tidy/` 文件夹复制到用户主目录下的 `.agents/skills/`。项目根目录本身不是技能目录，不要把 README 或安装脚本当成 `SKILL.md`。

安装后查看 Codex 的技能列表；CLI / IDE 可输入 `/skills` 或在提示中写 `$knowledge-base-tidy`。如果尚未出现，重启 Codex。不同客户端的入口可能不同，参见 [Codex 官方技能文档](https://developers.openai.com/codex/skills/)。

### 3. 给出目录和保护范围

```text
$knowledge-base-tidy
请整理这个知识库：<知识库绝对路径>
正文目录：<作品目录>、<笔记原文目录>，这些目录不要修改。
先只做盘点和诊断，给我文件用途、读者和处理建议，等我确认后再执行。
```

你也可以自然描述“知识库太乱，帮我整理”。需要确保选中该技能时，建议显式写出技能名称。

## 八步工作流

| 步骤 | 做什么 | 交付内容 |
| --- | --- | --- |
| 1. 盘点 | 确认保护范围，识别文件由人、Agent 还是程序使用 | 文件清单与读者分类 |
| 2. 诊断 | 查找流水账、规则复制、派生页和版本堆积 | 带原文证据的问题清单 |
| 3. 解释与确认 | 用白话解释每个文件的来历和用途 | 保留／精简／移动／删除建议表 |
| 4. 规划结构 | 分开正文、参考和 Agent 维护资料 | 目标目录方案 |
| 5. 执行整理 | 备份、移动、修改维护脚本、修复链接 | 整理结果与检查情况 |
| 6. 精简规则 | 去重复，细节与历史移到维护目录 | 待审规则草稿 |
| 7. 建立写入规矩 | 约束进度页、经验记录及新增文件 | AGENTS.md 与 CLAUDE.md |
| 8. 收尾 | 对比规模和移动项，提示后续复查 | 整理前后对比 |

每一步先给用户看，再进入下一步。下列目录仅是技能提供的目标示意，具体布局按知识库现状确定：

```text
知识库/
├── AGENTS.md
├── CLAUDE.md
├── 规则主文档.md
├── 正文目录/          # 原文保护
├── 参考/              # 人看的模板、经验、背景
├── _agent/            # Agent 和程序使用的维护资料
└── _待删/             # 经确认后再清空
```

## 项目结构

```text
knowledge-base-tidy/
├── README.md
├── install.ps1
├── install.sh
└── knowledge-base-tidy/
    └── SKILL.md        # 完整工作流与写入规矩模板
```

技能本身只有 Markdown，不依赖 Python、Node.js、外部 API 或付费服务。安装需要 PowerShell 或 POSIX shell；实际整理能力取决于 Agent 的文件访问权限与可用工具。

## 更新、备份与卸载

- 更新：下载新版并再次运行安装脚本。
- 备份：旧版本保存在 `~/.agents/skill-backups/knowledge-base-tidy-<时间>-<唯一后缀>/`，脚本会显示具体位置。
- 回滚：关闭相关任务，将当前技能文件夹移到其他位置，再把备份文件夹恢复为 `~/.agents/skills/knowledge-base-tidy`。
- 卸载：将安装后的技能文件夹移出 `.agents/skills/`，重启 Codex；备份可按需另行保留。

## 验证范围

技能正文按原始压缩包保留。macOS 安装脚本已在隔离目录验证首次安装、重复安装备份和安装失败回滚；Windows 安装脚本尚未在 PowerShell 环境实测。尚未用本次分发版本完整整理真实知识库。

## 反馈与贡献

欢迎通过 [Issues](https://github.com/hanyuchengap90/knowledge-base-tidy/issues) 提交问题或通过 Pull Request 改进。反馈请附客户端、系统、复现步骤和脱敏后的目录示例；不要提交凭据或私人笔记。
