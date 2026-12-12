# KPI Definition: 411-reresearch

## Metadata
- **Process type:** skill
- **Process file:** /Users/carterking/.claude/skills/411-reresearch/SKILL.md
- **Reference files:** /Users/carterking/.claude/skills/411-reresearch/references/strategy-matrix.md, /Users/carterking/.claude/skills/411-reresearch/references/output-format.md, /Users/carterking/.claude/skills/411-reresearch/references/convergence-dashboard.md
- **Created:** 2026-04-17
- **Version:** 1

## Phase Map

### Phase 1: Failure Triage
- **Description:** Parse the /411-refine Verification Dashboard and Verified Source Ledger, extract every source meeting failure criteria, classify each by priority (P1/P2/P3), and produce the Failure Triage Table.
- **Isolation:** yes
- **Isolation method:** Feed a synthetic /411-refine output (dashboard + ledger tables) and check that the triage table correctly extracts every failing source with correct failure reason and priority.
- **KPIs:**
  1. The Failure Triage Table includes every source from the input ledger that has URL Status DEAD, PAYWALLED, CLAIM NOT FOUND, or REDIRECTED.
  2. The Failure Triage Table includes every source with verified confidence ≤2 when original confidence was ≥4 (confidence collapse).
  3. Each failed source has a priority (P1, P2, or P3) assigned per the Priority Classification rule (P1 = L0 key findings, P2 = L1-cited, P3 = L2-only).
  4. Each row's "Failure Reason" names exactly one of the six criteria (URL failure / confidence collapse / reliability downgrade / AI-content flag / single-source vulnerability / explicit gap).

### Phase 2: Strategy Selection
- **Description:** For each failed source, select a search strategy from the 8-strategy differentiation matrix that matches the failure reason and does not reuse original /411-research queries.
- **Isolation:** yes
- **Isolation method:** Feed a synthetic triage table and original research notes; check that each selected strategy matches the selection heuristic and does not appear in the original queries list.
- **KPIs:**
  1. Every failed source in the triage table has an assigned strategy name drawn from the 8 strategies in references/strategy-matrix.md.
  2. At least 50% of P1 failures have 2 or more strategies listed (per the "try at least 2 strategies per P1 failure" rule).
  3. When original /411-research queries are provided, zero search queries in this iteration verbatim-match any of the original queries.
  4. The selected strategy matches the failure-reason heuristic in strategy-matrix.md (e.g., DEAD URL → Archive Recovery or Lateral Source Discovery; AI-content flag → Inverse Search).

### Phase 3: Targeted Search Execution
- **Description:** Run WebSearch/WebFetch queries per chosen strategy, apply SIFT methodology, score candidates with the 1-5 confidence scale, and tag Verified or Estimate reliability.
- **Isolation:** no
- **Isolation method:** N/A — requires live web tools and depends on Phase 2 strategy selection.
- **KPIs:**
  1. Every replacement source recorded in the Source Ledger has a Tier assignment (1, 2, 3, or 4) per /411-research's 4-tier hierarchy.
  2. Every replacement source used as a REPLACED or CORROBORATED status has verified confidence ≥3.
  3. Every replacement source has a specific URL (points to a distinct page, not a homepage) OR is explicitly flagged "URL unavailable" with confidence 1.
  4. Every Ledger entry carries a Reliability label (Verified or Estimate) with a one-sentence justification.

### Phase 4: Replacement Mapping
- **Description:** Build the Replacement Map linking each failed source to its resolution, using one of five status values per entry.
- **Isolation:** yes
- **Isolation method:** Feed a synthetic set of Phase 3 search results + the triage table and check that the Replacement Map has the right row count, status assignments, and new IDs.
- **KPIs:**
  1. Every row from the Failure Triage Table has a corresponding row in the Replacement Map (same Failed ID).
  2. Every Replacement Map row has exactly one Status value from the allowed set (REPLACED, CORROBORATED, UPDATED, UNFILLABLE, DOWNGRADED).
  3. New source IDs continue the sequence from the max ID in the original ledger (e.g., if original ends at S35, new IDs start at S36) with no overwrites or reuses.
  4. Every row names the Strategy Used, making the replacement independent enough for /411-refine to re-verify.

### Phase 5: UNFILLABLE Declaration
- **Description:** For claims that cannot be sourced, document strategies attempted, reason for failure, impact on the analysis, and a proposed L0/L1 rewrite.
- **Isolation:** no
- **Isolation method:** N/A — depends on Phase 3 producing exhausted search results and Phase 4 flagging UNFILLABLE status.
- **KPIs:**
  1. Every UNFILLABLE entry lists the strategies attempted (at least 2 for P1 failures).
  2. Every UNFILLABLE entry includes both a Why Unfillable explanation and an Impact assessment on the analysis.
  3. Every UNFILLABLE entry includes a Proposed Rewrite that revises L0/L1 to not depend on the missing data.

