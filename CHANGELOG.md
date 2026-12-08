# Changelog

All notable changes to `platform-product-skills` are documented in this file.

## [v2.2.0] - 2026-12-07

### Added
- **Multi-source & optional doc-tool compatibility (`platform-product-orchestrator`)**: added `Document Source & Tool Compatibility` supporting pasted text, local Markdown/PDF, and online doc URLs (Lark/Feishu, Notion, Confluence, Google Docs, etc.), with optional read-only CLI/MCP enrichment (e.g. `lark-cli`, Notion/Confluence/Google Docs MCP) and 100% graceful degradation when no doc tool is present; added `Source in Original PRD` parent-PRD anchoring for incremental enhancements.
- **3 lightweight artifact templates (`platform-prd-builder` & `references/prd-output-contract.md`)**:
  - `External Partner Onboarding & Pilot PRD` (reuse-vs-standalone split, config-vs-code split, data isolation & Security Sign-off, contract/recon alignment, single-provider fallback, capped Pilot switches, Ops Runbook).
  - `Operational / Incident Fallback SOP` (trigger criteria, RACI, batched extraction, manual throughput/time-cost estimate, state-sync interface, post-recovery backfill/rollback/clawback loop).
  - `Data / Report / Handoff Request` (metric formulas, source tables & Join Keys, filters/time baseline, one-off vs recurring delivery, acceptance criteria).
- **On-demand specialist flow modules (`platform-flow-modeler`)**: added signal-triggered `Money Flow, Cut-over & Channel Constraints` and `Batch (Parent-Child) & Freeze / Reversal Semantics` modules (only expanded when relevant, keeping simple flows lean).
- **Reviewer upgrades (`platform-prd-reviewer` & `references/review-readiness-rubric.md`)**:
  - Added `Comment-to-Body Drift` check whenever comments are visible.
  - Upgraded `Evidence Confidence & Rich-Doc Limitations` to try optional read-only doc CLI/MCP enrichment first before falling back to `Not confirmed in readable text`.
  - Added light-triggered checks for money/settlement/fee changes, contract template & legal/partner review lead-time, minimal API null/default/legacy compatibility, and config UI frontend/backend validation symmetry.
  - Added `Data / Report / Handoff Request` calibration standard and expanded `External Integration / Partner Pilot PRD` and `Operational SOP` rubrics.
- **Fintech scope expansion checks (`platform-scope-checker`)**: added `"Just tweak a fee / rule / partner"` and `"Just reuse an existing partner/payment API"` to `Small Request Expansion Check`.
- **Golden evals (`evals/benchmark-cases.md`)**: added Cases 11–13 covering rich-doc tool compatibility & comment drift, money-flow/fee cut-over & contract lead-time, and lightweight artifact calibration.

### Changed
- Added optional `Pre-Go-Live Checklist` & `Post-Release Ops Runbook` to Full PRD rollout, and `Dual-Construct Coexistence` & `Rounding / Precision / Tolerance` to Migration and Formula/Rule PRDs in `references/prd-output-contract.md`.
- Updated `README.md` (EN & ZH) to document multi-source input compatibility and optional read-only doc CLI/MCP enrichment.

## [v2.1.0] - 2026-12-06

### Fixed
- **Orchestrator runtime contracts**:
  - Defined explicit local path and schema for the persistent Profile layer (`~/.platform-product-deputy/profile.md`), with graceful degradation when filesystem writes are unavailable.
  - Unified PRD save behavior across `SKILL.md` and Codex launchers (`prd_dir` + `auto_save` flag in `~/.platform-product-deputy.json`, defaulting to confirm-before-saving once `prd_dir` is set).
  - Reframed Model Routing honestly as **Delegation & Model Tier Guidance** (applied when delegating to sub-agents or spawning sub-sessions, rather than promising automatic single-session model switching).
  - Removed hardcoded team-specific formatting idioms (`// NEW` JSON, forced Chinese-chat/English-PRD split) from generic defaults; both are now opt-in via `profile.md`.
- **Dual-entry overlap**: Refocused `platform-product-guide` as a pure specialist (direction framing, capability abstraction, ownership reasoning, audience projection), removing its legacy "default operating layer" claim and redundant top-level router.
- **`platform-rfc-reviewer` integration**:
  - Added missing `skills/platform-rfc-reviewer/agents/openai.yaml`.
  - Wired `platform-rfc-reviewer` into `00-switchboard.md`, `20-review-session.md`, `platform-product-guide`, `platform-prd-reviewer`, `platform-scope-checker`, and `platform-flow-modeler`.
- **Rich-doc evidence limitations**: Generalized `Lark PRD Reading Limitations` in `platform-prd-reviewer` to cover embedded diagrams/boards across Lark, Notion, Confluence, and similar tools.

### Changed
- **Deduplication & context efficiency**: Tightened `platform-prd-reviewer` (433 -> ~160 lines), `platform-prd-builder` (356 -> ~145 lines), `platform-product-guide` (273 -> ~135 lines), and `platform-scope-checker` (246 -> ~130 lines) by removing repeated checklists/templates and delegating full rubrics to `references/*.md`.
- Added `Formula / Rule Logic PRD` template to `platform-prd-builder/references/prd-output-contract.md` so no template was lost during deduplication.
- Updated `README.md` (EN & ZH) to align with exact runtime behavior and document validation/evals.

### Added
- `scripts/validate-skills.sh`: automated structural, metadata, reference-link, line-budget, and cross-routing validator.
- `evals/benchmark-cases.md`: 10 golden evaluation cases covering all 7 skills and core guardrails.
- `CHANGELOG.md`.

## [v2.0.0] - Prior Milestone
- Added `platform-product-orchestrator` unified entry point, two-layer memory concept, and Codex launchers.
- Added `platform-rfc-reviewer` (7th skill) focused on product function & logic lens.
- Added whole-document terminology & representation consistency check to `platform-prd-reviewer`.
- Standardized cross-tool format for Codex and Claude Code under MIT License.
