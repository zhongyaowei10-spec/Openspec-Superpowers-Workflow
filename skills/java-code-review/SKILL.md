---
name: java-code-review
description: Use when the user asks for a Java code review (Java 代码审查、后端 Review), or during final self-review of L3/L4 changes affecting Java behavior, tests, SQL mappings, builds or configuration.
---

# Java 代码审查

由当前主智能体执行并注明自查。遵守目标仓库 AGENTS.md 和用户范围。无需 OpenSpec 即可单独审查。

## 确定模式和范围

- **仅 Review**：只读检查，不改代码、清单或报告文件，不启动提案和归档。用户明确要求修复时才进入相应开发范围。
- **开发收尾**：L3 涉及 Java 时在归档前审查本次变更一次。L4 还要跟踪高风险路径，核对失败、并发、兼容和恢复条件。L1/L2 及纯非 Java 改动默认跳过，显式请求优先。
- 优先使用指定提交、分支基线、文件或任务范围。未指定时核对 git status、暂存与未暂存差异、相关新增文件。续做任务须覆盖本变更已提交部分。排除无关工作，基线有歧义时说明限制或询问。没有差异时说明检查范围，不虚构结论。

## 追踪行为并按需加载

先对照需求、调用方、测试及变更前后行为，从实际入口追踪到数据写入和返回值。只读与改动相关的下列文档，不因文件名推定缺陷。

| 变更信号 | 参考 |
| --- | --- |
| 分支、金额、时间、状态或 API 契约 | [正确性与兼容性](references/correctness.md) |
| 身份、权限、输入或敏感数据 | [安全边界](references/security.md) |
| 重复请求、共享状态、库存或异步处理 | [并发与幂等](references/concurrency.md) |
| 多步写入、事件、异常或外部调用 | [事务一致性](references/transaction.md) |
| SQL、Mapper、索引或迁移 | [数据库](references/database.md) |
| 批量、循环、缓存或资源生命周期 | [性能](references/performance.md) |
| 模块依赖、分层、构建或项目规范 | [架构](references/architecture.md) |
| 行为变化、回归风险或测试调整 | [测试](references/testing.md) |

例如库存扣减先核对并发更新条件、受影响行数与订单落库的事务边界，再查失败回滚测试。纯 DTO 字段更名优先核对序列化契约和调用方。

## 结论与处理

逐条证明触发条件、实际行为和影响，检查现有防护或上游约束能否排除问题。按严重程度排列，合并同一根因，区分缺陷、规范违反和可选优化。未证实的推断列为待确认事项。只报告本次引入、扩大或用户明确要求检查的问题。

- P0 已确认可导致严重越权、不可逆数据损坏等阻断后果。
- P1 可复现的关键业务错误、事务失效或并发不一致。
- P2 有具体影响的局部缺陷、性能回退或兼容性问题。
- P3 规范偏差或有明确收益的可选改进。

按[报告模板](assets/review-template.md)简明输出。没有发现时说明剩余风险和验证范围，不凑数。开发模式下在授权范围内修复确认的缺陷，复查受影响路径并按项目规则验证。验收条件不满足时保持对应任务未完成，不归档。已通过且相关内容未变的验证可复用。
