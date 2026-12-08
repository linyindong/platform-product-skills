# PRD Output Contract

Load this reference when building a full PRD, complex platform PRD, migration PRD, configuration UI PRD, API/data change note, or when the user asks for a reusable PRD structure.

## Universal Contract

Every product requirement artifact should make these decisions visible:

- Business problem and why now
- Current-phase goal
- In scope / out of scope / not supported now / future iteration
- Actors and systems
- Main flow and exception flow
- Ownership and source of truth
- User / ops-visible result
- API, data, or configuration impact when relevant
- Acceptance criteria or scenario matrix
- Rollout, rollback, migration, or temporary manual handling when relevant
- Open questions with owner or decision party when known

## Full PRD

Use this structure for complex product or platform work:

1. Background
2. Goal
3. Scope
4. Actors / Systems
5. Overall Flow
6. Flow Details
7. Requirements by System
8. API / Data Changes
9. Scenarios & Edge Cases
10. Rollout / Operations (for high-risk or cross-system launches, include on-demand **Pre-Go-Live Checklist** — config items, feature switches, side effects of reused APIs, external channel maintenance windows, external notifications — and **Post-Release Ops Runbook** — ramp-up sequence, monitoring metrics, stop-ramp / kill-switch thresholds)
11. Open Questions
12. Dependencies / Risks

## Short Feature PRD

Use this when the change is local and low-complexity:

1. Background (and `Source in Original PRD` anchor if extending an existing PRD)
2. Objective
3. Scope
4. Requirements
5. API / Data Changes, if any
6. Edge Cases
7. Acceptance Criteria
8. Links / Attachments

## 0-to-1 Platform PRD

Add these sections or tables:

- Platform direction and design principles
- Reuse vs new-build decision
- Ownership / source-of-truth matrix
- Configuration objects vs runtime objects
- Lifecycle / state transition
- Snapshot and versioning behavior
- Callback, retry, timeout, idempotency business semantics
- Audit / event log / traceability requirements
- Permission and source-system isolation
- MVP exclusions and future-compatible placeholders
- Rollout, migration, reconciliation, and manual fallback

## Migration PRD

Required sections:

- Source and target systems
- Migration trigger and sequence
- Data mapping
- Dual-construct coexistence (how legacy vs new rules/records coexist per object granularity, including cap/discount/status aggregation and in-flight record cut-over)
- Rounding, precision, and configurable tolerance rules (when financial/quantity reconciliation is involved)
- Validation and reconciliation checklist
- Cutover and rollback
- Retry and manual correction
- Completion criteria
- Owner for each step

## Configuration UI PRD

Required sections:

- Page path / entry
- List fields and filters
- Create / edit / disable behavior
- Validation rules (frontend & backend symmetry)
- Permission and audit
- Runtime effect
- Old-record behavior after config change
- Empty, error, and no-permission states

## API / Data Change Note

Required sections:

- Changed contract
- Field table
- Validation / default / null-value behavior
- Backward compatibility (including in-flight & legacy records)
- Downstream consumers
- Examples
- Open questions

Default field table:

| Field | Type | Mandatory | Validation / Value | Owner | Consumer | Change Type | Example |
| --- | --- | --- | --- | --- | --- | --- | --- |

## Formula / Rule Logic PRD

Required sections:

- Background
- Rule format
- Field definitions (with data source & owner)
- Processing sequence / deterministic logic
- Dual-construct coexistence (when legacy and new rules coexist at object/account/order granularity: cap, discount, priority, and status aggregation rules)
- Rounding, precision, and tolerance (rounding mode, currency minor unit, and configurable reconciliation tolerance)
- Examples (normal and edge cases)
- Edge cases
- Backward compatibility & default behavior

## External Partner Onboarding & Pilot PRD

Required sections:

- Reuse existing channel vs standalone integration boundary
- Configuration vs code change split
- Data isolation & Security Sign-off requirements
- Contract / agreement templates, dynamic fields, and external reconciliation alignment
- Fallback behavior when no alternative provider is available
- Capped Pilot switch (volume/whitelist/percentage gates)
- Pre-Go-Live Checklist & Post-Release Ops Runbook (ramp sequence, monitoring, stop-ramp thresholds)

## Operational / Incident Fallback SOP

Required sections:

- Trigger criteria (exact conditions to enter fallback mode)
- Approval & notification RACI
- Batched data extraction (batch size, ordering, deduplication)
- Manual execution steps & system state-sync interface
- Batch manual throughput & time-cost estimate (capacity vs SLA)
- Post-recovery closure: backfill/re-push, rollback, and temporary fund clawback / reconciliation loop

## Data / Report / Handoff Request

Required sections:

- Business metric definitions & exact formulas
- Source tables / systems and Join Keys
- Filters, exclusions, and time baseline (timezone, cut-off timestamp, event vs settlement time)
- Delivery mode: one-off historical extract vs recurring dashboard / scheduled export
- Downstream consumers & acceptance criteria

## Final Quality Gate

Before finalizing, check:

- [ ] The artifact can be reviewed by product, engineering, QA, and ops without guessing core behavior.
- [ ] Product decisions are separated from RFC-level implementation.
- [ ] Assumptions are not silently converted into requirements.
- [ ] The output is no larger than the task needs.

