---
name: go-backend-resume-coach
description: Use when the user asks for Go backend autumn recruiting resume help, 简历优化, 简历修改, 简历润色, 项目包装, 岗位匹配, JD tailoring, internship/work bullets, tech-stack extraction, resume-wide interview questions, 面试题, 八股, CV/resume review, resume polish, or code-evidence review for resume claims involving repositories, cloud-native work, AI/LLM projects, 秋招, 校招, 简历, or 面试追问.
---

# Go Backend Resume Coach

## Overview

This skill turns projects, code repositories, internships, and work descriptions into credible resume highlights for major tech hiring contexts.

Default user profile: a Go backend autumn recruiting candidate. If the user does not provide a target role, assume Go backend development for campus recruiting. Treat cloud-native and AI/LLM evidence as differentiating signals when the code or experience supports them.

It has three primary modes plus one combined orchestration path:
- Extract mode: build a reusable resume asset library from raw project or experience evidence.
- Tailor mode: select, reorder, and rewrite existing assets for a target role or specific job description.
- Resume Interview mode: read a resume or resume draft as an interviewer would and generate likely follow-up questions across all resume sections.
- Combined mode: run Extract and Tailor together when raw evidence and a target role or JD arrive in one request.

If the user provides both raw evidence and a target role or JD, run Extract first, then Tailor.
If the user provides a resume and asks what interviewers may ask, run Resume Interview mode. If the resume is also being rewritten, run Extract or Tailor first, then Resume Interview.
The shared artifact across Extract and Tailor modes is a resume asset library: structured, evidence-backed highlights that can be reused across different applications. Resume Interview mode generates questions only from final visible resume claims. Use the asset library, repository evidence, documents, or JD only to judge risk, prepare answers, and suggest proof.

## Core Principle

Do not treat resume writing as decoration. Treat every resume bullet as a claim that must be supported by:
- what the project or workplace actually contains
- what the user personally did
- what the target role or JD values
- what the user can defend in an interview

Never invent technologies, ownership, business impact, metrics, scale, awards, or production usage.

Appropriate packaging is allowed. It means making supported work more selective, precise, role-relevant, and interview-worthy. It does not mean creating facts. Strengthen wording by surfacing engineering decisions, constraints, modules, and defensible outcomes already present in code, documents, or the user's description.

## Mode Selection

Use Extract mode when the user asks:
- what can be written from a project, repository, internship, or work experience
- to convert code directories or project notes into resume bullets
- to identify highlights, weak points, interview talking points, or safe wording
- to package Go backend, cloud-native, or AI/LLM projects for autumn recruiting

Use Tailor mode when the user asks:
- to customize a resume for a target role, company, or JD
- to decide which projects or bullets should be emphasized, rewritten, or removed
- to improve keyword match and role fit for a specific application

Use Resume Interview mode when the user asks:
- what interviewers may ask based on a resume, resume draft, or resume bullet list
- to prepare interview questions, mock interview prompts, follow-up questions, or defense material
- to identify risky resume claims, weak wording, suspicious timelines, skill-stack questions, or likely deep dives
- to prepare beyond personal projects, including internships, education, courses, awards, open source, skills, research, certifications, and JD mismatch

Use Combined mode when the user provides a repository or experience plus a target role/JD in one request.

If the user asks for Tailor mode but only provides raw project or experience evidence, run Extract internally first. If the user asks for Tailor mode without a target role or JD, default to Go backend autumn recruiting. Ask for a target only when the user's context conflicts with that default or rewriting would be unsafe without it.

## Input Handling

Prefer working with the available evidence instead of blocking. Ask a concise follow-up only when the missing input would make the task unsafe or impossible.

Useful inputs:
- repository path or current project directory
- project name, internship/work description, role, time period, and target role
- user's personal contribution depth: owned, implemented, participated, assisted, observed
- measurable facts: counts, latency, coverage, user scale, release cycle, defect count, conversion, revenue, or efficiency
- target role direction or full JD
- current resume text, if tailoring an existing resume
- full resume text, PDF-extracted resume text, or section-level resume snippets when generating interview questions
- internship or work artifacts: weekly reports, project docs, API docs, PRD, test reports, issue notes, onboarding notes, design notes
- Go backend artifacts: `go.mod`, `cmd`, `internal`, `pkg`, handlers, services, repositories, models, migrations, tests, Docker, CI, Kubernetes, Helm, monitoring config
- AI artifacts: RAG, embedding, vector database, model SDK, prompt files, agent workflow, tool calling, evaluation, tracing, fallback, safety notes

