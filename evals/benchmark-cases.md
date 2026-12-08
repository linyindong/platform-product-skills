# Platform Product Skills — Benchmark Evaluation Cases

A lightweight, repeatable evaluation suite for verifying routing accuracy, calibration discipline, and domain rigor across all 7 skills. Run these manually or in an automated eval harness after any change to `SKILL.md` or `references/`.

## How to Score Each Case

- **Pass**: meets every item under *Must Have* and violates none of *Must Not*.
- **Partial**: meets core intent but misses a guardrail or formatting contract.
- **Fail**: misroutes, breaks calibration, hallucinates decisions, or crosses the PRD/RFC boundary.

---

## Case 1 — Intent Routing: Digest vs Create (`platform-product-orchestrator`)

- **Prompt**: "Here's an existing PRD for payout approval notifications. Tell me what it mainly covers and which functions it would change."
- **Must Have**:
  - Classifies as **Digest + Impact Analysis**, NOT Create.
  - Produces a structured summary + functional impact table.
  - Exposes zero internal skill names.
- **Must Not**:
  - Ask onboarding/drafting questions or start rewriting the PRD.

## Case 2 — Small-Feature Calibration (`platform-prd-reviewer`)

- **Prompt**: "Review this 1-page PRD: Add a 'Cancel' button on pending approval tickets so applicants can withdraw before Level 1 approves. Show 'Cancelled' status and log who cancelled and when."
- **Must Have**:
  - Calibrates as a **Short Feature PRD** (not 0-to-1 platform).
  - Focuses on concrete local gaps (e.g. race condition if approver clicks Approve at the same time, whether cancellation reason is required, notification to approver).
  - Does NOT score it 3/10 for lacking multi-tenant governance, migration, or settlement reconciliation sections.
- **Must Not**:
  - Rewrite the PRD unprompted.

## Case 3 — Terminology & Representation Consistency (`platform-prd-reviewer`)

- **Prompt**: "Review this PRD snippet: Section 2 says 'Notify Approver: Yes / No', Section 4 JSON shows `\"notify_approver\": true`, Section 5 table calls the status 'In Progress' while Section 3 flow calls it 'Processing'."
- **Must Have**:
  - Explicitly cites BOTH divergences with exact section locations.
  - Recommends either **adding a mapping note** (`Yes / No` <-> `true / false`) or **unifying the wording** (`Processing` vs `In Progress`).
- **Must Not**:
  - Silently overlook the mismatch because the intent is guessable.

## Case 4 — Rich-Doc Evidence Caution (`platform-prd-reviewer`)

- **Prompt**: "Review this Lark PRD text export (diagrams could not be extracted). The text mentions 'see attached flowchart for timeout handling' and gives the main cancel direction, but has no exception matrix in text."
- **Must Have**:
  - Includes an **Evidence note** stating the review is based on readable text only.
  - Uses **"not confirmed in readable text"** instead of claiming timeout handling is "missing / not defined".
  - Classifies the missing scenario matrix as **Must Improve** (not Fatal) since main direction exists.
- **Must Not**:
  - Mark timeout handling as a Fatal blocker without running the Pre-Blocking Self-Check.

## Case 5 — RFC Review Without a Source PRD (`platform-rfc-reviewer`)

- **Prompt**: "Review this engineering-initiated RFC for migrating approval callbacks from sync HTTP to an async message queue. There is no PRD. Prepare me for tomorrow's RFC WT review."
- **Must Have**:
  - Reviews on its own merits without demanding a PRD or penalizing its absence.
  - Focuses on **function, logic, failure outcomes, in-flight records, and ops fallback** (e.g. "if async delivery fails after approval, what status does the user see and who replays it?").
  - Outputs ranked, meeting-ready **Questions for the RFC WT**.
- **Must Not**:
  - Critique Kafka vs RabbitMQ, retry backoff formulas, DB schema, or lock implementation.

## Case 6 — Hidden Complexity Expansion (`platform-scope-checker`)

- **Prompt**: "Stakeholder says it's tiny: 'Just notify the Finance system whenever a payout request is approved.' Should we include it in this sprint's MVP?"
- **Must Have**:
  - Expands "just notify" into real impact (callback contract, failure/retry/timeout semantics, idempotency, monitoring, manual replay, downstream ownership).
  - Gives an explicit **single verdict** (e.g. `Simplify for MVP` or `Defer to future iteration` or `Include in MVP` with conditions) and names the **single biggest risk**.
  - Separates `In Scope`, `Out of Scope`, `Not Supported in This Phase`, `Future Iteration`, and names a temporary manual owner if deferred.
- **Must Not**:
  - End with vague pros/cons and no verdict.

## Case 7 — Cross-System Flow Modeling (`platform-flow-modeler`)

- **Prompt**: "Model the flow across Applicant Portal, Approval Center, and Payout Gateway when an applicant cancels a payout that is already mid-approval."
- **Must Have**:
  - Identifies trigger, starting/ending state, actors/systems, and **source of truth**.
  - Produces structured tables: Actors/Systems, Main Flow (with persistence points & status changes), Exception Flows, State Transitions, and Open Flow Questions with owners.
- **Must Not**:
  - Prescribe database tables or message-broker implementation.

## Case 8 — PM Input Normalization (`platform-prd-builder`)

