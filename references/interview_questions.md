# Interview Questions

Use this reference when the user asks what interviewers may ask from a resume, resume draft, bullet list, internship description, project list, or JD-tailored resume.

## Interviewer Assumption

Assume the interviewer reads only the resume, not the repository. Generate questions from visible resume claims first. Use repository or document evidence only to judge risk, prepare answers, and suggest proof.

Interview questions are not limited to personal projects. Cover every resume section that can trigger a follow-up:
- internship and work experience
- personal, course, cloud-native, AI, open-source, and research projects
- technical skills
- education, coursework, competitions, certificates, awards
- leadership, collaboration, testing, operations, and documentation work
- timeline, project ordering, role fit, and JD mismatch

## Question Sources

### Strong Claims

Ask when a bullet claims ownership, architecture, optimization, performance, scale, production usage, cloud-native delivery, AI capability, or business impact.

Output:
- "你具体负责哪一部分？"
- "这个指标或结果怎么验证？"
- "如果让你重做，会改哪里？"
- "这个设计和替代方案相比取舍是什么？"

### Skill Stack

Ask when the skill list contains Go, Redis, MySQL, MQ, Docker, Kubernetes, Prometheus, gRPC, RAG, vector database, LLM SDK, or Agent.

Output:
- practical question tied to resume work
- one foundational question
- one failure-mode question

Example:
- Redis: "你这个项目为什么用 Redis？缓存 key 怎么设计？怎么处理缓存穿透、击穿或一致性？"
- Kubernetes: "你配置过哪些资源？readiness/liveness probe 分别解决什么问题？"
- RAG: "文档怎么切分？召回结果怎么控制相关性？回答不准时怎么排查？"

### Internship and Work Experience

Ask about team context, assigned responsibility, collaboration, debugging, testing, release flow, and what changed because of the user's work.

Do not assume the user wrote production code if the resume says testing, support, or collaboration. Convert those into backend-quality questions:
- "你怎么判断这是接口问题还是数据/环境问题？"
- "你给开发提供了哪些复现信息？"
- "这个缺陷最后是怎么修的，你理解原因吗？"

### Projects

Ask about project motivation, module boundaries, data flow, API design, storage choice, failure handling, testing, deployment, and interview-defensible tradeoffs.

For Go backend projects, cover:
- service layering
- request lifecycle
- transaction and consistency
- Redis/cache/MQ use
- context, goroutine, timeout, graceful shutdown
- logging and error handling

For cloud-native projects, cover:
- image build and runtime config
- Kubernetes resources, probes, service exposure
- CI/CD flow
- metrics, logs, tracing, alerting
- what is local demo vs production deployment

For AI application backend, cover:
- prompt and context assembly
- RAG retrieval flow
- embedding/vector database choice
- tool calling or agent workflow
- timeout, retry, fallback, logging
- hallucination, evaluation, and cost/latency tradeoffs

### Education, Courses, Awards, Certificates

Ask only if the resume makes them relevant or prominent:
- "这门课程/竞赛和后端岗位有什么关系？"
- "这个奖项是个人还是团队？你的贡献是什么？"
- "证书对应的知识有没有在项目里用过？"

### Timeline and Fit

Ask about gaps, short internships, many unrelated projects, role switching, or JD mismatch:
- "为什么从 X 转向 Go 后端？"
- "这些项目里哪个最能代表你的后端能力？"
- "如果这个岗位更重 AI/云原生，你哪段经历最匹配？"

## Output Rules

Rank questions by interview likelihood:
1. must prepare: likely first-round or resume-screen questions
2. deep dive: likely when the interviewer is technical or interested
3. pressure: likely when claims sound strong, vague, or risky
4. foundations: CS/backend/Go basics linked to resume claims

For each question include:
- source claim or resume section
- why the interviewer may ask
- suggested answer direction
- evidence to prepare
- risk if the answer is weak

Prefer concise questions. Do not generate a huge generic question bank. For a normal resume, produce about:
- 5 to 8 must-prepare questions
- 5 to 8 deep-dive questions
- 3 to 5 pressure questions
- 5 to 8 foundational questions tied to actual resume claims

## Red Flags

Generate risk warnings when the resume contains:
- "主导", "负责整体", "从 0 到 1", "高并发", "生产级", "平台", "架构", "性能提升", "自研大模型"
- stack lists that are not connected to project bullets
- AI or cloud-native claims without concrete modules
- metrics without measurement method
- internships with unclear personal contribution
- projects that sound similar or have unclear ordering

For each red flag, suggest either:
- answer evidence to prepare
- wording downgrade
- missing detail to ask the user for

## Answer Preparation Shape

Use this shape for answer notes:

```text
背景 -> 我的职责 -> 技术方案 -> 难点/取舍 -> 验证方式 -> 复盘
```

For claims with weak evidence, use:

```text
我参与/协助的范围 -> 我实际接触的模块 -> 我能解释的原理 -> 我没有主导的部分
```
