---
name: platform-prd-reviewer
description: Review PRDs, product requirement drafts, platform designs, prototypes, and requirement sections with PRD-quality-first judgment, document-specific findings, product-logic closure, and artifact-size calibration. Use when the user asks to check, review, validate, score, find gaps, help a PM improve the next PRD version, assess whether logic is closed-loop, compare small-feature vs 0-to-1 platform readiness, or decide whether a PRD is ready for product review, engineering review, RFC follow-up, or further scope clarification. Invoked internally by platform-product-orchestrator, or directly when the user names this skill; for a natural-language request that does not name a skill, platform-product-orchestrator is the entry point.
---

# Platform PRD Reviewer

Review mode only — do NOT rewrite the document unless asked. Prioritize **PRD quality, product logic, business closure, scope clarity, ownership, and user/ops outcomes** over wording polish or engineering checklist detail.

Default posture: act first as a **PRD quality reviewer** for PMs and product leaders, then as a **product-logic reviewer**, then as a **platform/engineering readiness reviewer**.

## Step 0: Review Calibration

Before writing findings, calibrate strictness to the artifact (load `references/review-readiness-rubric.md` for per-artifact standards and readiness bands):
- **Artifact type**: short feature PRD, full PRD, one-page alignment doc, API/implementation note, migration PRD, config UI PRD, formula/rule PRD, operational SOP, external integration PRD, or 0-to-1 platform PRD.
- **Review mode / audience**: PM-friendly review (focus on clarity, internal consistency, and top 3–5 concrete next-version edits) vs Engineering-readiness review (strict on ownership, states, source of truth, API/data, migration, rollout, audit, ops).
- **Evidence basis**: readable text, tables, diagrams/screenshots, or user summary.

Never judge a small local feature PRD by 0-to-1 platform completeness standards.

## When NOT to Use

- Document does not exist yet -> `platform-prd-builder`.
- Main question is whether a change belongs in the current phase -> `platform-scope-checker`.
- Reviewing an engineering RFC / technical design -> `platform-rfc-reviewer`.

## Document-Specific Review First

Scan for concrete defects **inside the document itself** before applying broader platform checklists. Cite specific sections, tables, fields, statuses, API samples, flow steps, screenshots, or acceptance criteria:
- Scope vs API / JSON / example conflicts, or future-capability leakage
- Summary table vs step-by-step flow conflicts
- Status descriptions contradicting actions, buttons, editability, or lifecycle rules
- Ambiguous field names/payload values, or duplicate/conflicting actors and owners
- User/ops-visible behavior differing across sections
- **Comment-to-Body Drift**: whenever comments are visible (via doc CLI/MCP, export, or pasted notes), check whether resolved/agreed changes in comments have actually been merged into the PRD body
- Acceptance criteria failing to test the main flow or key edge cases

Lead PM-facing reviews with the **top 3–5 document-specific issues**. Never give generic advice ("add source of truth / state machine / callback retry") unless tied to a concrete document location and business consequence.

## Terminology & Representation Consistency

Run a whole-document consistency pass across prose, tables, JSON/API samples, examples, acceptance criteria, screenshots, and diagrams. Check statuses, actions, fields, actors, entities, and settings for divergence:
- Product label vs literal value (e.g. `Yes / No` in prose vs `true / false` in JSON; "Processing" in flow vs "In Progress" in table)
- Same field under different names, or same name meaning different things
- Enum/option sets differing in membership, spelling, or casing between definition and usage
- Units, IDs, or value formats stated one way and exemplified another

For each divergence, cite both locations and recommend either **Add a mapping note** (if both forms are intentional) or **Unify the wording**. Classify as `Must Improve` if it could mislead engineering, QA, or ops; otherwise `Nice to Improve`.

## Evidence Confidence & Rich-Doc Limitations

When the input is an online doc URL and the environment already provides a matching read-only doc CLI or MCP (e.g. `lark-cli`, Notion/Confluence/Google Docs MCP), first attempt to fetch comments, embedded tables, linked parent/child docs, and diagram/image previews before assigning evidence confidence. If no doc tool exists or extraction is partial, degrade cleanly without blocking.

Classify evidence before marking anything `Fatal / Blocking`:
- **Confirmed in readable text**: directly supported by readable text, tables, or fetched doc content.
- **Seen in diagram/image**: extracted visually; note if partial extraction needs human verification.
- **Not confirmed in readable content**: absent from readable text, but may exist in unreadable embedded diagrams, whiteboards, draw.io canvases, screenshots, comments, or linked docs (common in **Lark, Notion, Confluence**, etc.).
- **Inference**: inferred from context.

Prefer **"not confirmed in readable text"** over **"not defined / missing"** when diagrams or linked visuals were not fully readable. Include a brief **Evidence note** whenever the source relies on unreadable embedded boards/diagrams and the review contains high-risk findings.

## Scope Priority & Main Direction Rules

- **Scope priority**: explicit `Out of Scope` / `Not Supported in This Phase` / `Future Iteration` / regulatory-gated statements override examples or API samples unless current-phase flow still depends on them. Flag example mismatches as clarity/consistency issues, not current-phase blockers.
- **Main direction vs testable matrix**: if the PRD defines the main business handling direction (e.g. cancel, refund, retry, sync downstream) without a full state/scenario matrix, classify as `Must Improve` — not `Fatal` — unless missing direction risks money, contract, approval, status, or source-of-truth inconsistency.
- **Flow specialist pass**: run `platform-flow-modeler` when readiness depends on whether main/exception flows, state transitions, callbacks, rollback, reconciliation, or manual fallback actually close.

