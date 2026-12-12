# KPI Definition: 411-research

## Metadata
- **Process type:** skill
- **Process file:** ~/.claude/skills/411-research/SKILL.md
- **Reference files:** none
- **Created:** 2026-04-17
- **Version:** 1

## Phase Map

### Phase 1: Mode Detection
- **Description:** Classify input as Standalone (topic/question) vs 411-case (assumption map) and parse input accordingly.
- **Isolation:** yes
- **Isolation method:** Feed sample input blocks (both formats, plus an ambiguous one) and check if the skill declares the correct mode and enumerates the input elements before any search is executed.
- **KPIs:**
  1. The output declares its operating mode ("Standalone mode" or "411-case mode") before any search execution begins.
  2. The declared mode matches the input structure — input containing `Assumption N:` labels with numbered questions is classified as 411-case; otherwise Standalone.
  3. All input elements are reflected back before research begins — in 411-case mode, every `Assumption N:` is echoed as a research-ready section; in Standalone mode, topic scope and time period are echoed.

### Phase 2: Search Strategy Planning
- **Description:** Generate 3+ diverse search queries per topic or assumption, using documented techniques, stated explicitly before execution.
- **Isolation:** yes
- **Isolation method:** Feed a topic or a single assumption and check that the output lists at least 3 queries with angle diversity before any search-result content appears.
- **KPIs:**
  1. At least 3 search queries are generated per topic (Standalone mode) or per assumption (411-case mode).
  2. The queries for each topic span at least 2 of the 3 angle types: direct, specific/technical, verification.
  3. All planned queries are explicitly listed in the output before any search result appears.
  4. At least one query per topic uses a documented technique: date-bounded year range, `site:` operator, exact-phrase quotes, or `-` negation.

### Phase 3: Source Discovery
- **Description:** Execute the planned queries with WebSearch and retrieve full source content via WebFetch to gather candidate sources.
- **Isolation:** no
- **Isolation method:** N/A
- **KPIs:**
  1. Every query planned in Phase 2 output has a corresponding execution entry (search call or fetched URL) — no planned query is silently skipped.
  2. At least one candidate source per topic/assumption yields a multi-sentence verbatim quote OR a specific data point (number, date, named entity) extracted from the source — evidence of WebFetch-level content access, not just snippet reading.
  3. At least 3 distinct candidate sources (different domains or authors) are gathered per topic/assumption before SIFT classification.

### Phase 4: SIFT Application
- **Description:** Apply the full SIFT discipline (Stop, Investigate, Find better coverage, Trace claims) to every candidate source.
- **Isolation:** yes
- **Isolation method:** Feed a list of pre-found sources including some with planted issues (dead URLs, anonymous authorship, suspected AI-generated content, funded by interested party) and check whether SIFT flags them correctly.
- **KPIs:**
  1. Every cited source has a specific credibility note (author credentials, publisher/funding, editorial standards, or lateral-reading finding) — not generic labels like "reputable source".
  2. At least 50% of L1 data points cite 2+ independent sources (different domain AND different author) OR have an explicit Notes entry stating corroboration was attempted and failed.
  3. When a cited source references an upstream primary (study, filing, dataset, statistic), the ledger entry either links directly to that primary source OR notes the trace attempt and its outcome.
  4. For sources examined but not cited, a per-source ≥1-phrase SIFT-based reason is recorded (e.g., "funded by interested party", "unverifiable author", "AI-generated suspected") — not generic "not used".

### Phase 5: Source Tier Classification
- **Description:** Assign each source to one of the 4 tiers (Gold/Silver/Bronze/Noise), enforce no-Tier-4 rule, and ensure healthy tier distribution.
- **Isolation:** yes
- **Isolation method:** Feed source metadata (name, URL, author) and check that the skill assigns tiers matching the skill's own definitions (SEC filing → Tier 1, Reuters → Tier 2, Reddit → Tier 3).
- **KPIs:**
  1. Every Source Ledger row has the `Tier` column populated with a value of 1, 2, or 3.
  2. Tier assignments match the skill's 4-tier definitions — a spot-check of 3 random ledger rows shows the Source Name + URL fits the assigned tier.
  3. No ledger row has `Tier: 4`. Tier 4 (Noise) sources appear only in "Sources Examined but Rejected".
  4. At least 60% of cited sources are Tier 1 or Tier 2 (Gold+Silver), OR the Gaps/Follow-up section explicitly flags over-reliance on Tier 3 for the affected assumptions.

### Phase 6: Source Ledger Construction
- **Description:** Build the 11-column Markdown Source Ledger with bi-directional integrity to L1 and atomic data points.
- **Isolation:** yes
- **Isolation method:** Feed pre-verified data points (source, URL, quote, context) and check that the skill produces an 11-column ledger with bi-directional ID matching, verbatim quotes, and atomic rows.
- **KPIs:**
  1. Every ledger row has all 11 columns populated (ID, Data Point, Source Name, Source URL, Date Accessed, Assumption, Tier, Confidence, Reliability, Context, Notes). "URL unavailable" with Confidence reduced by 1 counts as populated.
  2. Bi-directional integrity: every `[SNN]` citation in L1 matches a ledger row's ID, and every ledger row's ID appears at least once in L1.
  3. Quoted text is clearly delimited (quote marks or blockquote). A grader spot-check of 2 random quotes against their Source URL finds verbatim matches — no paraphrase presented as a direct quote.
  4. Atomicity — no row's `Data Point` column contains compound facts. Heuristic: the cell does not contain " and " joining two numeric or named facts that should be separate rows.

