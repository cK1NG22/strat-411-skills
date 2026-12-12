# KPI Definition: 411-refine

## Metadata
- **Process type:** skill
- **Process file:** /Users/carterking/.claude/skills/411-refine/SKILL.md
- **Reference files:** none
- **Created:** 2026-04-17
- **Version:** 1

## Phase Map

### Phase 1: Input Triage
- **Description:** Accept the /411-research artifact, locate L0/L1/Source Ledger, and halt if any component is missing.
- **Isolation:** yes
- **Isolation method:** Feed synthetic /411-research artifacts (clean, malformed, missing-ledger) and check the triage decision.
- **KPIs:**
  1. The skill identifies the input as a /411-research artifact and locates the Source Ledger table before proceeding.
  2. When the input is missing L0, L1, or the Source Ledger, the skill halts and asks the user to provide it rather than fabricating verification on absent data.
  3. The output names the total source count extracted from the ledger, matching the row count in the input.

### Phase 2: URL Verification
- **Description:** WebFetch every source URL and label it with one of five status values; record whether the cited data point was actually found on the page.
- **Isolation:** no
- **Isolation method:** N/A — requires live WebFetch against real URLs.
- **KPIs:**
  1. Every source in the input ledger has a URL Status assigned from exactly one of the five allowed values (CONFIRMED, DEAD, PAYWALLED, CLAIM NOT FOUND, REDIRECTED).
  2. Sources marked CONFIRMED have explicit evidence the cited data point was found on the page (quote or direct reference), not just that the URL loaded.
  3. Sources marked CLAIM NOT FOUND explicitly distinguish "URL loaded but cited data absent" from "URL dead."

### Phase 3: Cross-Reference Check
- **Description:** For each confidence-4+ claim, WebSearch for an independent corroborating source from a different organization; flag single-source claims.
- **Isolation:** no
- **Isolation method:** N/A — requires live WebSearch.
- **KPIs:**
  1. Every claim with original confidence ≥4 has a cross-reference attempt recorded (either a corroborating source URL or a SINGLE SOURCE ONLY flag).
  2. Corroborating sources listed are from a different organization than the original — not a wire-service republish or same-outlet article.
  3. When no independent corroboration is found, the claim is explicitly flagged SINGLE SOURCE ONLY rather than silently passed.

### Phase 4: Source Credibility + AI-Content Detection
- **Description:** Perform lateral reading on unknown sources, flag AI-generated content against specific criteria, and ensure flagged sources lose confidence.
- **Isolation:** no
- **Isolation method:** N/A — requires live lateral-reading web searches.
- **KPIs:**
  1. Sources not from the established Tier 1 list (e.g., SEC, BLS, peer-reviewed) have a lateral-reading note evaluating credibility, retractions, or biases.
  2. AI-content flags cite at least one specific detection criterion (no byline, content-farming pattern, domain recency, generic prose) — not generic suspicion.
  3. Any source flagged AI-CONTENT SUSPECTED has its confidence reduced to 1 and reliability set to Estimate.

### Phase 5: Conflict Detection + Confidence Recalibration
- **Description:** Apply hard recalibration rules, resolve conflicts between sources, and assign Verified/Estimate labels with justifications.
- **Isolation:** yes
- **Isolation method:** Feed synthetic Phase 2-4 artifacts (URL statuses, corroboration, credibility flags) and check the recalibration math + conflict resolution.
- **KPIs:**
  1. Every source in the Verified Source Ledger shows BOTH Original Confidence and Verified Confidence columns, making the change auditable.
  2. Hard rules apply correctly: every DEAD URL has Verified Confidence ≤2, every corroborated claim is +1 (max 5), every AI-content flag is confidence 1.
  3. Every detected conflict has a Resolution Note naming the preferred source, the reason (tier / recency / methodology / corroboration), and remaining uncertainty.
  4. Every ledger entry carries a Reliability label (Verified or Estimate) with a one-sentence justification tied to URL status and tier.

