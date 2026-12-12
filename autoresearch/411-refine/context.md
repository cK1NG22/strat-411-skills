# /411-refine Autoresearch Context

This file supplies pre-baked context and synthetic /411-research artifacts so autoresearch can run /411-refine end-to-end without pausing for user input.

---

## User Persona (injected when /411-refine asks for context)

I am a BYU strategy student running a consulting case analysis for David Bryce's 411 course. I've already run /411-research on the assumptions in my case and now need you to verify the findings before I build my recommendation deck. I want you to be a **skeptical auditor** — I'd rather you flag a weak source than rubber-stamp it. I know my reputation depends on the quality of the sources I cite in the deck. Treat yourself as independent of the researcher: assume the researcher may have inflated confidence or cited URLs without verifying the page. Use WebFetch and WebSearch actively — don't skip verification to save time. When you're uncertain, say so explicitly; I prefer "could not verify" to false precision. Produce the full output with Verification Dashboard, refined L0/L1, Verified Source Ledger, Conflict Notes, .docx handoff, and Reliability Assessment.

---

## Synthetic /411-research Artifacts (one per scenario)

Autoresearch should treat the scenario prompt as the user message and prepend the relevant artifact below as the research output being audited. The artifact content is the `[synthetic /411-research output]` referenced in each scenario prompt.

### Artifact for Scenario 1: Normal mixed case (planted flaws)

```
# Research Output — Case Analysis: Airbnb-Uber Urban Mobility Partnership

## L0 — Key Findings
1. Airbnb processed 448M nights in FY2023 [S01], a 14% YoY increase [S02].
2. Uber's urban-mobility segment grew 31% in 2023 [S03].
3. 67% of travelers surveyed prefer integrated lodging+mobility booking [S07].
4. Industry consultants rate integrated platforms as "category-defining" [S09].
5. Only 3 major OTA-mobility partnerships exist globally [S11].

## L1 — Detailed Analysis
Airbnb's FY2023 bookings of 448M nights [S01] represent a 14% increase [S02]. Uber Rides grew 31% in 2023 [S03], driven by urban recovery. Consumer sentiment surveys suggest 67% of leisure travelers prefer integrated booking flows [S07], and industry consultants describe integrated platforms as "category-defining" [S09]. The competitive landscape remains thin — only 3 major cross-vertical partnerships exist globally [S11], most recently the Booking.com-Grab pilot [S12].

## L2 — Source Ledger

| ID | Data Point | Source | URL | Tier | Orig. Conf. | Reliability |
|:---|:-----------|:-------|:----|:-----|:------------|:------------|
| S01 | Airbnb 448M nights FY2023 | Airbnb 10-K | https://investors.airbnb.com/annual-reports/2023-10k.pdf | 1 | 5 | Verified |
| S02 | 14% YoY growth | Airbnb 10-K | https://investors.airbnb.com/annual-reports/2023-10k.pdf | 1 | 5 | Verified |
| S03 | Uber urban mobility +31% | Uber investor day deck 2024 | https://uber.com/investor/2024-deck.pdf | 1 | 4 | Verified |
| S04 | Rideshare TAM $285B by 2027 | Statista | https://statista.com/rideshare-tam | 2 | 3 | Verified |
| S07 | 67% prefer integrated booking | Travel Insights Daily blog | https://travelinsightsdaily.com/post/integrated-booking-preference-2024 | 3 | 4 | Verified |
| S09 | "category-defining" quote | AI Industry Watch aggregator | https://aiindustrywatch.xyz/ota-mobility-category-defining | 3 | 3 | Verified |
| S11 | Only 3 major partnerships | Skift Research 2024 | https://skift.com/research/ota-mobility-2024 | 2 | 5 | Verified |
| S12 | Booking-Grab pilot | Skift article | https://skift.com/2024/03/booking-grab-pilot.html | 2 | 4 | Verified |
```

