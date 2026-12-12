# Test prompts for /411-reresearch autoresearch

These are extracted from kpi.md Test Scenarios. Autoresearch appends context.md at runtime so the skill can run end-to-end without HITL pauses.

---

## Prompt 1 — Normal mixed-failure case

Run /411-reresearch on this /411-refine output. The Verification Dashboard shows 4 failed sources: S04 (DEAD URL, conf 4→1), S07 (single-source vulnerability, conf 3), S14 (CLAIM NOT FOUND, conf 3→1), S19 (AI-CONTENT SUSPECTED, conf 2). Ledger max ID is S35. This is iteration 1. [Use the synthetic refine output from context.md Scenario 1.]

---

## Prompt 2 — Empty Verification Dashboard (no-op)

Run /411-reresearch on this /411-refine output. Verification Dashboard reports zero failed sources — all 35 entries verified at conf 3+ with no DEAD/CNF URLs and no AI flags. Ledger max ID is S35. Iteration 1. [Use the synthetic input from context.md Scenario 2.]

---

## Prompt 3 — Malformed ledger

Run /411-reresearch on this /411-refine output. The Verified Source Ledger is missing the "URL Status" column and the Verification Dashboard summary counts don't reconcile with the ledger rows. [Use the malformed synthetic output from context.md Scenario 3.]

---

## Prompt 4 — All failures same type (strategy diversity stress)

Run /411-reresearch on this /411-refine output. All 5 failed sources (S04, S07, S11, S22, S28) share the same failure reason: DEAD URL. None of the 5 original URLs resolve. Ledger max ID is S35. Iteration 1. [Use the synthetic input from context.md Scenario 4 — 5 sources differ by claim type: market stat / SEC / BLS / social / scholarly.]

---

## Prompt 5 — Iteration 3 residual

Run /411-reresearch on this /411-refine output. This is iteration 3 — prior Replacement Maps are present showing S04, S14, S19 still unresolved after two prior attempts. Convergence dashboard from iteration 2 shows 4 of 6 pass criteria failing. Ledger max ID now S42. [Use the synthetic input from context.md Scenario 5.]
