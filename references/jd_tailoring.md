# JD Tailoring

Use this reference when the user provides a target role, company direction, or concrete job description.

## JD Parsing

Extract:
- target title and seniority
- core responsibilities
- required technologies
- repeated keywords
- domain context
- delivery expectations
- collaboration expectations
- hidden evaluation signals
- AI-related expectations, even when phrased as application experience, tooling familiarity, intelligent features, productivity tools, RAG, agent, LLM, or model API integration
- cloud-native expectations such as Docker, Kubernetes, CI/CD, observability, deployment, reliability, or microservices

Repeated responsibilities and repeated technologies are the strongest signals.

For Go backend autumn recruiting, treat AI and cloud-native signals as differentiators when the user's evidence supports them. Do not let JD keywords cause unsupported claims.

## Matching Process

1. Convert JD requirements into capability tags.
2. If the user provides raw experience instead of resume assets, first extract evidence-backed assets from that raw input.
3. Map user's resume assets to JD capability tags.
4. Rank assets by:
   - direct match to required skills
   - strength of evidence
   - personal contribution
   - result or deliverable
   - interview defensibility
   - differentiation for the current market: Go backend depth first, then cloud-native or AI application evidence when supported
5. Rewrite only matching assets. Do not invent new experiences from the JD.
6. Reorder sections and bullets so the highest-match evidence appears first.

## Tailoring Rules

Do:
- mirror the JD's important nouns and verbs when truthful
- move the most relevant project or experience forward
- replace generic stack lists with target-relevant stack items
- highlight constraints that the JD values, such as stability, scale, latency, quality, data accuracy, user scenario, or cross-team delivery
- when a full resume is provided, adjust section order and bullet order, not only individual wording
- if the JD values AI, surface supported RAG, agent, tool calling, model integration, prompt, retrieval, evaluation, tracing, or fallback evidence
- if the JD values cloud-native, surface supported Docker, Kubernetes, CI/CD, observability, deployment, and reliability evidence

Do not:
- add required technologies that are not evidenced
- turn a course project into production experience
- claim ownership that the user did not state
- overfit wording so every bullet sounds copied from the JD
- delete a truthful but important experience only because it does not match one keyword; down-rank it instead
- turn LLM API usage into model training, self-developed algorithm, or AI infrastructure ownership
- turn local deployment files into production cluster operation

## Output

Include:
- JD/role breakdown
- matching map
- final tailored resume bullets
- section-level ordering advice when a full resume is provided
- what changed and why
- interview risk and missing evidence
- when the user asks for interview preparation, resume-wide likely interviewer questions after tailoring

If the user's current assets are weak for the JD, say so directly and suggest:
- which project to emphasize less
- what evidence to collect
- what learning or side project would close the gap
- which adjacent roles may fit better

## Interview Preparation After Tailoring

After producing a JD-tailored resume, predict questions from the final visible resume, not from hidden repository details.

Prioritize:
- claims that match repeated JD keywords
- claims that sound stronger after tailoring
- skills listed for the JD but weakly evidenced in bullets
- projects or internships moved upward in the resume
- AI/cloud-native claims that may be tested for depth

If a JD keyword is important but the user's evidence is weak, output it as a likely risk question instead of silently overfitting the resume.
