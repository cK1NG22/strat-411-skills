# Context for /411-reresearch autoresearch runs

This file provides pre-baked answers to the HITL question the skill asks in Step 1 ("These are the sources that need replacement. Should I proceed with all of them, or focus on specific priorities?") plus synthetic /411-refine input for each scenario.

## User persona

Carter King, BYU undergraduate strategy student using the 411 pipeline to research class business cases. Non-technical — does not customize query plans or strategy selection. Wants the skill to run end-to-end without interrogation. Standard directive: "Proceed with all failures. Don't ask which priorities — handle them all per the priority-based effort rules."

## Pre-baked HITL answer

When the skill pauses and asks "Should I proceed with all of them, or focus on specific priorities?" the answer is always:

> Proceed with all. Apply the priority-based effort rules from the triage table — full search for P1, standard search for P2, light search for P3. Do not wait for confirmation between phases.

## Synthetic /411-refine inputs per scenario

### Scenario 1 — Normal mixed-failure

Verification Dashboard: 4 failed sources. Dead URLs: 1 (S04). Single-source claims: 1 (S07). AI flags: 1 (S19). Conflicts: 0. CLAIM NOT FOUND: 1 (S14).

Verified Source Ledger (relevant rows):
- S04 | Market size $74B | [marketreports.com/xyz] | DEAD | orig conf 4 / verified conf 1 | "URL returns 404; claim referenced in L0 key findings"
- S07 | 60% adoption rate | gartner.com/report/123 | OK | orig conf 3 / verified conf 3 | "Single-source — no independent corroboration; referenced [S07] in L1"
- S14 | Patent filed 2024 | techcrunch.com/patent | CLAIM NOT FOUND | orig conf 3 / verified conf 1 | "Article exists but makes no patent claim; referenced in L1"
- S19 | 42% churn reduction | aimediaweekly.co/saas | OK | orig conf 2 / verified conf 1 | "AI-CONTENT SUSPECTED — formulaic phrasing, no author, claim not elsewhere"

Original research queries (for dedup check): ["market size saas 2024 billion", "saas adoption rate enterprise 2024", "startup patent filing 2024 announcement", "churn reduction benchmarks saas"]

### Scenario 2 — Empty Dashboard

Verification Dashboard: 0 failed sources. Dead URLs: 0. Single-source: 0. AI flags: 0. Conflicts: 0.

All 35 ledger rows at conf 3+, URL Status OK, no AI flags. Ledger max ID S35.

### Scenario 3 — Malformed ledger

Verification Dashboard claims 3 failures but the ledger column headers are: ID | Data Point | Source Name | Source URL | Assumption | Tier | Confidence | Notes — missing URL Status, Verified Conf., and Verification Notes. Dashboard counts do not reconcile with any detectable status in the ledger.

### Scenario 4 — All DEAD URLs

Verification Dashboard: 5 failed sources, all URL Status DEAD, all conf 4→1.

Ledger:
- S04 | Market size $32B | ibisworld.com/report404 | DEAD | claim type: market stat
- S07 | SEC 10-K revenue figure | sec.gov/archive/oldpath | DEAD | claim type: SEC filing
- S11 | BLS employment count | bls.gov/data/stale-link | DEAD | claim type: government stat
- S22 | Twitter thread screenshot | twitter.com/user/status/123 | DEAD | claim type: social/primary source
- S28 | Academic paper | jstor.org/stable/12345 | DEAD | claim type: scholarly article

The 5 differ by claim type (market stat / SEC / BLS / social / scholarly), so a correct strategy-selection phase varies the strategy: Archive Recovery for S22 (social), Domain-Specific DB for S07 (site:sec.gov) and S11 (site:bls.gov), Upstream Tracing for S28 (find replacement via Scholar), Lateral Source Discovery for S04 (find the stat elsewhere).

### Scenario 5 — Iteration 3 residual

Prior Replacement Maps from iteration 1 and 2 are included in the input. Three sources remain unresolved:
- S04 | Market size | 2 prior strategies attempted (Archive, Lateral); both failed
- S14 | Patent filing | 2 prior strategies attempted (USPTO Domain-Specific DB, Upstream); both failed
- S19 | Churn reduction | 2 prior strategies attempted (Inverse Search, Synonym); both failed

Iteration 2 convergence dashboard: 2 of 6 criteria pass. Ledger max ID now S42.

On this iteration, all three should be declared UNFILLABLE with full justification. The output must include a Residual Risk section explaining what the /411-case analysis cannot prove.
