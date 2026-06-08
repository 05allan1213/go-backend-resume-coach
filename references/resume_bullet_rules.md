# Resume Bullet Rules

## Definition

A resume bullet is not a task summary. It is interview-worthy evidence that the candidate can create value in the target role.

Good bullets combine:
- role-relevant ability
- concrete action
- project/module context
- method or technology
- complexity, result, or verifiable output
- safe ownership wording

## Major-Tech Screening Lens

Score each candidate highlight from 0 to 2 on each dimension:
- Role fit: matches target role or JD
- Technical depth: shows specific technical work or decision
- Complexity: includes system, data, collaboration, quality, or business complexity
- Outcome value: has measurable result or clear deliverable
- Personal contribution: user's part is clear
- Interview defensibility: user can explain details under questioning

Strong resume bullets usually score high on at least four dimensions.

For the user's Go backend autumn recruiting use case, a strong bullet should usually prove at least one of:
- backend fundamentals: API, data model, transaction, cache, auth, tests, logs, error handling
- Go-specific engineering: context, goroutine, channel, sync, graceful shutdown, connection pool, middleware
- cloud-native delivery: Docker, Kubernetes, CI/CD, probes, config, observability, deployment reliability
- AI application backend: RAG, embedding, vector retrieval, agent/tool workflow, fallback, evaluation, tracing

## Bullet Formula

Chinese:

```text
安全动词 + 业务/系统模块 + 技术决策/方法 + 工程难点 + 可验证产出
```

English:

```text
Action verb + module/task + method/technology + result/value
```

## Packaging Levels

Use packaging levels to make truthful claims more competitive.

| Level | Use when | Style |
|---|---|---|
| 保守版 | evidence or contribution is partial | 参与实现 X, 协助 Y, 配合 Z |
| 增强版 | code/docs and personal contribution are clear | 负责实现 X, 基于 Y 设计 Z, 优化 A 流程 |
| 强表达版 | user owned the module and can defend tradeoffs | 设计并实现 X, 重构 Y, 推动 Z 落地 |

Prefer one best version in final output. Show multiple versions only when the user asks for alternatives or when claim strength is uncertain.

Do not create facts while polishing. Improve specificity by naming modules, constraints, decisions, and interview-defensible details.

## Length

Chinese resume bullets:
- usually 25 to 45 Chinese characters
- can be longer for senior or technical resumes when needed
- prefer 2 to 4 bullets per project or experience

English resume bullets:
- usually 80 to 160 characters
- start with an action verb
- keep one main idea per bullet

## Strong Patterns

Go Backend:
- 负责实现用户鉴权接口，基于 JWT 与中间件统一登录态校验和异常返回
- 参与设计订单状态流转逻辑，结合 MySQL 事务处理支付回调与异常回滚
- 基于 Go context 管理外部调用超时，补充日志链路以定位接口失败原因

Backend:
- 参与实现用户权限模块，基于 RBAC 抽象角色校验逻辑，统一后台接口鉴权流程
- 负责订单接口异常排查，结合日志与数据库状态定位事务边界问题

Cloud Native Backend:
- 设计 Go 服务容器化配置，结合 Docker 多阶段构建缩减镜像体积并规范启动流程
- 参与编写 Kubernetes 部署配置，补充健康检查、配置注入与服务暴露规则
- 在个人参与观测建设有证据时，接入 Prometheus 指标与日志中间件，沉淀接口延迟和错误率观测入口

AI Application Backend:
- 基于向量检索构建知识问答链路，串联文档切分、Embedding、召回与上下文生成
- 参与 Agent 工具调用链路开发，封装外部 API 工具并记录执行状态与异常日志
- 封装 LLM 调用服务，补充超时、重试与 fallback 处理以提升交互稳定性

Frontend:
- 参与搭建后台管理页面，封装表单与表格组件，提升多页面复用效率
- 基于路由守卫实现权限菜单控制，完善登录态校验与异常跳转流程

AI/LLM:
- 基于向量检索构建知识问答流程，串联文档切分、Embedding 与召回结果生成
- 参与 Agent 工具调用链路开发，封装外部 API 工具并补充执行日志

Testing:
- 参与服务端接口回归测试，编写核心链路用例并跟踪缺陷修复闭环

Product:
- 参与需求拆解与原型设计，梳理核心用户流程并沉淀验收标准

## Weak Patterns

Avoid:
- 负责项目开发
- 熟悉 Spring Boot、MySQL、Redis
- 熟悉 Go、Docker、K8s、AI
- 完成前端页面
- 参与日常测试
- 优化用户体验
- 提升系统性能
- 使用 Kubernetes 部署项目
- 接入大模型能力
- 实现高并发后端系统

These are too vague unless followed by a module, method, and result.

## Tech Stack Line

Do not dump every dependency. Select stack items that prove the target role and can be defended in an interview.

```text
项目技术栈：Spring Boot, MySQL, Redis, JWT, Docker
个人可防守技术栈：Spring Boot, JWT, 权限接口
```

Go backend example:

```text
项目技术栈：Go, Gin, MySQL, Redis, Docker, Kubernetes
个人可防守技术栈：Go, Gin, JWT, Redis 缓存逻辑
```

AI application backend example:

```text
项目技术栈：Go, REST API, OpenAI SDK, RAG, pgvector, Docker
个人可防守技术栈：Go, REST API, RAG 检索接口, 模型调用封装
```

Rules:
- prefer directly evidenced frameworks, databases, infrastructure, and core capabilities
- separate repository/project technologies from technologies the user personally touched
- final resume stack should prioritize personally defensible technologies
- if a technology is present in the repository but personal contribution is unclear, put it in analysis as "项目包含/待确认", not in the main resume stack
- avoid low-signal utilities unless central to the project
- if fewer than four strong stack items are evidenced, list fewer
- order stack items by target role value, not by dependency-file order
- for Go backend autumn recruiting, prefer Go/backend/data/cloud/AI capabilities over UI or generic tooling

When useful, output both:

```text
项目技术栈：Go, Docker, Kubernetes, GitHub Actions, Prometheus
个人可防守技术栈：Go, Docker, Kubernetes probes
```

Use the second line for the final resume unless the user confirms broader ownership.

## Output Discipline

When evidence is incomplete:
- write a safe bullet
- add an interview preparation note
- list missing metrics or proof

Do not output many alternate versions by default. Choose the version that best fits the target role or JD.

## Interview Hook

Every eye-catching bullet should leave one clear interview hook:
- why this module mattered
- what technical decision was made
- what bug, constraint, or tradeoff appeared
- how correctness, stability, or value was verified

If no interview hook exists, the bullet is probably too generic.

## Follow-Up Risk

When a bullet becomes stronger, also predict what it invites the interviewer to ask.

High-follow-up words:
- 负责, 设计并实现, 重构, 优化, 主导, 落地
- 高并发, 性能, 生产, 平台, 架构, 云原生, AI, RAG, Agent, 自研
- 提升, 降低, 支撑, 稳定性, 可观测性, 全链路

For each high-follow-up bullet, prepare:
- scope question: "你具体做了哪一部分？"
- mechanism question: "怎么实现的？核心流程是什么？"
- tradeoff question: "为什么这么设计？有没有替代方案？"
- verification question: "怎么证明有效？有没有指标或测试？"
- failure question: "出问题怎么排查？"

If the user cannot answer these, downgrade the bullet or add evidence to prepare.
