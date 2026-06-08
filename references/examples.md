# Examples

## Example 1: Repo plus personal contribution

Input facts:
- Repository contains FastAPI routes, SQLAlchemy models, Alembic migrations, JWT auth, Dockerfile.
- User says they implemented login and role permission APIs, but not deployment.
- Target role: backend intern.

Safe output:

```markdown
### 资产 1：登录与权限接口
- 能力标签：后端、鉴权、JWT、权限控制
- 证据来源：FastAPI routes, SQLAlchemy models, user contribution statement
- 个人贡献：implemented login and role permission APIs
- 可写强度：强
- 简历表达：负责实现登录与角色权限接口，基于 JWT 完成用户身份校验与权限控制
- 面试展开：JWT 校验流程、权限粒度、异常处理
- 风险/缺口：数据模型设计、迁移脚本和 Docker 部署需确认个人参与后再写

项目技术栈：FastAPI, SQLAlchemy, MySQL, JWT, Docker
个人可防守技术栈：FastAPI, JWT, 权限接口
- 负责实现登录与角色权限接口，基于 JWT 完成用户身份校验与权限控制
```

Avoid:

```markdown
- 主导搭建生产级权限平台，支撑公司后台系统稳定运行
```

Reason: deployment and production impact are not supported, and the user did not own the whole platform.

## Example 2: Internship testing experience

Input facts:
- User wrote API test cases, ran regression, captured logs, reported bugs.
- No exact defect count or performance number.
- Target role: backend or QA.

Safe output:

```markdown
- 参与服务端接口回归验证，编写核心链路测试用例并跟踪异常复现过程
- 使用 Postman 与抓包日志定位接口异常，协助开发补充缺陷上下文与复现步骤
- 整理测试报告与冒烟检查清单，沉淀版本回归过程中的质量风险点
```

Avoid:

```markdown
- 独立完成 6 轮全量回归，定位 4 个核心缺陷并将 p99 延迟稳定至 200ms
```

Reason: numbers were not provided.

## Example 3: JD tailoring

JD signals:
- backend API development
- Redis cache
- high-concurrency order system
- Docker deployment

User assets:
- Strong: order API, MySQL transaction handling
- Medium: Docker local deployment
- Weak: Redis dependency exists but user did not touch cache code

Tailored decision:
- Put order API and transaction handling first.
- Mention Docker as environment support, not production deployment.
- Do not claim Redis cache optimization unless user evidence exists.

Safe output:

```markdown
- 负责订单接口核心逻辑实现，结合 MySQL 事务处理订单状态流转与异常回滚
- 参与接口联调与异常排查，基于日志定位参数校验和状态一致性问题
- 配合 Docker 本地环境部署，完善服务启动与接口验证流程
```

## Example 4: Go backend autumn recruiting project

Input facts:
- Repository contains `go.mod`, `cmd/server`, `internal/handler`, `internal/service`, `internal/repository`, MySQL migrations, Redis config, JWT middleware, Dockerfile.
- User says they implemented login, user profile APIs, and part of Redis cache logic.
- No traffic, latency, or production usage evidence.
- Target role: Go backend autumn recruiting.

Safe output:

```markdown
### 资产 1：Go 用户与鉴权服务
- 能力标签：Go 后端、REST API、JWT、MySQL、Redis
- 证据来源：go.mod, internal/handler, internal/service, migrations, JWT middleware, user contribution statement
- 个人贡献：implemented login/profile APIs and part of cache logic
- 可写强度：强
- 简历表达：负责实现用户登录与资料接口，基于 JWT 中间件统一身份校验与异常返回
- 面试展开：接口分层、JWT 校验流程、Redis 缓存策略、错误处理
- 风险/缺口：不要声称高并发、生产上线或完整权限平台

项目技术栈：Go, Gin, MySQL, Redis, JWT, Docker
个人可防守技术栈：Go, Gin, JWT, 用户接口, Redis 缓存逻辑
- 负责实现用户登录与资料接口，基于 JWT 中间件统一身份校验与异常返回
- 参与接入用户资料缓存逻辑，围绕缓存读写与过期策略补充接口数据访问路径
```

Avoid:

```markdown
- 主导搭建高并发用户中心，支撑生产环境百万级用户访问
```

Reason: traffic, production deployment, and full-system ownership are not evidenced.

## Example 5: Cloud-native backend project

Input facts:
- Repository contains Go service, Dockerfile, Kubernetes Deployment/Service/Ingress, Helm chart, GitHub Actions, Prometheus metrics endpoint.
- User says they containerized the service, wrote part of the K8s manifests, and added health checks.
- No production cluster or SRE ownership evidence.
- Target role: Go backend or cloud-native backend intern.

