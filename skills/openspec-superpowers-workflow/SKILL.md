---
name: openspec-superpowers-workflow
description: Use when the user or repository requests the OpenSpec + Superpowers bridge for a complex change, or when confirming, revising or resuming that workflow.
---

# OpenSpec + Superpowers

仅在用户或仓库指定桥接流程时启用。后续确认、修改或继续同一变更时沿用。遵守目标仓库 AGENTS.md，默认主智能体在当前工作目录顺序执行和自查。

## 提案

1. 先查相关实现、调用方、测试和已有变更。需求明确时直接提案。仅当用户指定、目标不清或重要方案取舍尚未确定时，使用 brainstorming 的提问和方案比较方法。只问影响决策的问题，结论直接写入 OpenSpec，省去独立设计稿和自动转入 writing-plans 的步骤。
2. 复用明确的变更。必要时用 `openspec list --json` 消歧，仍有多个候选再询问。新建时用 `openspec new change <name>`。命令中的名称仅用字母、数字、连字符和下划线，以字母或数字开头。
3. 用 `openspec status --change <name> --json` 确定依赖顺序。为需生成或修改的产物读取 `openspec instructions <artifact> --change <name> --json`，遵守 schema 和项目规则。按需更新 proposal、design、specs、tasks，复用已读且未变的上下文。
4. 将 tasks.md 写成唯一实施计划和进度清单。按依赖排列，逐项写明编号、目标、关键文件或类、约束及可验证的完成条件。引用设计章节，保留已有编号与完成状态。检查任务覆盖规格并运行 `openspec validate <name> --strict`。

## 交接

- 仅要求提案或修改文档时，到此为止。正常开发在方案和清单就绪后合并摘要，只确认一次。用户已授权直接开发、确认清单或要求继续执行时，直接进入执行。仅修改清单的回复不代表批准开发。
- 默认跳过 openspec-write-plan。仅用户要求，或高风险局部操作的顺序、切换与回滚无法在清单中清楚表达时，调用它补充对应编号的专项说明。没有该技能时将必要说明放在 design.md。只要求规划时不启动编码。
- 执行时使用 openspec-executing-plans。例：用户回复“确认，继续”后，从第一项未完成任务开始，无需再次询问或生成 Plan。
- 若项目没有执行技能，读取 `openspec instructions apply --change <name> --json` 及相关上下文，补齐阻塞产物。直接按 tasks.md 顺序执行，复杂逻辑优先测试，每项满足验收条件再勾选，失败或部分完成保持未勾选。L3、L4 变更涉及 Java 代码、测试、SQL 映射或影响 Java 行为的配置及构建时，在最终验证和归档前调用 java-code-review，由当前主智能体自查一次。L4 加查相关高风险路径。已审查且范围未变时复用结果，验收不通过时修复并复查相关项，未解决前不归档。按仓库要求验证、自查并报告结果、风险和剩余任务。

全部完成且实现、规格和测试一致后，按项目约定或用户要求归档。保留既有项目记忆约定，存在 .superpowers-memory/ 时规划前读取、收尾时更新相关内容。