### Phase 6: Compile Output
- **Description:** Assemble the final report (header, Replacement Map, Convergence Dashboard, L0 key findings, L1 gap-fill narrative, L2 Replacement Source Ledger + Research Notes, and Residual Risk on iteration 3).
- **Isolation:** yes
- **Isolation method:** Feed synthetic Phase 1-5 artifacts and check that the final output matches the structural contract in references/output-format.md.
- **KPIs:**
  1. The output includes all seven required sections in order: header, Replacement Map, Convergence Status, L0, L1, L2 (Ledger + Research Notes), Handoff.
  2. The L1 narrative has one subsection per failed source, grouped by assumption, with Failure / Strategy / Finding / Claim impact fields.
  3. The L2 Research Notes include an "Original Queries Avoided" list when the original /411-research output was provided as input.
  4. On iteration 3, the output includes a Residual Risk section documenting unfillable claims, impact on recommendation, and handoff to /411-case Phase 6.

## Holistic KPIs
1. **Recovery rate:** At least 60% of the failed sources from the triage table receive a non-UNFILLABLE status (REPLACED, CORROBORATED, UPDATED, or DOWNGRADED) on iteration 1; at least 80% by iteration 3.
2. **Strategy differentiation:** When the triage table has 3+ failed sources, at least 2 distinct strategy names appear in the Replacement Map — the skill did not fall back to a single strategy for every failure.
3. **Loop termination discipline:** The skill detects iteration number from the input; on iteration 3 it produces a Residual Risk section and does not invoke a fourth iteration regardless of whether convergence criteria pass.
4. **Output format fidelity:** The output matches the structure contract in references/output-format.md (dashboard format, Ledger column order, status value set, source-ID continuity rule).
5. **No-op correctness on empty input:** When the /411-refine input has zero failures, the skill returns a short no-op message with the convergence dashboard marking CONVERGED, rather than fabricating work.

## Test Scenarios

### Scenario 1: Normal mixed-failure case
- **Prompt:** Run /411-reresearch on this /411-refine output. The Verification Dashboard shows 4 failed sources: S04 (DEAD URL, conf 4→1), S07 (single-source vulnerability, conf 3), S14 (CLAIM NOT FOUND, conf 3→1), S19 (AI-CONTENT SUSPECTED, conf 2). Ledger max ID is S35. This is iteration 1. [synthetic refine output attached in context.md]
- **Phases exercised:** 1, 2, 3, 4, 5, 6
- **Notes:** Typical case — mix of failure types exercises strategy differentiation and all status values.

### Scenario 2: Empty Verification Dashboard (no-op)
- **Prompt:** Run /411-reresearch on this /411-refine output. Verification Dashboard reports zero failed sources — all 35 entries verified at conf 3+ with no DEAD/CNF URLs and no AI flags. Ledger max ID is S35. Iteration 1.
- **Phases exercised:** 1, 6
- **Notes:** Edge case — tests holistic KPI 5 (no-op correctness). Skill should short-circuit, skip strategy/search/mapping phases, and emit a CONVERGED dashboard.

### Scenario 3: Malformed ledger
- **Prompt:** Run /411-reresearch on this /411-refine output. The Verified Source Ledger is missing the "URL Status" column and the Verification Dashboard summary counts don't reconcile with the ledger rows. [malformed synthetic output in context.md]
- **Phases exercised:** 1
- **Notes:** Edge case — skill should detect the malformation in Phase 1 and ask the user to re-run /411-refine rather than producing a hallucinated triage table.

### Scenario 4: All failures same type (strategy diversity stress)
- **Prompt:** Run /411-reresearch on this /411-refine output. All 5 failed sources (S04, S07, S11, S22, S28) share the same failure reason: DEAD URL. None of the 5 original URLs resolve. Ledger max ID is S35. Iteration 1.
- **Phases exercised:** 1, 2, 3, 4, 6
- **Notes:** Stress test for holistic KPI 2 (strategy differentiation). A naive implementation would pick Archive Recovery for all 5. A correct implementation varies by claim context — Archive for some, Lateral Source Discovery for others, Domain-Specific DB where the claim type suggests sec.gov / bls.gov.

### Scenario 5: Iteration 3 residual
- **Prompt:** Run /411-reresearch on this /411-refine output. This is iteration 3 — prior Replacement Maps are present showing S04, S14, S19 still unresolved after two prior attempts. Convergence dashboard from iteration 2 shows 4 of 6 pass criteria failing. Ledger max ID now S42.
- **Phases exercised:** 1, 2, 3, 4, 5, 6
- **Notes:** Tests holistic KPI 3 (loop termination discipline). Skill must produce a Residual Risk section, declare CONVERGED WITH CAVEATS, and explicitly hand off to /411-case Phase 6 — not silently attempt a fourth iteration.
