# Role Mapping

Use this reference to decide which evidence matters most for the target role. If a concrete JD is provided, use the JD as the primary signal and this file as fallback.

## General Rule

Do not list everything the project uses. Select 4 to 6 high-signal technologies or capabilities that best support the target role.

Default assumption: if the user does not provide a target role, optimize for Go backend autumn recruiting. Treat cloud-native and AI evidence as differentiators, not as unsupported role switches.

## Go Backend Autumn Recruiting

Prioritize:
- Go service structure: `cmd`, `internal`, `pkg`, handler/controller, service, repository/dao, model, middleware, config
- API design: REST, gRPC, route grouping, request validation, error handling, response structure
- data and consistency: MySQL/PostgreSQL schema, ORM, transactions, indexes, migrations, idempotency
- cache and async: Redis, MQ, scheduler, worker, retry, timeout, rate limit, backoff
- backend engineering: auth, RBAC/JWT/session, logging, tests, CI, Docker, deployment, observability
- Go-specific depth: goroutine/channel usage, context cancellation, sync primitives, connection pools, graceful shutdown

Common evidence:
- `go.mod`, `go.sum`, `cmd`, `internal`, `pkg`
- files or directories named handler, controller, service, repository, dao, model, middleware, config
- SQL, migrations, protobuf, OpenAPI, API docs
- tests, benchmark files, Dockerfile, compose, CI workflows

Stack shape:
- Go + backend framework/protocol + database + cache/queue + deployment/observability

Good positioning:
- "Go 后端项目" when API, data, and service structure are evidenced
- "云原生后端项目" when deployment, K8s, CI/CD, or observability is evidenced beyond a token Dockerfile
- "AI 应用后端项目" when model calls are part of a backend workflow with retrieval, tools, evaluation, fallback, or product flow

Do not:
- list every package in `go.mod`
- call basic CRUD "high concurrency" without evidence
- call local Docker usage "production cloud-native"
- call an API wrapper "AI Infra" without orchestration, evaluation, tracing, or service integration

## Backend

Prioritize:
- API design, routing, controller/service/DAO boundaries
- database schema, SQL, ORM, transactions
- cache, queue, scheduler, async jobs
- auth, permission, session, token, gateway
- logging, error handling, monitoring, deployment

Common evidence:
- controller, service, repository, dao, model, migration
- SQL files, ORM models, Redis/MQ config
- Dockerfile, docker-compose, CI, nginx

Stack shape:
- backend framework + database + cache/queue + auth/deployment

## Cloud Native Backend

Prioritize:
- containerization: Dockerfile quality, multi-stage build, compose for local integration
- orchestration: Kubernetes Deployment, Service, Ingress, ConfigMap, Secret, probes, resource limits
- delivery: GitHub Actions/GitLab CI/Jenkins, image build, deploy flow, environment separation
- reliability: health checks, graceful shutdown, retry, timeout, rollback, autoscaling evidence
- observability: Prometheus, Grafana, logs, tracing, metrics endpoints, alert rules
- service operations: service discovery, gateway/ingress, config management, deployment documentation

Common evidence:
- Dockerfile, docker-compose.yml, k8s manifests, Helm charts, ingress config
- CI workflow files, image tags, deploy scripts, Makefile
- Prometheus/Grafana config, metrics endpoints, log/tracing middleware
- readiness/liveness probes, resource requests/limits, HPA

Stack shape:
- Go service + Docker/Kubernetes + CI/CD + observability/reliability

Resume emphasis:
- show how cloud-native work improves deployment, operation, reliability, or team delivery
- prefer "设计服务容器化与部署配置" over "使用 Docker/K8s"
- if only local Docker exists, phrase as local environment or delivery support, not production operations

## Frontend

Prioritize:
- page and component structure
- state management and routing
- form, permission, dashboard, chart, visualization
- API integration and error/loading states
- build tooling, TypeScript, performance, reusable hooks

Common evidence:
- components, pages, views, router, store, hooks
- Vite, Webpack, React, Vue, Next.js, TypeScript
- charting code, permission routes, reusable components

Stack shape:
- framework + language + state/router + UI/visualization/tooling

## Full-Stack

Prioritize:
- end-to-end user flow
- frontend-to-backend API chain
- auth, database, business loop closure
- deployment and environment configuration

Common evidence:
- separate frontend/backend directories
- API calls matched to backend routes
- database schema plus UI flows
- deployment files