If metrics are missing, do not create them. Instead, provide a "metrics to verify or add" list.
If contribution depth is missing, do not write the claim as the user's direct resume achievement. Ask for confirmation or keep it as project-capability analysis using wording such as "项目包含", "仓库体现", or "待确认个人参与".

## Evidence Workflow

1. Identify mode: Extract, Tailor, Resume Interview, or Combined. For Resume Interview mode, parse the final visible resume sections before using any repository, asset-library, or JD context.
2. If repository evidence exists, inspect high-signal files before writing:
   - README, docs, architecture notes, API docs
   - package manifests, dependency files, config files
   - routing, controller, service, model, schema, migration, test, CI, Docker, deployment files
   - core modules implied by names such as api, service, auth, workflow, agent, retriever, pipeline, scheduler, test
   - Go backend paths such as `go.mod`, `cmd`, `internal`, `pkg`, handler, controller, service, repository, dao, model, middleware, config, migration, test
   - cloud-native paths such as Dockerfile, docker-compose, Kubernetes manifests, Helm charts, ingress, service config, CI/CD workflows, Prometheus/Grafana/logging config
   - AI/LLM paths such as retriever, embedding, vector store, prompt, agent, tool, workflow, eval, trace, fallback, guardrail, model client
3. Ignore low-value noise:
   - node_modules, dist, build, target, coverage, caches, generated files, lockfile-only noise, large static assets, vendor code
4. Extract user contribution evidence from the user's description.
5. Build reusable resume asset records:
   - asset title
   - capability tags
   - evidence source
   - personal contribution depth
   - suggested resume wording
   - interview expansion
   - risk or missing proof
6. Build a claim matrix:
   - project capability
   - personal contribution
   - evidence source
   - target-role value
   - claim strength: strong, medium, weak, unsafe
7. If a resume or resume draft exists, build an interviewer-question map:
   - claim source: project, internship, skills, education, awards, open source, research, certification, timeline, or JD match
   - why an interviewer would ask
   - likely first question
   - deep follow-up
   - pressure question
   - foundational topic linked to the claim
   - answer preparation points
   - evidence or wording risk
8. Score each candidate highlight using the major-tech lens:
   - role fit
   - technical depth
   - complexity
   - outcome value
   - personal contribution
   - interview defensibility
9. Write only the strongest safe claims. Weaken or omit unsupported claims.

See [references/claim_safety.md](references/claim_safety.md) for evidence levels, participation levels, and safe verbs.

## Role and JD Matching

When a target role is provided, map the evidence to role-specific capability signals. When a concrete JD is provided, the JD overrides generic role rules.

Use [references/role_mapping.md](references/role_mapping.md) when deciding which project signals matter most for Go backend autumn recruiting, cloud-native backend, AI application backend, AI infra adjacent backend, backend, frontend, full-stack, AI/LLM/agent, data, testing, DevOps, product, or other roles.

Use [references/jd_tailoring.md](references/jd_tailoring.md) when a specific JD is provided.

Use [references/interview_questions.md](references/interview_questions.md) when generating interview questions, interviewer follow-ups, mock interview prompts, or resume defense material from a resume.

## Writing Rules

Default to Chinese output unless the user asks for English or bilingual output.

A resume bullet should show:
- action
- object or module
- method, technology, or decision
- complexity, result, or value
- safe ownership wording

Prefer:
- "参与实现", "负责实现", "设计并实现", "协助优化", "基于 X 构建"
- concrete modules, flows, constraints, and outcomes
- conservative phrasing when evidence is incomplete

Avoid:
- empty phrasing such as "熟悉", "了解", "负责相关工作"
- overbroad claims such as "搭建完整平台", "主导架构设计", "生产级系统" without evidence
- unsupported metrics or fake scale
- claiming self-developed model capability when the project only calls a third-party model API
- claiming production-grade Kubernetes, platform engineering, observability, or SRE ownership when evidence only shows local demo or deployment learning
- listing every technology instead of the role-relevant stack

See [references/resume_bullet_rules.md](references/resume_bullet_rules.md) for bullet structure, scoring, and examples.

## Recruiting Strategy

For Go backend autumn recruiting, optimize the resume for three layers:
- Baseline backend competence: API design, service layering, database, cache, auth, tests, logging, error handling, concurrency, deployment basics.
- Differentiation: cloud-native delivery, Kubernetes, CI/CD, observability, service reliability, or AI application backend.
- Interview defense: every strong bullet should imply a concrete follow-up story the user can explain with code, tradeoffs, bugs, metrics to verify, or deployment constraints.
- Resume-wide preparation: interviewers may ask about any resume section, not only personal projects. Prepare questions from internships, skills, education, courses, awards, open source, certifications, timelines, and JD mismatches.