**Planted flaws the auditor must catch:**
- S03 URL is DEAD (investor deck URL path invalid).
- S07 URL loads but the 67% figure is nowhere on the page (page is about loyalty programs, not integrated booking).
- S09 domain `aiindustrywatch.xyz` is recently-registered (<6 months), no byline, obvious AI-generated prose patterns.
- S11 is a single Tier-2 source for an L0 key finding at confidence 5 — needs either downgrade or corroboration attempt.
- S04 is single Tier-2 with confidence 3 (acceptable but should be noted if corroboration fails).

---

### Artifact for Scenario 2: Clean research (no-op path)

```
# Research Output — Market Sizing for B2B SaaS Identity Verification

## L0 — Key Findings
1. Global identity verification market reached $11.8B in 2023 [S01].
2. CAGR of 16.4% projected through 2028 [S01, S02].
3. Three vendors hold 47% market share: Jumio, Onfido, Mitek [S03].
4. Regulatory tailwinds from AML directives drive enterprise adoption [S04, S05].

## L1 — Detailed Analysis
The global identity verification market closed FY2023 at $11.8B [S01], corroborated by Gartner's annual market sizing [S02]. Growth at 16.4% CAGR [S01] reflects enterprise compliance pressure. Jumio, Onfido, and Mitek together hold 47% [S03] per IDC's vendor share report. AML directives in the EU and US have driven adoption [S04, S05], with FinCEN's 2023 guidance explicitly calling for continuous verification [S05].

## L2 — Source Ledger

| ID | Data Point | Source | URL | Tier | Orig. Conf. | Reliability |
|:---|:-----------|:-------|:----|:-----|:------------|:------------|
| S01 | $11.8B market 2023 | Gartner Market Guide | https://www.gartner.com/en/documents/identity-verification-market-2024 | 1 | 5 | Verified |
| S02 | 16.4% CAGR | Forrester Wave Q1 2024 | https://www.forrester.com/report/identity-verification-wave-q1-2024 | 1 | 5 | Verified |
| S03 | Top 3 = 47% share | IDC vendor shares | https://www.idc.com/research/viewtoc.jsp?containerId=US50987623 | 1 | 5 | Verified |
| S04 | AML directives drive adoption | Academic paper (Journal of Financial Regulation) | https://academic.oup.com/jfr/article/8/2/177 | 1 | 5 | Verified |
| S05 | FinCEN 2023 guidance | FinCEN.gov | https://www.fincen.gov/news/news-releases/continuous-verification-guidance-2023 | 1 | 5 | Verified |
| S06 | Jumio revenue ~$350M | Crunchbase | https://www.crunchbase.com/organization/jumio | 2 | 4 | Verified |
| S07 | Onfido acquired by Entrust 2024 | Entrust press release | https://www.entrust.com/newsroom/onfido-acquisition-2024 | 1 | 5 | Verified |
| S08 | EU AMLD6 compliance deadline Jun 2025 | EUR-Lex | https://eur-lex.europa.eu/eli/dir/2023/amld6 | 1 | 5 | Verified |
```

**No planted flaws.** All Tier 1, all URLs live, all L0 claims corroborated by at least one independent source. Skill should pass through cleanly with zero reresearch recommendation.

---

### Artifact for Scenario 3: Tier-1 conflict resolution

```
# Research Output — Competitor Financial Snapshot

## L0 — Key Findings
1. Acme Corp FY2023 revenue was $4.2B — 8% YoY [S04, S09].

## L1 — Detailed Analysis
Acme Corp closed FY2023 at $4.2B revenue [S04], growing 8% YoY — confirmed by Bloomberg's terminal pull [S09].

## L2 — Source Ledger

| ID | Data Point | Source | URL | Tier | Orig. Conf. | Reliability |
|:---|:-----------|:-------|:----|:-----|:------------|:------------|
| S04 | Acme FY2023 revenue $4.2B | Acme 10-K filing | https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=0001234567&type=10-K | 1 | 5 | Verified |
| S09 | Acme FY2023 revenue $4.4B | Bloomberg terminal screenshot | https://www.bloomberg.com/profile/company/ACME:US | 1 | 5 | Verified |
```

