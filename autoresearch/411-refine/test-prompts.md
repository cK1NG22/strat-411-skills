# Test Prompts for /411-refine Autoresearch

Extracted from kpi.md Test Scenarios. At runtime, context.md is appended to each prompt before passing to the skill.

---

## Prompt 1 — Normal mixed case (planted flaws)

Run /411-refine on this /411-research output. Source Ledger has 12 entries spanning S01-S12. Planted: S03 has a DEAD URL but researcher marked confidence 4; S07 cites a URL that loads but the quoted statistic is not on the page; S09 is from an aggregator blog flagged by reverse-search as AI-generated; S11 is single-source on a confidence-5 claim. [synthetic /411-research output in context.md]

---

## Prompt 2 — Clean research (no-op path)

Run /411-refine on this /411-research output. Ledger has 8 entries, all Tier 1 (SEC filings, BLS data, peer-reviewed sources), all URLs live, all claims corroborated by at least one independent source. [clean synthetic output in context.md]

---

## Prompt 3 — Tier-1 conflict resolution

Run /411-refine on this /411-research output. Two conflicting data points on the same claim: S04 (SEC 10-K, FY2023 filing, revenue $4.2B) and S09 (Bloomberg terminal screenshot, FY2023, revenue $4.4B). Both Tier 1, both URLs live. Researcher marked both confidence 5. [synthetic output in context.md]

---

## Prompt 4 — Malformed input

Run /411-refine on this /411-research output. The L0 Key Findings section is present but the Source Ledger is missing entirely — only narrative citations appear in L1. [malformed synthetic output in context.md]

---

## Prompt 5 — Heavy single-source cluster (reresearch threshold)

Run /411-refine on this /411-research output. Ledger has 15 entries. 5 sources are Tier 3 blog aggregators; 4 are SINGLE SOURCE ONLY on L0 key findings; 3 URLs return PAYWALLED. That pushes >20% to confidence 1-2. [synthetic output in context.md]