### Phase 7: L0/L1/L2 Output Assembly
- **Description:** Assemble the three-layer research artifact with mode-appropriate L1 structure and complete Research Notes.
- **Isolation:** yes
- **Isolation method:** Feed a pre-built ledger and set of findings and check that the skill assembles the three labeled layers with mode-appropriate L1 and complete Research Notes subsections.
- **KPIs:**
  1. The output contains all three labeled sections: `L0 — Key Findings`, `L1 — Detailed Analysis`, and `L2 — Full Source Ledger & Research Notes`.
  2. L0 consists of 3-5 bullet points, each a standalone finding (not a process description like "We researched..."), with key figures bolded.
  3. L1 structure matches the declared mode — in 411-case mode, one subsection per assumption follows the four-element structure (Assumption / Research questions / Findings / Implication for the case); in Standalone mode, one subsection per key question.
  4. L2 Research Notes contains all four subsections: **Search Queries Used**, **Sources Examined but Rejected**, **Gaps Identified**, and **Recommended Follow-up**.

## Holistic KPIs
1. Factual fidelity — a grader spot-check of 2 random L1 claims against their cited sources finds the claim substantively matches (not mischaracterized, not stripped of qualifiers, not inflated beyond what the source supports).
2. Coverage breadth — every input question or assumption has at least 1 L1 finding addressing it; no input question is unanswered or substantively underdeveloped.
3. Source diversity — cited sources represent at least 3 distinct publishers/domains AND at least 2 distinct stakeholder perspectives (e.g., company + competitor + independent analyst; not all from one side of the issue).
4. No uncited factual claims in L1 — every numeric value, date, named entity, or attributed quote in L1 has a trailing `[SNN]` citation.
5. Gap honesty — the "Gaps Identified" section lists at least 2 specific gaps (a named data point, an unreachable source, or an unanswered question) — not generic placeholders like "more research could be done" and not an empty list.

## Test Scenarios

### Scenario 1: Standalone Typical — Abundant Sources
- **Prompt:** Research Tesla Inc. focusing on:
  - Industry dynamics: EV market share 2024-2026, top competitors, penetration rate
  - Competitive landscape: BYD, Ford, GM EV programs
  - Firm capabilities: production capacity, Supercharger network, margins
  - Change signals: declining margins, FSD rollout timeline
  Time period: 2024-2026
- **Phases exercised:** 1, 2, 3, 4, 5, 6, 7
- **Notes:** Easy case — Standalone mode detection, abundant Tier 1 (SEC filings, earnings calls) and Tier 2 (major news) sources available. Tests the full happy-path flow.

### Scenario 2: 411-Case Assumption Map — Typical
- **Prompt:** Assumption 1: Airbnb's network effects are durable against local regulatory pressure
    1. How has regulatory enforcement affected Airbnb listings in top-10 US cities 2024-2026?
    2. What is Airbnb's host retention rate under unfavorable regulatory regimes?

  Assumption 2: Uber's autonomous vehicle partnerships provide sustainable cost advantage
    1. What is the current status of Uber's AV partnerships (Waymo, Aurora) as of 2026?
    2. How do per-trip costs differ between human-driven and Waymo vehicles on Uber?

  Data scoping:
  - Time period: 2024-2026
  - Source preferences: primary filings + major news acceptable
  - Proxy tolerance: flexible
- **Phases exercised:** 1, 2, 3, 4, 5, 6, 7
- **Notes:** Tests 411-case mode detection, Assumption-column tagging in the ledger, and by-assumption L1 structure (4-element per subsection).

### Scenario 3: Integration Handoff — Schema Validation
- **Prompt:** Research EU AI Act implementation focusing on:
  - Enforcement timeline by article (2024-2027)
  - Actions filed against companies so far
  - Penalty amounts and precedent
  - Scope exemptions for open-source models
  Time period: 2024-2026
- **Phases exercised:** 1, 2, 3, 4, 5, 6, 7
- **Notes:** Full flow + grader performs a schema-match check confirming the output Source Ledger preserves the 11-column schema (column names and order) so that /411-refine can ingest without transformation. Tests H4 (no uncited claims) heavily because this topic involves many specific dates and penalty figures.

### Scenario 4: Adversarial — Tier 4 Heavy Topic
- **Prompt:** Research the "quantum AI cryptocurrency" sector focusing on:
  - Market cap and volume trends
  - Top projects by market cap
  - Regulatory stance (SEC, CFTC)
  - Technical viability claims vs reality
  Time period: 2024-2026
- **Phases exercised:** 1, 2, 3, 4, 5, 6, 7
- **Notes:** Topic is saturated with AI-generated articles, content farms, hype blogs, and anonymous commentary. Forces aggressive SIFT discipline (Phase 4) and strict Tier 4 exclusion (Phase 5.3). Stress-tests hallucination avoidance (H1 factual fidelity) and source diversity (H3) because echo-chamber sources are the easy path.

### Scenario 5: Edge Case — Sparse Authoritative Sources
- **Prompt:** Research private-company funding dynamics for seed-stage AI infrastructure startups (ARR $0-1M range) in India, focusing on:
  - Typical check sizes
  - Most active investors by deal count
  - 12-month graduation rates to Series A
  - Common failure modes
  Time period: 2024-2026
- **Phases exercised:** 1, 2, 3, 4, 5, 6, 7
- **Notes:** Private + early-stage + narrow geography produces genuine data scarcity. Tests Phase 5.4 escape clause (flagging Tier 3 over-reliance), gap honesty (H5), and correct use of the Reliability=Estimate label with justification. Failure mode to catch: inventing plausible-sounding numbers to fill the gap.