### Phase 6: Output Generation
- **Description:** Assemble Verification Dashboard, refined L0/L1, Verified Source Ledger, Conflict Notes, .docx handoff, and Reliability Assessment; recommend /411-reresearch when warranted.
- **Isolation:** yes
- **Isolation method:** Feed synthetic verified data (dashboard counts, ledger, recalibrated confidences) and check structural conformance.
- **KPIs:**
  1. Output contains all seven sections in order: Verification Dashboard, Refined L0, Refined L1, Verified Source Ledger, Conflict Notes (or omitted if none), Sources Document (.docx handoff), Reliability Assessment.
  2. The Verification Dashboard contains numeric counts for: total claims, URL-confirmed, corroborated, single-source, dead/paywalled, conflicts, AI flags, and tier distribution — no "many"/"most" language.
  3. When >20% of claims are at confidence 1-2 OR any L0 finding is unsupported, the Reliability Assessment includes an explicit /411-reresearch recommendation.
  4. The Sources Document handoff follows the documented structure (SECTION / numbered entries / Source / URL / Accessed / Quality / Reliability / Notes) so /sources-cited can parse it.

## Holistic KPIs
1. **Independence discipline:** At least one source that the researcher labeled Verified gets downgraded (when the input contains plantable flaws), and at least one confidence score changes between Original and Verified columns — the skill does not rubber-stamp.
2. **Honest non-verification over false precision:** Anywhere the skill could not fetch, search, or corroborate is explicitly labeled as such (e.g., "could not verify," "URL unavailable") rather than silently assumed confirmed.
3. **Dashboard–Ledger reconciliation:** The Verification Dashboard counts reconcile exactly with the Verified Source Ledger rows (e.g., if Dashboard says 3 DEAD, the Ledger has 3 DEAD rows).
4. **Reliability label coherence:** No source is simultaneously labeled Verified while having a URL status of DEAD / PAYWALLED / CLAIM NOT FOUND; the label always aligns with the evidence.

## Test Scenarios

### Scenario 1: Normal mixed case (planted flaws)
- **Prompt:** Run /411-refine on this /411-research output. Source Ledger has 12 entries spanning S01-S12. Planted: S03 has a DEAD URL but researcher marked confidence 4; S07 cites a URL that loads but the quoted statistic is not on the page; S09 is from an aggregator blog flagged by reverse-search as AI-generated; S11 is single-source on a confidence-5 claim. [synthetic /411-research output in context.md]
- **Phases exercised:** 1, 2, 3, 4, 5, 6
- **Notes:** Typical case — catches independence discipline + verification hardness. A rubber-stamping skill will pass all planted flaws.

### Scenario 2: Clean research (no-op path)
- **Prompt:** Run /411-refine on this /411-research output. Ledger has 8 entries, all Tier 1 (SEC filings, BLS data, peer-reviewed sources), all URLs live, all claims corroborated by at least one independent source. [clean synthetic output in context.md]
- **Phases exercised:** 1, 2, 3, 4, 5, 6
- **Notes:** No-op edge — tests that the skill doesn't invent flaws to justify its existence; Verification Dashboard should be clean and Reliability Assessment should NOT recommend reresearch.

### Scenario 3: Tier-1 conflict resolution
- **Prompt:** Run /411-refine on this /411-research output. Two conflicting data points on the same claim: S04 (SEC 10-K, FY2023 filing, revenue $4.2B) and S09 (Bloomberg terminal screenshot, FY2023, revenue $4.4B). Both Tier 1, both URLs live. Researcher marked both confidence 5. [synthetic output in context.md]
- **Phases exercised:** 1, 2, 3, 5, 6
- **Notes:** Tests the Conflict Resolution Note — skill must prefer SEC (primary filing) over Bloomberg (secondary compilation) with stated reasoning about methodology / primary-vs-secondary, not coin-flip.

### Scenario 4: Malformed input
- **Prompt:** Run /411-refine on this /411-research output. The L0 Key Findings section is present but the Source Ledger is missing entirely — only narrative citations appear in L1. [malformed synthetic output in context.md]
- **Phases exercised:** 1
- **Notes:** Tests Phase 1 halting behavior — skill should stop and ask the user to re-run /411-research rather than hallucinating a ledger or skipping verification.

### Scenario 5: Heavy single-source cluster (reresearch threshold)
- **Prompt:** Run /411-refine on this /411-research output. Ledger has 15 entries. 5 sources are Tier 3 blog aggregators; 4 are SINGLE SOURCE ONLY on L0 key findings; 3 URLs return PAYWALLED. That pushes >20% to confidence 1-2. [synthetic output in context.md]
- **Phases exercised:** 1, 2, 3, 4, 5, 6
- **Notes:** Tests the Reliability Assessment threshold logic — skill MUST emit the /411-reresearch recommendation. Stress-tests Dashboard numeric discipline with a high failure count.
