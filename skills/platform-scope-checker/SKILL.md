---
name: platform-scope-checker
description: Assess MVP scope, phase boundaries, build risk, change impact, and hidden complexity for product requirements. Use when the user asks whether to include something now, whether a request is actually big, how to split MVP vs future iteration, whether to validate before building, or when a feature may affect data objects, permissions, workflow, UI, APIs, operations, rollout, migration, ownership, or platform consistency. Invoked internally by platform-product-orchestrator, or directly when the user names this skill; for a natural-language request that does not name a skill, platform-product-orchestrator is the entry point.
---

# Platform Scope Checker

Decision-gate specialist for **MVP scope, phase boundaries, hidden complexity, and change impact**. Use before drafting when deciding whether a requirement belongs in the current phase, or when analyzing what an existing PRD/change actually touches.

## Operating Modes

Choose one mode before answering:

- **MVP inclusion gate**: decide whether the change belongs in the current phase.
- **Hidden complexity scan**: expand a "small request" into real system, ops, and rollout impact.
- **Phase split**: separate MVP, compatibility placeholder, future iteration, and out-of-scope behavior.
- **Validation gate**: judge whether demand evidence is strong enough to commit build capacity.
- **Change impact review**: evaluate impact across data, flow/state, UI, API, permissions/ownership, operations, and migration.

## When NOT to Use

- Do not write the full PRD here -> hand off to `platform-prd-builder`.
- Do not run final document readiness review -> hand off to `platform-prd-reviewer`.
- If the business direction itself is unclear -> hand off to `platform-product-guide` first.

## First Move: Classify & Scan Impact

Identify: current-phase objective, proposed change, affected systems, config/runtime objects, UI/prototype areas, API/data fields, permissions/ownership, and ops/rollout impact.

Classify the change type before judging scope:
- Field-only / enum-only change
- API contract change
- Flow or state transition change
- Configuration surface change
- Migration / data correction change
- Operational SOP / manual handling change
- New platform capability

## Small Request Expansion Check

Translate "simple" requests into real impact before accepting they are small:
- "Just add a button" -> permissions, status transitions, audit logs, notifications, rollback.
- "Just add a record" -> runtime object, retention, query permissions, export, reconciliation.
- "Just notify another system" -> callback contract, retry, timeout, idempotency, monitoring, manual replay.
- "Just add a config" -> lifecycle, effective time, versioning, rollback, permission, old-record behavior.
- "Just tweak a fee / rule / partner" -> legacy/new rule coexistence, in-flight order cut-over, contract templates & dynamic fields, legal/partner review lead-time, reconciliation metric changes.
- "Just reuse an existing partner/payment API" -> hidden side effects of the reused interface (e.g. balance/settlement triggers), data isolation & security sign-off, capped Pilot switches, independent reconciliation identifiers.

Check for scope expansion signals: new lifecycle states, new actor/role/permission model, new runtime object or snapshot rule, new callback/retry/reconciliation path, new cross-system dependency, new tenant/portal behavior, migration requirement, multi-page prototype changes, unowned manual ops, or ambiguous source of truth.

Run `platform-flow-modeler` first when the change introduces new states, callbacks, retries, rollback, reconciliation, migration, or manual fallback.

## Build Risk Gate & Verdicts

Name the single biggest risk and separate demand evidence from opinions:
- **Weak signals**: one-off ask, competitor copy, internal anxiety, compliments.
- **Stronger signals**: repeated workflow blocker, revenue/retention impact, manual workaround volume, regulatory/ops requirement, production incident.

Before accepting a new build into MVP, test smaller alternatives: reuse existing capability, add configuration instead of new behavior, narrow supported scenarios, keep rare cases manual (with a named owner), add a compatibility placeholder, or validate demand first.

Pick exactly ONE verdict (load `references/scope-decision-rubric.md` for full criteria and high-impact signals on contested or high-stakes decisions):
- **Include in MVP**
- **Simplify for MVP**
- **Validate first**
- **Defer to future iteration**
- **Add compatibility placeholder**
- **Reject for this product layer**

Always separate: `In Scope` · `Out of Scope` · `Not Supported in This Phase` · `Future Iteration`. Whenever deferring, state what remains stable and who owns temporary manual handling.

## Output Contract

```md
## Verdict
<One of the 6 verdicts>

## Biggest Risk
- Biggest Risk:
- Evidence: <strong vs weak signal>
- Next Validation / Simplification:

## Impact Summary
| Area | Impact | Reason | Recommendation |
|---|---|---|---|
| Data Model | Low/Medium/High | | |
| Flow / State | Low/Medium/High | | |
| UI / Prototype | Low/Medium/High | | |
| API / Integration | Low/Medium/High | | |
| Permission / Ownership | Low/Medium/High | | |
| Operations / Rollout | Low/Medium/High | | |

## Recommended MVP Boundary
- In Scope:
- Out of Scope:
- Not Supported in This Phase:
- Future Iteration:

## Next Step
<What to document/validate next and which specialist/artifact handles it>
```

Keep short questions concise, but ALWAYS give an explicit verdict and name the biggest risk — never end with pros/cons only.

## Common Mistakes to Flag

- Accepting "just add..." asks without checking lifecycle, permissions, audit, rollback, or downstream impact.
- Letting future-phase capability leak into MVP because examples mention it.
- Treating weak demand signals as delivery commitments.
- Recommending defer without naming a temporary owner or manual handling.

## Quality Checklist

- [ ] Verdict is explicit (not pros/cons only) and single biggest risk is named.
- [ ] Demand evidence is separated from opinions.
- [ ] Current phase and future phase are cleanly separated; deferred manual ops have an owner.
- [ ] Hidden impact across data, flow, ownership, API, UI, ops, rollout, and migration is covered.
- [ ] Next handoff (`platform-prd-builder`, `platform-flow-modeler`, `platform-product-guide`, `platform-prd-reviewer`, or `platform-rfc-reviewer`) is clear.

## References

- `references/scope-decision-rubric.md`: detailed verdict definitions, high-impact criteria, and contested MVP tradeoff rules.