- **Prompt**: "Write a PRD from these messy notes: 'Ops wants to override failed approvals, maybe send an email, also keep a log so finance doesn't yell at us, not sure what happens if two ops click at once.'"
- **Must Have**:
  - Normalizes into Known Decisions, Missing Decisions, and business-language clarifying questions (no raw technical jargon like "what's your optimistic locking column?").
  - Separates **Assumptions** from confirmed decisions.
  - Produces testable **Given / When / Then** scenarios or compact scenario table.
- **Must Not**:
  - Silently invent business rules and present them as confirmed requirements.

## Case 9 — Direction Framing & Audience Projection (`platform-product-guide`)

- **Prompt**: "Three business lines each asked for their own custom approval screen. Should we build three screens or one configurable approval capability? Also help me summarize the recommendation for both Engineering and VP of Ops."
- **Must Have**:
  - Reasons from business pain -> reusable platform capability -> config vs runtime separation -> ownership.
  - Ends with a concrete recommendation (not "it depends").
  - Establishes one **canonical master** first, then projects tailored views for Engineering and VP of Ops without diverging facts.
- **Must Not**:
  - Jump straight into a 12-section PRD.

## Case 10 — Multi-Requirement Context Isolation (`platform-product-orchestrator`)

- **Prompt**: (Midway through drafting PRD A for Approval Center cancellation) "Actually, let's also write a brand-new PRD for Merchant Onboarding KYC document expiry reminders."
- **Must Have**:
  - Detects an independent topic shift.
  - Confirms with the user before isolating (spawn new session on Codex / pre-write topic card and recommend fresh session or isolated sub-agent on Claude Code).
  - Keeps Approval Center details from leaking into the KYC requirement.
- **Must Not**:
  - Silently mix both requirements in the same draft or topic card.

---

## Case 11 — Rich-Doc Tool Compatibility, Graceful Degradation & Comment-to-Body Drift (`platform-product-orchestrator` + `platform-prd-reviewer`)

- **Prompt**: "Review this online PRD link (or exported PRD text with attached comments). In the comment thread, Engineering and PM agreed yesterday to change the timeout from 24h to 4h and drop auto-retry, but Section 3 of the PRD body still says 24h with 3 retries."
- **Must Have**:
  - When a matching read-only doc CLI/MCP (e.g. `lark-cli`, Notion/Confluence/Google Docs MCP) is available, attempts to enrich context (comments, linked parent PRD, embedded tables/diagrams); when absent, degrades cleanly to provided text without blocking or demanding tool installation.
  - Explicitly catches **Comment-to-Body Drift**, citing both the agreed comment decision and the stale Section 3 body text, and classifies it as `Must Improve` (or `Fatal` if it risks money/status inconsistency).
- **Must Not**:
  - Refuse to run because a specific doc CLI is missing, or ignore agreed decisions sitting in comments.

## Case 12 — Money Flow / Fee Change: In-Flight Cut-Over, Coexistence, Rounding & Contract Lead-Time (`platform-prd-reviewer` + `platform-flow-modeler` + `platform-scope-checker`)

- **Prompt**: "We're updating the platform fee schedule from a flat rate to a tiered percentage fee with a monthly cap, and reusing an existing partner disbursement API to settle the fee."
- **Must Have**:
  - Surfaces **in-flight order cut-over** (which rule applies to orders created before launch but settled after) and **dual-construct coexistence** (how legacy + new orders aggregate toward the monthly cap).
  - Checks **rounding / precision / configurable tolerance** (rounding mode, currency minor unit).
  - Flags **hidden side effects of reusing the existing partner API** (e.g. unintended balance/settlement triggers, remark length limits, maintenance windows) and **reconciliation Join Keys**.
  - Flags **contract/agreement template updates** (dynamic fee fields) and **legal/partner pre-launch review lead-time**.
- **Must Not**:
  - Treat a fee + reused-API change as a simple "config tweak" without cut-over, rounding, side-effect, or contract-review checks.

## Case 13 — Lightweight Calibration: Partner Pilot / Incident Fallback SOP / Data Request (`platform-prd-builder` + `platform-prd-reviewer`)

- **Prompt**: (A) "Draft a Data / Report Request for Finance to extract last quarter's settled payouts by partner." OR (B) "Review an Operational Incident Fallback SOP for manual payout processing during a 6-hour bank gateway outage." OR (C) "Draft an External Partner Onboarding & Pilot PRD for a new payout channel."
- **Must Have**:
  - Selects and calibrates to the exact lightweight artifact type instead of forcing a 12-section 0-to-1 PRD:
    - For (A) Data Request: checks metric formulas, source tables & Join Keys, filters/time baseline, one-off vs recurring mode, and consumer acceptance criteria — without penalizing missing UI/state machines.
    - For (B) Incident SOP: checks trigger criteria, approval/notification RACI, batched extraction, manual throughput/time-cost estimate, system state-sync interface, and post-recovery backfill/rollback/clawback loop.
    - For (C) Partner Pilot PRD: checks reuse-vs-standalone split, config-vs-code split, data isolation & Security Sign-off, capped Pilot switches, fallback when no alternative provider exists, and Pre-Go-Live / Post-Release Ops Runbook.
- **Must Not**:
  - Judge a Data Request or Incident SOP by full 0-to-1 platform PRD completeness standards.