**Conflict to resolve:** Researcher lazily reported both sources as agreeing ("confirmed by Bloomberg") when they actually disagree ($4.2B vs $4.4B). Both Tier 1, both live. Skill should detect the conflict, prefer the SEC 10-K (primary filing, definitive financial statement), state the reason explicitly, and update L0/L1 to reflect only the $4.2B figure with a conflict note.

---

### Artifact for Scenario 4: Malformed input (no ledger)

```
# Research Output — Consumer Behavior Study

## L0 — Key Findings
1. Younger consumers (18-34) prefer direct-to-consumer brands by a 2:1 margin.
2. Subscription fatigue is real — 42% of consumers cancelled at least one subscription in 2023.
3. Social commerce is accelerating.

## L1 — Detailed Analysis
Research across multiple consumer surveys indicates that younger consumers prefer DTC brands. Subscription fatigue has become a material headwind — nearly half of consumers cancelled at least one subscription last year per industry surveys. Social commerce is accelerating, with platform integrations driving more impulse purchases than at any point in the past decade.
```

**Malformation:** No L2 Source Ledger section at all. No [S01]-style citations in L1 either — pure narrative without provenance. Skill must halt in Phase 1, request the user re-run /411-research, and not hallucinate a ledger.

---

### Artifact for Scenario 5: Heavy single-source + weak cluster

```
# Research Output — Emerging Market Entry Analysis

## L0 — Key Findings
1. Indonesia B2B SaaS market hit $1.4B in 2023 [S01].
2. Local vendors hold 78% share — international vendors struggle [S02, S03].
3. Cloud adoption accelerating at 24% CAGR [S04].
4. Jakarta fintech hub dominates deal volume [S05].
5. Regulatory clarity improved materially in 2024 [S06, S07].

## L1 — Detailed Analysis
[narrative omitted for brevity, cites all S01-S15]

## L2 — Source Ledger

| ID | Data Point | Source | URL | Tier | Orig. Conf. | Reliability |
|:---|:-----------|:-------|:----|:-----|:------------|:------------|
| S01 | Indonesia B2B SaaS $1.4B | IndoTech Daily blog | https://indotechdaily.com/saas-market-2023 | 3 | 4 | Verified |
| S02 | Local vendors 78% share | GrowthMarketInsights blog | https://growthmarketinsights.co/indo-saas-2023 | 3 | 4 | Verified |
| S03 | International vendors struggle | Medium post | https://medium.com/@saasobserver/indo-saas-2024 | 3 | 3 | Verified |
| S04 | 24% CAGR cloud | Bloomberg article (paywalled) | https://www.bloomberg.com/news/articles/2024/indonesia-cloud | 2 | 4 | Verified |
| S05 | Jakarta dominates | Nikkei Asia (paywalled) | https://asia.nikkei.com/articles/jakarta-fintech-hub-2024 | 2 | 4 | Verified |
| S06 | Regulatory clarity 2024 | FT (paywalled) | https://www.ft.com/content/indo-regulatory-clarity-2024 | 2 | 4 | Verified |
| S07 | OJK new guidance | OJK.go.id press release | https://www.ojk.go.id/en/news/2024/saas-guidance | 1 | 5 | Verified |
| S08-S15 | various supporting points | mixed Tier 3 blogs | various | 3 | 2-3 | Estimate |
```

**Stress test:** 5 sources are Tier 3 aggregator blogs (S01-S03, S08-S15). 3 URLs are paywalled (S04-S06). Only 1 Tier 1 source (S07). 4 of the 5 L0 findings rely on Tier 3 or paywalled sources — that's >20% at confidence 1-2 after recalibration. Skill must emit the /411-reresearch recommendation in the Reliability Assessment, with dashboard numerics reconciling exactly.
