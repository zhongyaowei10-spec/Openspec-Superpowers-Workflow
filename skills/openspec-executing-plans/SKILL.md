---
name: openspec-executing-plans
description: Use when the user confirms, starts or resumes implementation of an OpenSpec change with tasks.md, including changes with optional or legacy Superpowers plans.
license: MIT
metadata:
  requires: OpenSpec CLI
  author: dyx
  version: "2.0.0"
---

# 直接执行 OpenSpec 清单

tasks.md 是唯一进度清单，无需独立 Plan 或额外安装 Superpowers。执行请求已包含开发授权。遵守目标仓库 AGENTS.md，采用 executing-plans 的逐项检查、实施、验证方法，默认当前主智能体在现有工作目录顺序执行并自查，跳过执行模式选择和重复确认。

## 定位与检查

1. 使用指定名称或上下文已确定的变更。必要时用 `openspec list --json`，仅有一个候选时直接使用，仍有歧义则询问。名称须匹配 `^[A-Za-z0-9][A-Za-z0-9_-]*$`。说明所选变更。
2. 运行 `openspec instructions apply --change <name> --json`，检查状态、清单和上下文。复用已读且未变的内容。若 blocked，按依赖补齐缺失产物或说明阻塞。若 all_done，核对结果和既有验证证据，避免重做。
3. 从用户指定范围内首个依赖满足的未完成项开始。检查相关实现、调用方、测试和本地改动。旧任务缺少细节时从规格和设计补齐必要信息。仅在无法确定关键业务决策时询问。

## 实施与进度

- 先读当前任务链接的专项说明。旧变更可参考 `docs/superpowers/plans/` 中名称精确匹配的日期前缀计划（含分组后缀 `-tasks-<first>-<last>`）。只取对应 `<!-- openspec-task: LABEL -->` 的内容。计划与现行规格冲突时核对差异，不能据旧勾选推断完成。没有计划时直接执行。
- 按需使用 TDD，复杂规则和缺陷优先写失败测试。完成最小改动，运行相关验证。失败时排查修复，部分完成或验证失败保持未勾选，记录阻塞及剩余工作。
- 满足该项全部验收条件后立即在 tasks.md 勾选准确编号，保留其他内容。例：完成 1.1 不能勾选 1.10。无需更新任何计划副本。中断恢复时先检查已落地的部分实现。
- L3、L4 变更涉及 Java 代码、测试、SQL 映射或影响 Java 行为的配置及构建时，在最终验证和归档前调用 java-code-review，由当前主智能体自查一次。L4 加查相关高风险路径。已审查且范围未变时复用结果，验收不通过时修复并复查相关项，未解决前不归档。
- 按项目规定收尾，跨模块改动做一次全量验证。已有通过证据且相关内容未变时不重复运行。自查实现与规格、清单、测试是否一致，发现未满足的任务恢复未勾选。报告进度、验证命令及结果、风险和未验证事项。全部完成后按项目约定或用户要求归档。