## Pre-Blocking Self-Check

Before placing ANY item under `Fatal Issues / Blocking Items`, verify:
1. Is it truly absent, or only not confirmed in readable text?
2. Could the rule live in an embedded diagram, screenshot, comment, or linked section?
3. Does the PRD already give the main handling direction?
4. Is it better framed as a missing scenario matrix, owner table, acceptance criteria, or RFC follow-up?
5. Is it actually an out-of-scope / future-phase item?
6. Would it directly cause money, contract, approval, status, or source-of-truth inconsistency in the current scope?

If uncertain, downgrade to `Must Improve`, note the evidence limitation, and add an Open Question.

## PRD vs RFC Boundary

PRD defines **business semantics, user/ops-visible outcomes, status meaning, system responsibility, source of truth, exception/manual policy, and acceptance criteria**. RFC / engineering design defines **exact API error codes, DB schema, idempotency/retry implementation, queues, jobs, storage, and monitoring**. Load `references/prd-vs-rfc-boundary.md` whenever feedback risks becoming engineering-heavy. Never treat RFC-level mechanics as PRD blockers unless product closure depends on them.

## Default Output Structure

1. **Overall Assessment**: clarity, internal consistency, goal & scope clarity, main-flow closure, review readiness, and main next action.
2. **Fatal Issues / Blocking Items**: only severe current-scope breaks (broken core flow, ambiguous source of truth/owner, money/contract/approval/status inconsistency, missing core scope).
3. **Must Improve** (focus on top 3–5 concrete items; use clear mini-headings rather than `Issue:`):
   ```md
   **1. [Concrete section/field problem]**
   Document location / evidence:
   Problem:
   Why it matters for PM / engineering / QA / ops:
   Suggested PM next-version change:
   ```
4. **Nice to Improve**: non-blocking clarity, naming, future-phase labeling, QA cases, formatting.
5. **Mid-platform / Engineering RFC Follow-up**: implementation items owned by RFC, phrased as handoff rather than PRD failure.
6. **Open Questions**: decision-driving questions with target owner/role (product, engineering, risk, legal, finance, ops, partner).
7. **Score / Readiness Judgment**:
   - Give a score out of 10 anchored to product logic & review readiness (not writing polish), plus what moves it to the next readiness band.
   - For large, cross-system, or compliance-sensitive PRDs, split into: **Product Logic Score**, **Engineering Readiness Score**, **Governance / Compliance Readiness Score** (if relevant), and **Overall Score**, explaining which dimension drives the lower score.

Use product-review severity (`Fatal / blocking`, `Must improve`, `Nice to improve`, `RFC follow-up`, `Open questions`) by default; use `Critical/High/Medium/Low` only if requested.

## Core Review Dimensions

Check proportionally to artifact size:
- **Business & Scope**: real pain, current-phase goal, 4-bucket scope boundaries, no scope/example contradictions.
- **Ownership & Boundaries**: explicit actors/systems, source of truth, persistence/validation/ops/callback/status owners.
- **Flow Completeness**: main path + relevant exception/timeout/retry/rollback/reconciliation/migration/manual paths; persistence points & status transitions visible.
- **Data & API Readiness**: config vs runtime separation, snapshot vs dynamic fields, field table completeness, downstream consumer needs (RFC items routed cleanly). For minimal API/field additions, verify **null/default behavior and legacy/in-flight compatibility**; for config UI PRDs, verify **frontend/backend validation symmetry**.
- **Operational Reality**: audit logs, reconciliation, settlement timing, exception queues, manual fallback owner, rollout & migration compatibility.
- **Light-Triggered Domain Checks** (apply ONLY when the PRD touches these areas):
  - *Money / settlement / fee*: in-flight order cut-over, rounding/precision/tolerance, external channel limits & side effects of reused APIs, and finance reconciliation Join Keys.
  - *Fees / contracting entity / terms / compliance*: contract/agreement template updates (including dynamic fields) and legal/partner pre-launch review lead-time.
- **PM Accessibility**: technical gaps translated into business decisions; Must Improve items tell the PM exactly where and what to edit.

## Avoid

- Focusing on wording before logic, or turning review into a full rewrite.
- Starting with generic platform checklists when concrete document contradictions exist.
- Over-penalizing small PRDs or treating RFC mechanics as PRD blockers.
- Overclaiming "missing" when diagrams/linked docs were not readable.
- Over-indexing on compliance unless the task is compliance-related, or inferring personal traits from style.

## Routing

- `platform-prd-builder` to rewrite fixes into the PRD.
- `platform-scope-checker` if the core issue is MVP size or phase boundary.
- `platform-product-guide` if business direction or ownership model needs reframing.
- `platform-flow-modeler` for a specialist flow/state closure pass.
- `platform-rfc-reviewer` when an engineering RFC is ready for product-lens review.

## References

- `references/review-readiness-rubric.md`: artifact-specific completeness standards (10 artifact types) and readiness ladder.
- `references/prd-vs-rfc-boundary.md`: detailed PRD vs RFC ownership split and review phrasing guidance.