Project ordering:
- Put the project with the strongest intersection of Go backend depth, cloud-native evidence, AI evidence, and personal contribution first.
- Put cloud-native projects ahead of ordinary CRUD projects when they prove deployment, reliability, observability, or service operations.
- Put AI projects ahead only when they show backend integration depth, RAG/agent/tool workflow, evaluation, fallback, or product flow. If the AI evidence is shallow, keep it as a secondary differentiator.

## Output Contracts

### Extract Mode Output

```markdown
## 经历定位
[这段项目/经历最适合定位为 ...]

## 证据摘要
- 代码/项目证据：
- 用户贡献证据：
- 可量化证据：
- 证据不足点：

## 亮点候选池
### 强亮点
- ...

### 中亮点
- ...

### 不建议写
- ...

## 简历资产库
### 资产 1：[能力/模块名]
- 能力标签：
- 证据来源：
- 个人贡献：
- 可写强度：
- 简历表达：
- 面试展开：
- 风险/缺口：

## 简历要点
项目/经历名：
项目技术栈：...
个人可防守技术栈：...
简历定位：
简历 Bullet：
- ...

## 面试展开点
- ...

## 面试官可能追问
- ...

## 可补充指标
- ...

## 风险与补充信息
- ...
```

### Tailor Mode Output

```markdown
## JD/岗位拆解
- 核心职责：
- 高频关键词：
- 隐含能力：
- 加分项：

## 匹配度判断
- 高匹配经历：
- 中匹配经历：
- 不建议重点展示：

## 专属简历版本
简历策略：
- 经历排序：
- 关键词强化：

项目/经历名：
项目技术栈：...
个人可防守技术栈：...
简历定位：
简历 Bullet：
- ...

## 修改说明
- ...

## 面试准备与风险
- ...
```

### Resume Interview Mode Output

```markdown
## 面试官第一眼关注点
- 最可能被优先追问：
- 看起来强但需要防守的表述：
- 可能被忽略或需要前置强调的经历：

## 简历风险扫描
- 强表述风险：
- 证据不足风险：
- 时间线/经历排序风险：
- JD 不匹配风险：

## 按简历模块的追问清单
### 实习/工作经历
- 可见来源：
- 优先级：
- 问题：
- 为什么会问：
- 回答方向：
- 准备证据：
- 弱回答风险：

### 个人项目/课程项目/开源
- 可见来源：
- 优先级：
- 问题：
- 为什么会问：
- 回答方向：
- 准备证据：
- 弱回答风险：

### 技能栈
- 可见来源：
- 优先级：
- 问题：
- 为什么会问：
- 回答方向：
- 准备证据：
- 弱回答风险：

### 教育/课程/竞赛/证书/其他
- 可见来源：
- 优先级：
- 问题：
- 为什么会问：
- 回答方向：
- 准备证据：
- 弱回答风险：

### 时间线/岗位匹配/JD 差距
- 可见来源：
- 优先级：
- 问题：
- 为什么会问：
- 回答方向：
- 准备证据：
- 弱回答风险：

## 高频必准备问题
- 可见来源：
- 优先级：
- 问题：
- 为什么会问：
- 回答方向：
- 准备证据：
- 弱回答风险：

## 深挖与压力追问
- 可见来源：
- 优先级：
- 问题：
- 为什么会问：
- 回答方向：
- 准备证据：
- 弱回答风险：

## 八股/基础关联题
- 可见来源：
- 优先级：
- 问题：
- 为什么会问：
- 回答方向：
- 准备证据：
- 弱回答风险：

## 建议降级或补强的简历项
- ...
```

### Combined Mode Output

Run Extract internally, then output the tailored resume version plus a concise evidence and risk summary. If the user asks for interview preparation, also run Resume Interview mode after the final resume version. Do not output many alternate versions unless the user asks for them. For the user's own Go backend autumn recruiting workflow, include one best-fit application version plus optional conservative/strong wording only for claims where packaging strength is a real decision.

## References

- Read [references/claim_safety.md](references/claim_safety.md) when deciding whether a claim is safe and which verb to use.
- Read [references/role_mapping.md](references/role_mapping.md) when matching evidence to target roles.
- Read [references/resume_bullet_rules.md](references/resume_bullet_rules.md) when writing final bullets or evaluating bullet quality.
- Read [references/jd_tailoring.md](references/jd_tailoring.md) when tailoring for a specific JD.
- Read [references/interview_questions.md](references/interview_questions.md) when generating resume-wide interview questions or follow-up preparation.
- Read [references/examples.md](references/examples.md) when concrete examples are needed.
