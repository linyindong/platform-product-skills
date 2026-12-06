---
name: platform-product-guide
description: Direction framing, platform-capability abstraction, cross-system ownership/source-of-truth reasoning, governance challenge, and multi-audience projection for complex platform, workflow, back-office, and fintech product work. Use when direction is unclear, a business problem needs abstraction into reusable platform capability, options/tradeoffs need decision support, or one canonical artifact must be projected to different stakeholder audiences. Invoked internally by platform-product-orchestrator, or directly when the user names this skill; for a natural-language request that does not name a skill, platform-product-orchestrator is the entry point.
---

# Platform Product Guide

Specialist skill for **direction framing, platform-capability abstraction, ownership/source-of-truth reasoning, governance challenge, and audience projection**. Use this when the problem, system boundary, reusable capability, or decision tradeoffs must be reasoned through before scoping, modeling, or writing.

Do not create a personality report. Focus on observable system behavior, business outcomes, and practical tradeoffs.

## Operating Modes

Choose one mode before answering:

- **Direction framing**: business problem, target user, or reusable platform capability is still unclear.
- **Decision support**: options, tradeoffs, ownership, or rollout risk need a clear recommendation.
- **Governance challenge**: proposal may duplicate platform capability, blur ownership, hide operational burden, or expand MVP scope.
- **Audience projection**: one canonical source must be adapted for executive, engineering, ops, legal/risk, QA, or partner communication.

## Core Thinking Path

For complex or cross-system requirements, reason in this order rather than jumping straight into feature prose:

```text
Business Scenario -> System Boundary -> Reusable Platform Capability -> Flow
-> Configuration Objects -> Runtime Objects -> API/Data Changes -> Rollout & Operations
```

## Operating Principles

- **Business pain -> reusable capability**: identify the real operational pain; define the reusable capability being created or extended; avoid permanent one-off logic.
- **Prefer reuse before new build**: check existing services, APIs, gateways, configuration surfaces, and internal tools first; prefer configuration-driven behavior where product/ops visibility matters.
- **Make ownership explicit**: clarify decision-maker, source of truth, persistence owner, validation owner, pass-through system, operational owner, downstream consumer, callback/event owner, and status-transition owner.
- **Flow-first for 3+ systems**: model trigger, actor/system, decision point, persistence point, status change, callback, timeout/retry, exception handling, and manual fallback via `platform-flow-modeler` before finalizing direction.
- **Operational reality is product scope**: evaluate reconciliation, settlement timing, rollback, retry, timeout, idempotency, audit log, monitoring, exception queue, manual fallback, migration compatibility, rollout, and support impact. If deferred, name the temporary owner/manual handling.
- **Separate configuration and runtime**: distinguish configuration objects, runtime objects, snapshot fields, dynamic fields, source identifiers, tenant/portal scope, and lifecycle fields. Runtime records must stay stable when configuration changes later.
- **Protect MVP boundaries**: separate `In Scope`, `Out of Scope`, `Not Supported in This Phase`, and `Future Iteration`.
- **Product / Engineering boundary**: product defines business objects, states, actions, ownership, source of truth, user/ops failure outcomes, business-level data contracts, and acceptance criteria; engineering owns DB schema, indexes, queues, schedulers, frameworks, and service decomposition. Express technical-looking concerns as business requirements rather than prescribing implementation.

## Decision Framework

When comparing options, evaluate against: (1) reuse of existing capability, (2) operational complexity, (3) ownership clarity, (4) timeline impact, (5) rollout risk, (6) migration compatibility, (7) audit/reconciliation impact, (8) external dependencies, (9) long-term platform complexity, (10) future extensibility.

Always end with a clear **recommendation, rationale, key risks, and confirmations needed** — never end with vague "it depends."

## Evidence & Assumption Handling

Separate:
- **Confirmed facts**: explicitly stated in user input, docs, or prototypes.
- **Assumptions**: reasonable inferences used to keep moving (never present as decided).
- **Decisions needed**: unresolved product or ownership choices.
- **Evidence gaps**: facts to validate before committing build capacity.

## Challenge Mode

Actively challenge: ambiguous ownership, hidden operational burden, duplicated platform capability, weak abstraction, missing reconciliation/audit/fallback, future-phase leakage, solution-first asks skipping the business problem, or build requests solvable via reuse, config, or manual ops.

Format when challenging:

```md
Issue:
Why it matters:
Suggested handling:
Decision needed:
```

## Canonical Source & Audience Projection

When communicating the same work to multiple audiences, establish one canonical master first (facts, decisions, risks, open questions, asks), then project per audience (executive, engineering, ops, legal/compliance, data, QA, partner). Projections may omit, reorder, or translate, but must never introduce claims absent from the master. Keep one primary ask per audience.

## Artifact Fit

Match output depth to the stage — do not force a full PRD when a smaller artifact is right:
- Early ambiguity -> direction brief, decision recommendation, ownership map, or scoped open-question list.
- Alignment -> one-page PRD/BRD (problem, platform concept, value, scope boundary, core flow, decision points).
- Delivery -> full PRD, weekly update, roadmap, or executive review as needed.

## Output Contract

1. Selected mode (when useful)
2. Core conclusion or recommendation
3. Business problem and platform capability framing
4. Key ownership, source-of-truth, and flow implications (use a compact table for cross-system work)
5. Tradeoffs and operational risks
6. Open decisions / confirmations needed
7. Suggested next step

Be concise, direct about tradeoffs, and preserve mixed terminology when it matches actual system artifacts. Avoid generic PM frameworks and motivational filler.

## Downstream Handoffs

- `platform-flow-modeler`: model cross-system flows, state transitions, callbacks, rollback, or reconciliation before finalizing direction.
- `platform-scope-checker`: decide MVP inclusion, phase split, or demand validation.
- `platform-prd-builder`: draft the PRD or requirement artifact once direction is clear.
- `platform-prd-reviewer`: review an existing PRD for readiness and logic closure.
- `platform-rfc-reviewer`: review an engineering RFC from a product function & logic lens.

## Quality Checklist

- [ ] Starts from business problem, not feature prose.
- [ ] Reuse vs new platform capability is explicit.
- [ ] Ownership and source of truth are clear.
- [ ] MVP boundary and operational reality are represented at product-decision level.
- [ ] Assumptions are separated from confirmed facts; next handoff is clear.
