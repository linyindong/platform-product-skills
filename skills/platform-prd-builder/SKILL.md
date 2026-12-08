---
name: platform-prd-builder
description: Build or improve professional PRDs, BRDs, requirement sections, and product decision artifacts from rough Chinese/English notes, prototypes, historical PRDs, meeting notes, or early ideas. Use when the user is ready to write, rewrite, translate, structure, enrich, or polish requirement content, especially for platform capability, workflow, configuration, governance, cross-system, or fintech product work. Invoked internally by platform-product-orchestrator, or directly when the user names this skill; for a natural-language request that does not name a skill, platform-product-orchestrator is the entry point.
---

# Platform PRD Builder

Convert rough input into structured, implementation-ready product requirements. Do not merely translate or reformat — understand, reorganize, enrich missing explanation without inventing business decisions, and preserve precise scope.

## Operating Modes

Choose the lightest mode that satisfies the request:

- **Full PRD build**: complete PRD for a complex, 0-to-1, or cross-system requirement.
- **Lean / Section build**: short feature PRD or only requested sections (scope, flow, API/data changes, rollout). For incremental enhancements hanging off an existing parent PRD, include a `Source in Original PRD` anchor (parent doc, exact section, and brief excerpt of the current rule) when available.
- **Rewrite / polish**: improve structure, clarity, or wording without changing product decisions.
- **Input normalization**: convert scattered notes into confirmed decisions, assumptions, missing decisions, and engineering-readable language before drafting.
- **Direction alignment draft**: lightweight concept/alignment draft before expanding into a full PRD.

## When NOT to Use

- Business problem or target user is still contested -> `platform-product-guide`.
- Main question is "should we build this now?" -> `platform-scope-checker`.
- User wants review feedback on an existing PRD -> `platform-prd-reviewer`.
- User wants product-lens review of an engineering RFC -> `platform-rfc-reviewer`.

## First Move & Two-Phase Delivery

Identify: business scenario, platform capability, involved systems, current-phase scope/exclusions, and the smallest sufficient artifact type (short feature PRD, full PRD, 0-to-1 platform PRD, one-page BRD, API/field change note, config UI PRD, migration PRD, formula/rule PRD, External Partner Onboarding & Pilot PRD, Operational / Incident Fallback SOP, Data / Report / Handoff Request, or section rewrite).

- **Build challenge gate**: before drafting a heavy build, briefly check if reuse, configuration, narrower scope, temporary manual ops, or a compatibility placeholder solves the goal. If build risk is high and unsettled, route to `platform-scope-checker`.
- **Two-phase delivery** for ambiguous, 0-to-1, or large cross-system work: produce a **Direction Alignment Draft** (problem, users/ops, capability, scope boundary, core flow, ownership, assumptions, open decisions) before expanding into the detailed PRD.
- **Flow-first**: run `platform-flow-modeler` before writing Overall Flow, Flow Details, Scenarios, State Transition, or Operations whenever 3+ systems, lifecycle changes, callbacks/retries/timeouts, rollback/cancel/resubmit, reconciliation, settlement, migration, or manual fallback are involved.

## PM Input Normalizer

When input is vague or non-technical, normalize it before drafting without forcing technical jargon on the user:

```md
Known Decisions: ...
Missing Decisions: ...
Engineering-Relevant Translation:
- "Need approval record" -> audit log fields, write timing, query access, retention.
- "Notify another system" -> callback timing, retry, timeout, failure handling, status consistency.
```

Ask **business-language questions**, not technical-label questions:
- Instead of "idempotency key?" -> "If the same request is submitted twice, should it create a new record, reject, or return the existing one?"
- Instead of "callback retry strategy?" -> "If the receiving system cannot be notified, what should users see, who fixes it, and how long can it stay unresolved?"
- Instead of "source of truth?" -> "If two systems show different statuses, which one should be trusted?"
- Instead of "compatibility strategy?" -> "Will existing records or in-flight processes be affected after launch?"
- Instead of "state machine?" -> "What statuses can this request have from start to finish, and what actions are allowed in each?"

