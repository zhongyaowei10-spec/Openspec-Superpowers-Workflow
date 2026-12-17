---
name: openspec-write-plan
description: Use when explicitly asked for an OpenSpec implementation plan or when a risky migration, cutover or rollback needs sequencing beyond tasks.md.
license: MIT
metadata:
  requires: OpenSpec CLI
  author: dyx
  version: "2.0.0"
---

# OpenSpec 专项实施说明

tasks.md 是唯一进度清单。普通变更直接使用 openspec-executing-plans。用户点名本技能即视为要求规划。

1. 使用指定变更或上下文中唯一明确的变更。有歧义时用 `openspec list --json` 查找，仍不明确再问。名称须匹配 `^[A-Za-z0-9][A-Za-z0-9_-]*$`。
2. 用 `openspec instructions apply --change <name> --json` 定位 tasks.md 和依赖。复用已读内容，检查相关设计、规格、实现和测试。缺少清单时先补齐，范围不明确时先澄清。
3. 只展开指定编号或需要独立说明的高风险步骤。用户明确要求完整计划时覆盖所有指定范围。沿用 writing-plans 的具体路径和验证方法，避免重复已有设计或生成第二套勾选框。
4. 在 `docs/superpowers/plans/YYYY-MM-DD-<name>-tasks-<first>-<last>.md` 记录操作顺序、前置条件、关键文件、检查命令与预期结果、停止条件和回滚方法。单项首尾编号相同。复用已有匹配说明，保留无关内容。默认一份，显式指定 `--max-tasks N` 时按正整数上限分组。
5. 每项用 `<!-- openspec-task: 2.1 -->` 标明准确编号，在 tasks.md 对应项下附相对链接，不改变勾选状态。逐一核对编号与链接。报告范围和路径。只请求规划时结束，已授权继续开发时交给 openspec-executing-plans。

例如，迁移中的 2.1 需要双写切换和失败回退，仅展开 2.1，其余任务仍直接按原清单执行。
