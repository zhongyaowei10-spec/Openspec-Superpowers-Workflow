# Dev Workflow Skills

一套面向日常开发的个人 Agent Skills。当前围绕 OpenSpec 和 Superpowers 组织复杂任务，后续可以在 `skills/` 中增加独立能力。

**默认路径**　明确需求 → OpenSpec 提案和增强版任务清单 → 确认一次 → 顺序开发 → 验证与自查 → 按项目约定归档。

## 技能目录

| 技能 | 适用场景 |
| --- | --- |
| [openspec-superpowers-workflow](skills/openspec-superpowers-workflow/SKILL.md) | 新建复杂变更、澄清关键取舍、衔接提案和开发 |
| [openspec-executing-plans](skills/openspec-executing-plans/SKILL.md) | 执行或恢复已有清单，兼容旧版分组计划 |
| [openspec-write-plan](skills/openspec-write-plan/SKILL.md) | 细化指定任务的迁移、切换和回滚步骤 |
| [java-code-review](skills/java-code-review/SKILL.md) | 独立审查 Java 变更，或在复杂任务收尾时按风险自查 |

每个变更只在 `tasks.md` 记录进度。需求明确时跳过 brainstorming。只有明确要求或高风险步骤难以在清单中表达时才补充专项说明。项目内的 AGENTS.md 决定工作目录、测试范围和其他开发约束。

## 安装

使用支持 Agent Skills 的客户端。单独使用 Java 审查技能无需 OpenSpec。使用桥接流程时，目标项目需安装 [OpenSpec](https://github.com/Fission-AI/OpenSpec) CLI 并完成初始化。技能借鉴 [Superpowers](https://github.com/obra/superpowers) 的开发方法，直接执行清单无需单独安装 Superpowers。

### Windows / Codex

在本仓库根目录打开 PowerShell，先预览，再执行。

```powershell
.\scripts\install.ps1 -WhatIf
.\scripts\install.ps1
```

脚本为 `skills/` 下每个含 SKILL.md 的一级目录在 `~/.agents/skills/` 建立目录联接。相同联接会跳过，遇到其他同名路径时停止，请先比较内容并备份。可通过 `-SkillsRoot` 指定其他安装目录。安装后在新会话中查看技能列表。

保留本仓库的路径。修改源码后，全局联接直接指向新版本。新增技能需再运行一次安装脚本。迁移或卸载前先核对联接目标，只移除对应的联接，保留源目录。更新仓库前请检查变更，因为它们会影响使用这些技能的所有项目。

### 其他环境

将所需的技能子目录复制或链接到客户端的技能目录，保持 `技能名/SKILL.md` 结构。复制安装时需手动同步后续更新。

## 在项目里启用

1. 将 [任务规则](templates/openspec-rules.yaml) 中的 `rules.tasks` 合并进目标项目的 `openspec/config.yaml`，保留已有规则、项目上下文和测试命令。
2. 需要自动分级时，将 [AGENTS.md 片段](templates/AGENTS.md) 合并到项目根目录的同名文件。只想手动调用时可以跳过。Java 项目还可合并 [Java 日常规范](templates/AGENTS-Java%20Code.md)，按现有框架和构建工具调整。
3. 从目标项目执行 `openspec list --json`。选择已有变更，将下面的 CHANGE_NAME 换成对应名称，确认输出中的规则和执行状态。

```powershell
openspec instructions tasks --change CHANGE_NAME --json
openspec instructions apply --change CHANGE_NAME --json
```

这两个命令用于检查配置与进度。已有清单不会自动改写。

| 级别 | 判断依据 | 默认处理 |
| --- | --- | --- |
| L1 | 样式、文案、局部缺陷 | 直接修改并自检 |
| L2 | 单模块且边界清楚 | 简述步骤，实施并验证 |
| L3 | 跨模块行为、新业务流程 | 提案与清单，确认后执行 |
| L4 | 权限、数据迁移、交易一致性、核心状态机 | 在 L3 基础上检查异常与回退，按需补充专项说明 |

## Java 审查

L1、L2 默认局部自检。涉及 Java 代码、测试、SQL 映射、构建或配置的 L3、L4 变更在归档前由主智能体审查一次。L4 额外核对相关高风险路径。纯前端改动跳过 Java 审查。已有用户更新后重新运行安装脚本，并将新版分级规则同步到使用自动分级的项目。

独立请求 Review 时只读。技能根据实际变更选读[专项参考](skills/java-code-review/references/)，按[报告模板](skills/java-code-review/assets/review-template.md)给出位置、触发条件、影响和修复建议。P0 至 P3 依次表示阻断性风险、关键业务错误、局部问题和规范或优化建议。自动审查属于开发收尾，不单独创建任务清单。

## 调用示例

以下为会话提示词。示例中的变更名应替换成实际名称。

```text
$openspec-superpowers-workflow 设计订单导出权限校验，先给我提案和任务清单。
$openspec-executing-plans 继续 order-export，从首个未完成任务开始。
$openspec-write-plan 为 order-export 的 2.1 补充切换和回退步骤，暂不编码。
$java-code-review 只读审查当前未提交的订单变更，重点检查重复扣减和事务回滚。
```

## 增加自己的技能

按 [Agent Skills 规范](https://agentskills.io/specification) 在 `skills/` 下新建小写短横线命名的文件夹。参考 [Anthropic Skills](https://github.com/anthropics/skills) 的独立目录布局。每个技能至少提供一个 SKILL.md，按需添加 references、scripts 和 assets。仓库级安装工具和项目模板放在根目录。

```markdown
---
name: example-skill
description: Use when a specific development task needs this capability.
---

# 技能目标

说明触发条件、操作步骤、完成标准及一个调用示例。
```

提交前检查名称与目录一致、相对链接有效、示例不含私有数据。用一个应触发和一个不应触发的真实场景做自查，并检查 `git status --short`，避免提交本机配置或凭据。