Safe output:

```markdown
### 资产 1：Go 服务云原生部署链路
- 能力标签：Go 后端、Docker、Kubernetes、CI/CD、可观测性
- 证据来源：Dockerfile, k8s manifests, Helm chart, GitHub Actions, metrics endpoint, user contribution statement
- 个人贡献：containerized service, wrote part of manifests, added probes
- 可写强度：中到强
- 简历表达：参与 Go 服务容器化与 K8s 部署配置，补充健康检查与服务暴露规则
- 面试展开：镜像构建、K8s 资源配置、探针配置、环境变量注入、服务暴露
- 风险/缺口：GitHub Actions、Prometheus、Helm 和生产集群经验需确认个人参与后再写

项目技术栈：Go, Docker, Kubernetes, Helm, GitHub Actions, Prometheus
个人可防守技术栈：Go, Docker, Kubernetes Deployment/Service, health probes
- 参与 Go 服务容器化与 K8s 部署配置，补充健康检查、服务暴露与环境配置
```

Avoid:

```markdown
- 负责云原生平台建设，主导生产集群服务治理与稳定性保障
```

Reason: production cluster, platform ownership, and service governance are not evidenced.

## Example 6: AI application backend project

Input facts:
- Repository contains Go API service, LLM SDK client, prompt templates, document chunking, embedding pipeline, pgvector queries, retrieval service, streaming response handler.
- User says they implemented retrieval APIs and model-call wrapper, but did not train models.
- Target role: Go backend with AI preference.

Safe output:

```markdown
### 资产 1：AI 知识问答后端链路
- 能力标签：Go 后端、RAG、Embedding、向量检索、LLM 调用
- 证据来源：LLM client, prompt templates, chunking code, embedding pipeline, pgvector queries, retrieval service, user contribution statement
- 个人贡献：implemented retrieval APIs and model-call wrapper
- 可写强度：强
- 简历表达：负责实现知识问答检索接口，串联文档切分、Embedding、向量召回与 LLM 结果生成
- 面试展开：RAG 流程、召回参数、上下文拼接、模型调用边界
- 风险/缺口：超时、重试、fallback、Prompt 设计和评估逻辑需确认代码或个人参与后再写

项目技术栈：Go, REST API, OpenAI SDK, RAG, pgvector, Docker
个人可防守技术栈：Go, REST API, OpenAI SDK, RAG 检索接口, 模型调用封装
- 负责实现知识问答检索接口，串联文档切分、Embedding、向量召回与 LLM 结果生成
- 封装模型调用服务，统一检索接口与 LLM 结果生成链路
```

Avoid:

```markdown
- 自研大模型问答系统，负责模型训练、推理优化与 AI Infra 平台建设
```

Reason: model training and infrastructure ownership are not supported.

## Example 7: Internship description packaged for backend

Input facts:
- User interned on a backend team, wrote API test cases, checked logs, reproduced bugs, helped developers verify fixes, and documented regression notes.
- User did not implement the main service code.
- Target role: Go backend autumn recruiting.

Safe output:

```markdown
- 参与服务端接口回归验证，围绕登录、查询等核心链路编写用例并跟踪修复闭环
- 基于接口日志和复现步骤定位异常上下文，协助开发排查参数校验与状态流转问题
- 整理回归检查清单与缺陷记录，沉淀后端接口质量风险和验证流程
```

Appropriate packaging:
- This frames testing work as backend quality, API understanding, and debugging support.
- It must not become "负责后端接口开发" unless the user actually implemented the interfaces.

## Example 8: Resume-wide interviewer follow-ups

Input facts:
- Resume contains a Go backend project with JWT, MySQL, Redis, Docker.
- Resume contains a cloud-native project with Kubernetes and Prometheus.
- Resume contains an AI knowledge-base project with RAG and LLM API.
- Internship section says the user wrote API test cases and helped reproduce bugs.
- Skills section lists Go, Redis, MySQL, Docker, Kubernetes, RAG.
- Education section lists core CS courses and a team competition award.
- Timeline shows a short internship and a later shift toward Go backend roles.
- Target role: Go backend autumn recruiting, JD mentions AI and cloud-native familiarity.

Safe output:

```markdown
## 面试官第一眼关注点
- 最可能被优先追问：Go 后端项目的接口分层、Redis 使用原因、K8s 部署是否真实落地、RAG 链路细节
- 看起来强但需要防守的表述：云原生、RAG、优化、负责实现
- 可能被忽略或需要前置强调的经历：实习中的接口日志排查可以包装成后端质量与排障能力

## 按简历模块的追问清单
### 实习/工作经历
- 可见来源：实习经历 - API 测试、日志排查、缺陷复现
- 优先级：must prepare
- 问题：你实习里具体参与了哪些接口？怎么判断 bug 是接口、数据还是环境问题？
- 为什么会问：实习经历写的是测试和协助排查，面试官会确认你是否理解后端链路
- 回答方向：准备 1 个接口异常复现案例，说明请求参数、日志、复现步骤、开发修复后的验证方式
- 准备证据：测试用例、缺陷记录、日志片段、复现步骤
- 弱回答风险：不要说自己负责接口开发，除非确实写过代码

### 个人项目/课程项目/开源
- 可见来源：Go 后端项目 - JWT、MySQL、Redis
- 优先级：must prepare
- 问题：JWT 鉴权为什么放在中间件？token 过期、刷新和异常返回怎么设计？
- 为什么会问：这是 Go 后端项目里最容易被抽查的接口基础能力
- 回答方向：画出登录、鉴权中间件、handler、service、repository 的调用链
- 准备证据：接口路由、中间件代码、错误码设计
- 弱回答风险：如果没有 refresh token，不要临场编造

- 可见来源：云原生项目 - Kubernetes、Prometheus
- 优先级：deep dive
- 问题：Kubernetes 里你写过哪些资源？readiness 和 liveness probe 分别解决什么问题？
- 为什么会问：简历出现云原生，面试官会确认不是只写了 Dockerfile
- 回答方向：准备 Deployment、Service、Ingress、ConfigMap、probe 的作用和项目配置片段
- 准备证据：K8s manifests、部署说明、环境截图或验证记录
- 弱回答风险：如果没有真实集群经验，要说明是部署配置与本地/测试环境验证

- 可见来源：AI 知识库项目 - RAG、LLM API
- 优先级：deep dive
- 问题：RAG 的文档切分、Embedding、召回、上下文拼接分别怎么做？回答不准时怎么排查？
- 为什么会问：JD 看重 AI，RAG 是最可能被深挖的 AI 应用后端点
- 回答方向：准备完整链路、向量库选择、召回参数和日志排查方式
- 准备证据：检索接口、向量查询、prompt/context 组装代码
- 弱回答风险：不要说自研大模型或模型训练

### 技能栈
- 可见来源：技能栈 - Redis
- 优先级：foundations
- 问题：Redis 在项目中解决了什么问题？key 怎么设计？怎么处理缓存一致性？
- 为什么会问：技能栈列 Redis，但面试官会看是否真的用过
- 回答方向：结合项目里的缓存对象、过期时间、更新策略讲，不要背概念
- 准备证据：缓存代码、key 设计、接口调用路径
- 弱回答风险：如果只是依赖存在但没写逻辑，应降级为了解或项目包含

### 教育/课程/竞赛/证书/其他
- 可见来源：教育经历 - 核心课程、团队竞赛奖项
- 优先级：pressure
- 问题：这个奖项是个人还是团队？你具体负责哪部分，和后端岗位有什么关系？
- 为什么会问：奖项和课程容易被用来验证基础与个人贡献
- 回答方向：说明团队规模、个人任务、技术点和可迁移能力
- 准备证据：证书、项目材料、分工说明
- 弱回答风险：不要把团队成果说成个人主导

### 时间线/岗位匹配/JD 差距
- 可见来源：时间线 - 短实习、后续转向 Go 后端，JD 关注 AI/云原生
- 优先级：pressure
- 问题：为什么从实习测试/协作经历转向 Go 后端？AI 和云原生哪个项目最能证明岗位匹配？
- 为什么会问：面试官会验证职业选择是否稳定，以及 JD 关键词是否真实匹配
- 回答方向：用实习排障经历连接后端链路理解，再用 Go 项目证明编码能力，用 AI/云原生项目证明差异化
- 准备证据：经历时间线、项目排序理由、JD 关键词匹配表
- 弱回答风险：如果回答成“都了解一点”，会削弱主线

## 高频必准备问题
- 你最能代表 Go 后端能力的项目是哪一个，为什么？
- 你实习中最有技术含量的一次问题排查是什么？
- 你的云原生项目是生产落地、测试环境，还是本地实验？
- 你的 AI 项目里哪些是你写的，哪些是调用第三方能力？

## 八股/基础关联题
- Go context 的作用，如何处理超时和取消？
- MySQL 事务隔离级别和索引失效场景
- Redis 缓存穿透、击穿、雪崩和一致性处理
- HTTP 中间件、JWT 鉴权、错误码设计
```

Avoid:

```markdown
只围绕个人项目列问题，忽略实习、技能栈、JD 和云原生/AI 强表述。
```

Reason: real interviewers ask from the visible resume, not from the repository alone.