Stack shape:
- frontend framework + backend framework + database + auth/deployment

## AI, LLM, Agent

Prioritize:
- model integration and inference service
- prompt organization and context management
- RAG, vector retrieval, embeddings, reranking
- tool calling, function calling, workflow orchestration
- agent memory, tracing, evaluation, safety, fallback

Common evidence:
- LangChain, LangGraph, LlamaIndex, OpenAI/Anthropic SDK
- retriever, embedding, vector store, eval, trace, tool, agent, workflow
- FastAPI or other service layer around model calls

Stack shape:
- capability + orchestration + service + retrieval/storage + model SDK

Important:
- Do not call an API wrapper "self-developed model".
- Do not over-package an engineering demo as an AI product unless product evidence exists.

## AI Application Backend

Prioritize:
- backend integration around model calls: request validation, auth, streaming, timeout, retry, fallback, logging
- RAG flow: document parsing, chunking, embedding, vector search, reranking, context assembly, citation/grounding
- agent/tool flow: tool schema, function calling, workflow orchestration, memory, execution logs
- evaluation and safety: test sets, answer quality checks, hallucination control, guardrails, human feedback
- product flow: user scenario, feature boundary, acceptance criteria, failure handling, cost/latency awareness

Common evidence:
- retriever, embedding, vector store, prompt, agent, tool, workflow, eval, trace, fallback, guardrail, model client
- OpenAI/Anthropic SDK, LangChain, LangGraph, LlamaIndex, Milvus, Qdrant, pgvector, Elasticsearch
- API/service layer around AI workflow, streaming response code, execution logs

Stack shape:
- Go/backend service + LLM SDK + RAG/agent/tool workflow + storage/retrieval + evaluation/tracing

Resume emphasis:
- write how AI capability fits a backend/product workflow
- name RAG, tool calling, vector retrieval, or agent orchestration only when supported
- if evidence is only a prompt and API call, write "接入模型能力" or "封装 AI 调用链路", not AI infrastructure

## AI Infra Adjacent Backend

Use this only when there is infrastructure-like evidence, not merely AI feature usage.

Prioritize:
- model gateway, multi-provider routing, rate limiting, quota, cost control, retry/fallback
- trace/log collection for model calls, prompt/version management, evaluation pipelines
- vector database management, indexing pipeline, ingestion scheduling, retrieval quality monitoring
- batch inference, async jobs, queue-backed processing, service-level reliability

Common evidence:
- gateway/proxy, provider registry, quota/rate-limit code, queue workers
- eval datasets/scripts, tracing spans, prompt version storage, metrics dashboards
- ingestion pipeline, vector index config, scheduled refresh jobs

Stack shape:
- backend platform service + model/retrieval gateway + reliability/evaluation/observability

## Data Engineering and Analysis

Prioritize:
- ETL/ELT pipeline, cleaning, transformation
- SQL, warehouse modeling, metric definitions
- scheduling, batch jobs, data quality
- dashboards, visualization, business conclusions

Common evidence:
- Airflow, dbt, Spark, Flink, Hive
- SQL scripts, notebooks, pandas, visualization code
- DAGs, schemas, metric docs

## Testing and QA

Prioritize:
- automated tests, unit/integration/e2e/API tests
- regression process, test data, mocks
- defect tracking and reproduction
- CI testing integration and coverage

Common evidence:
- tests, e2e, mock, fixtures
- pytest, JUnit, Jest, Playwright, Cypress
- CI workflow test steps

## DevOps, SRE, Cloud Native

Prioritize:
- Docker, Kubernetes, Helm, Terraform
- CI/CD, release pipeline, environment config
- monitoring, logging, alerting
- reliability, rollback, service recovery

Common evidence:
- Dockerfile, compose, k8s, helm, terraform
- GitHub Actions, GitLab CI, Jenkins
- Prometheus, Grafana, ELK, Nginx

## Product, Technical Product, AI Product

Prioritize:
- requirement breakdown, user scenario, PRD, prototype
- feature structure, user flow, acceptance criteria
- data feedback loop, evaluation, iteration
- cross-role collaboration and delivery tracking

Common evidence:
- PRD, flowchart, roadmap, research notes, metrics docs
- product-facing README, user flow docs, evaluation docs
- fallback, permission, explainability, feedback mechanisms

Important:
- Do not infer product-management responsibility from code structure alone.
- For AI product roles, explain how AI capability serves user value, not only which framework was used.
