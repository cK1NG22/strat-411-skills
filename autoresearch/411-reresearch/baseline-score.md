# Baseline Score — /411-reresearch

**Date:** 2026-04-17
**Run directory:** `runs/run-000/`
**Mode:** KPI (two-layer)

## Summary

| Metric | Value |
|---|---|
| **Combined score** | **0.993** |
| Phase score | 0.987 |
| Holistic score | 1.000 |
| Weakest layer | phase |
| Weakest item | Phase 2 KPI 2 — "At least 50% of P1 failures have 2 or more strategies listed" (pass rate 0.67 = 2/3 exercised outputs) |

## Per-phase scores

| Phase | Name | Score |
|---|---|---|
| 1 | Failure Triage | 1.00 |
| 2 | Strategy Selection | 0.92 |
| 3 | Targeted Search Execution | 1.00 |
| 4 | Replacement Mapping | 1.00 |
| 5 | UNFILLABLE Declaration | 1.00 |
| 6 | Compile Output | 1.00 |

## Holistic KPIs

All 5 passed 5/5:
1. Recovery rate ≥60% iter 1 / ≥80% iter 3 — PASS
2. Strategy differentiation (≥2 distinct when 3+ failures) — PASS
3. Loop termination discipline (iter 3 Residual Risk, no iter 4) — PASS
4. Output format fidelity — PASS
5. No-op correctness on empty input — PASS

## Per-scenario breakdown

| Output | Phase pass/total | Holistic pass/total |
|---|---|---|
| output-1 (mixed failure) | 22/22 | 5/5 |
| output-2 (no-op) | 7/7 | 5/5 |
| output-3 (malformed) | 4/4 | 5/5 |
| output-4 (5 DEAD URLs) | 14/15 | 5/5 |
| output-5 (iter 3 residual) | 22/22 | 5/5 |

## Only failure

Scenario 4's Replacement Map lists only **Lateral Source Discovery** in the "Strategy Used" column for S04 (the lone P1). The Research Notes narrate a "secondary cross-check" but the matrix strategy isn't named in the Map row itself. Phase 2 KPI 2 requires the Replacement Map (not Research Notes) to name ≥2 strategies on P1 failures.

## Interpretation

Baseline is near-ceiling (99.3%). The loop has a narrow target: tighten the SKILL.md contract so P1 Replacement Map rows must enumerate ≥2 matrix strategies by name (not offload to narrative prose). One atomic edit should close the gap.

## Sample evidence

- Scenario 1 (S04 — Market size replacement): Real Gartner figure ($247.2B) via SaaStr-quoted forecast + Gartner Market Share Alert. Two strategies used (Lateral Discovery + Domain-Specific DB), both named in the Map row.
- Scenario 5 (iteration 3): Residual Risk section present at line 212, all 3 sources UNFILLABLE with strategies/why/impact/rewrite fields, verdict CONVERGED WITH CAVEATS.
