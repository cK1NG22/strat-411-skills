# /411-refine Autoresearch — Progress Log

## Session 2026-04-17 (baseline + iter-1 staged)

### Baseline (run-000)
- **Combined score:** 0.572 (phase 0.494, holistic 0.650)
- **Run time:** 4m 30s wall, 5 parallel claude -p invocations
- **Weakest items:**
  - Phase 2 KPI 2 (CONFIRMED needs on-page evidence) — 0/4
  - Phase 6 KPI 4 (.docx handoff structure) — 0/3
- **5 failure patterns identified by grader:**
  1. Executive-summary-only rendering (outputs 1 & 5 — ~40% of phase KPI misses)
  2. Nonstandard URL Status labels ("403 BLOCKED", "TIMEOUT", "MALFORMED" instead of the 5-enum)
  3. Reliability label incoherence (Verified + 403 on same row)
  4. Rubber-stamped URL status (output 3 trusted researcher claim, skipped WebFetch)
  5. .docx handoff never rendered in parseable structure

### Iteration 1 (executed + KEPT 2026-04-17 15:06)
- **Target:** Pattern #1 (executive-summary-only rendering)
- **Atomic change:** 8-line Rendering Contract paragraph before `### I. Verification Dashboard`.
- **Result:** combined **0.572 → 0.827** (phase 0.494→0.854, holistic 0.650→0.800). **Δ +0.255.**
- **Pattern #1 eliminated.** All 5 outputs now render 7 sections inline; output-4 correctly stayed terse on halt path. Output sizes: 2.4→16.5KB, 13→15.9KB, 10.2→10.6KB, 3.6→5KB, 1.6→12.5KB.
- **Backup:** `backups/SKILL.md.iter-001`
- **Compliance:** 13/13 maintained.

## Next iteration targets (iter-2 candidate)

Weakest remaining KPIs:
1. **Phase 2 KPI 2 — CONFIRMED needs on-page evidence** — 0/4 (anchor drag). Skill marks URLs CONFIRMED based on corroboration from *other* URLs, not on verifying the *cited* URL resolves with the quoted number.
2. **Phase 2 KPI 1 — 5-enum URL Status labels** — 1/4. Skill invents labels ("403 BLOCKED", "TIMEOUT", "PARTIAL", "NOT FETCHED") instead of mapping to CONFIRMED/DEAD/PAYWALLED/CLAIM NOT FOUND/REDIRECTED.
3. **Holistic 4 — Reliability coherence** — 3/5. Verified + DEAD/PAYWALLED coexisting (corroboration keeps overriding the hard rule).
4. **Holistic 3 — Dashboard-Ledger numeric reconciliation** — 3/5. Tier distribution / AI flag counts mis-sum.

Suggested atomic edit for iter-2: strengthen Step 1 (URL Verification) to say "CONFIRMED means the cited URL itself resolves and the quoted data point appears on that page. Corroboration from a different URL is a Step 2 concern (Cross-Reference Check) and does NOT convert a failed cited-URL fetch into CONFIRMED." Plus append the 5 allowed URL Status values as a literal enum block so drift labels don't creep in.

Est. 2-4 more iterations to ≥90% phase KPIs. Backups at `backups/` (baseline + iter-001).

## How to continue the loop

Manual one-iteration run:
```bash
~/School/past/strat-411-skills/autoresearch/411-refine/run-iteration.sh
```
Then spawn a grader subagent with the same protocol used in run-000 (KPI mode, reads kpi.md + context.md, writes grading.json), record the resulting phase/holistic/combined scores to results.tsv, and decide keep vs rollback (restore from `backups/SKILL.md.baseline` on regression).

Autonomous continuation via `/loop 8m "run the next autoresearch iteration for /411-refine: (1) bash ~/School/past/strat-411-skills/autoresearch/411-refine/run-iteration.sh, (2) spawn grader agent, (3) record score in results.tsv, (4) decide keep/discard per loop-protocol.md"` — expect ~8 min per iteration, 10-20 iterations to reach phase KPIs ≥90%.

## Cost/time envelope

- 1 iteration ≈ 5 parallel claude -p calls (~4-6 min each) + grader agent (~3 min) = **~8-10 min wall**
- Reaching 90% phase KPI: estimated 10-20 iterations = **1.5-3 hours**
- API cost: rough estimate **$50-200** for full convergence depending on model + rate limits