## Assumption & Evidence Ledger

Never silently turn assumptions into requirements. When inferring from rough notes, surface:

```md
Assumptions: A1 ...
Evidence / Source: E1 (user note / prototype / prior PRD / meeting note)
Needs Confirmation: C1 ... (keep unresolved items in Open Questions with owner/dependency)
```

## Artifact Templates & Structure

Do not force one heavy template onto every task. Load `references/prd-output-contract.md` for the exact section checklists of:
- **Full PRD** (12 sections: Background, Goal, Scope, Actors/Systems, Overall Flow, Flow Details, Requirements by System, API/Data Changes, Scenarios & Edge Cases, Rollout/Operations, Open Questions, Dependencies/Risks)
- **Short Feature PRD**
- **0-to-1 Platform PRD** (adds platform principles, config vs runtime objects, ownership/source-of-truth matrix, lifecycle/state machine, snapshot/versioning, callback/retry/idempotency semantics, audit, isolation, workspace model)
- **Migration PRD** · **Configuration UI PRD** · **API / Data Change Note** · **Formula / Rule Logic PRD**
- **External Partner Onboarding & Pilot PRD** · **Operational / Incident Fallback SOP** · **Data / Report / Handoff Request**

## Scenarios & Acceptance Criteria

Make every `Then` clause testable (final status, user/ops-visible result, downstream sync, audit record):

```md
**Scenario: [name]**
- Given: [system state, actor, data, configuration]
- When: [trigger action]
- Then: [final status, user/ops outcome, downstream sync, audit record]
```

Cover relevant cases: happy path, validation failure, downstream/callback failure, concurrent/duplicate submission, terminal-state/mid-flow cancel transitions, rollback/reversal, manual fallback, and permission/source-system boundary. For large matrices, use a compact table: `Scenario | Precondition | Trigger | Final Status | User/Ops Result | Downstream | Audit`.

## API / Data & Cross-System Rules

- **API/Data tables**: `Field | Type | Mandatory | Validation / Value | Description | Example | Change Type | Owner / Consumer`.
- **Cross-system modeling**: separate creation/query/callback/update/settlement/reconciliation flows; mark persistence points and status changes; separate configuration-time vs runtime fields and snapshot vs dynamically resolved fields; watch singular/plural naming (`portalCode` vs `portalCodes`).
- **Scope discipline**: always separate `In Scope`, `Out of Scope`, `Not Supported in This Phase`, and `Future Iteration`. Never leak future-phase behavior into current-phase requirements.

## Writing Guardrails

- Produce an artifact, not just advice (if unsafe to draft, output the missing-decision ledger + next action).
- Use numbered hierarchy and tables for reviewability; separate requirements by system when multiple systems change.
- Preserve mixed terminology matching real system artifacts; follow provided prototypes/parent PRDs when instructed.
- Treat historical PRDs as reference unless asked to rewrite; never inject unrelated project context.
- Do not output code or prescribe DB/queue/scheduler implementation in a PRD; keep product semantics clear and mark implementation specifics as RFC follow-up.

## Output Contract

1. Brief note on selected artifact type (when useful)
2. Drafted PRD or requested section
3. Assumptions and open decisions (if any)
4. Suggested next step (`platform-prd-reviewer`, `platform-scope-checker`, RFC follow-up, or stakeholder confirmation)

## Quality Checklist

- [ ] Explains what to build and why; sized proportionally to the task.
- [ ] Scope is explicit (`In Scope` / `Out of Scope` / `Not Supported` / `Future Iteration`).
- [ ] Cross-system ownership, source of truth, and testable acceptance criteria are visible.
- [ ] Assumptions are separated from confirmed decisions; RFC-level implementation is not over-prescribed.
- [ ] Next review or handoff route is explicit.

## References

- `references/prd-output-contract.md`: detailed per-artifact templates (Full, Short, 0-to-1, Migration, Config UI, API/Data Change Note) and final quality gate.
