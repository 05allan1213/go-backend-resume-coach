# Claim Safety

Use this reference to keep resume claims credible. The goal is not to make every statement weaker; the goal is to match claim strength to evidence.

## Evidence Levels

### Project Evidence

- Level 1: direct evidence from README, docs, architecture notes, API definitions, schema files, tests, CI, Docker, deployment config, dependency files, or explicit code comments.
- Level 2: structural evidence from directories, module names, imports, route files, service boundaries, model names, and dependency usage.
- Level 3: reasonable inference from surrounding code or naming only.

Level 3 claims must use weak wording or be omitted.

### Personal Contribution Evidence

- U1: user explicitly says they owned, designed, implemented, optimized, tested, or delivered the work.
- U2: user says they participated, assisted, collaborated, or handled part of the work.
- U3: user only says the project has a capability, or the repository shows it, but personal contribution is unclear.
- U4: user only observed, learned about, or wants to write something they did not do.

U4 claims must not be written as resume bullets.

## Claim Matrix

| Project evidence | Contribution evidence | Safe claim strength |
|---|---|---|
| Level 1 + U1 | Strong | Can use "负责", "设计并实现", "重构", "优化" |
| Level 1 + U2 | Medium | Use "参与实现", "协助开发", "配合联调" |
| Level 1 + U3 | Weak | Use "项目包含", "仓库体现", avoid personal ownership |
| Level 2 + U1/U2 | Medium | Use concrete but conservative wording |
| Level 3 only | Weak | Mention only as suggestion or risk, not final bullet |
| Any evidence + U4 | Unsafe | Do not write as the user's experience |

## Appropriate Packaging

Packaging is allowed when it strengthens framing without changing facts.

### Allowed

- Replace vague tasks with role-relevant engineering language supported by evidence.
- Surface implicit value from code structure, such as layering, transaction handling, retries, logs, tests, deployment config, or observability.
- Reorder projects and bullets so Go backend, cloud-native, and AI application evidence appears earlier.
- Convert "I helped test/fix/debug" into backend-relevant phrasing when the user can explain the API, logs, failure mode, or fix path.
- Use stronger verbs only when contribution evidence supports them.

### Packaging levels

| Level | When to use | Example style |
|---|---|---|
| Conservative | Contribution or evidence is partial | 参与实现, 协助开发, 配合联调 |
| Enhanced | Evidence is clear and contribution is credible | 负责实现, 基于 X 设计, 优化 Y 流程 |
| Strong | User owned a module and evidence is strong | 设计并实现, 重构, 推动落地 |

### Unsafe packaging

- Turning local demo deployment into production-grade Kubernetes operation.
- Turning an LLM API wrapper into self-developed model or algorithm work.
- Turning participation into ownership of the whole system.
- Adding numbers, scale, latency, users, revenue, accuracy, or defect counts not provided by code, docs, or the user.
- Claiming cloud-native, AI infra, platform, SRE, or architecture ownership from dependency names alone.

## Safe Verbs

### Strong ownership

Use only when both contribution and evidence are strong:
- 负责
- 设计并实现
- 重构
- 优化
- 搭建
- 落地
- 推动

### Participation

Use when the user contributed but did not clearly own the whole module:
- 参与实现
- 协助开发
- 配合联调
- 参与优化
- 支持排查
- 参与测试与验证

### Project capability without personal proof

Use only in analysis, not as the user's direct achievement:
- 项目包含
- 仓库体现
- 代码结构显示
- 该模块支持
- 可作为项目技术点

## Unsafe Patterns

Avoid these unless explicitly supported:
- "主导架构设计"
- "从 0 到 1 搭建生产系统"
- "支撑百万用户"
- "提升 50% 性能"
- "上线后 GMV 增长"
- "自研大模型"
- "负责整个系统"
- "全链路闭环" when only one local module is evidenced
- "云原生平台" when only a Dockerfile or local compose file is evidenced
- "AI Infra" when the project only calls a model API without retrieval, orchestration, evaluation, tracing, or service integration
- "高并发系统" without concurrency, load, cache, queue, lock, benchmark, or traffic evidence

## Metrics Rule

Never create numbers. If useful metrics are absent, output a list such as:
- 接口数量
- 页面数量
- 模块数量
- 数据量
- 测试覆盖率
- 缺陷数量
- 性能指标
- 上线周期
- 用户规模
- 转化率或业务指标
- QPS, p95/p99 latency, error rate, cache hit rate, deployment time, CI pass rate, bug count, retrieval accuracy, answer acceptance rate

## Interview Defensibility

Before writing a final bullet, check whether the user can likely answer:
- Why was this work needed?
- What part did you personally do?
- What alternatives existed?
- What technical tradeoffs were involved?
- How was correctness, quality, or impact verified?

If the answer is unclear, keep the bullet conservative and add it to interview preparation.
