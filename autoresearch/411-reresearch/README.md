# Autoresearch Workspace — /411-reresearch

**Target skill:** `~/.claude/skills/411-reresearch/`
**Set up:** 2026-04-17
**Status:** Ready to run baseline (Phase 1 Step 7) — not yet started.

## Files

- `kpi.md` — 6 phases, 22 phase KPIs, 5 holistic KPIs, 5 test scenarios
- `context.md` — HITL pre-baked answer + synthetic `/411-refine` inputs per scenario
- `test-prompts.md` — the 5 prompts extracted from kpi.md (autoresearch will append context.md at runtime)
- `results.tsv` — empty; autoresearch appends one row per iteration
- `runs/run-000/` — baseline output directory (empty until baseline executes)

## How to run

From a fresh Claude Code session:

```
/autoresearch 411-reresearch
```

The skill will:
1. Detect this workspace is set up (kpi.md + context.md + test-prompts.md present)
2. Ask you to confirm the KPI file → you say "use this"
3. Ask you to confirm the HITL context → you say "use this"
4. Run the baseline — spawns 5 subagent invocations of `claude -p "<prompt>"` with the skill available. Scenarios 1 & 4 will trigger live WebSearch/WebFetch and take several minutes each.
5. Report baseline score per phase + holistic
6. Ask you to confirm launching the autonomous loop

For Phase 2 (autonomous loop), autoresearch expects to run on `/loop 2m` — every 2 minutes trigger the next iteration. Stop conditions: 100% score, 3 consecutive discards, or user interrupt.

## Constraints from plan

- Preserve the `references/` split — do not fold reference content back into SKILL.md
- Respect the 3-iteration hard cap (holistic KPI #3 tests termination discipline)
- Baseline state: 12/13 compliance pass, SKILL.md 173 lines, no prior run

## Expected cost

- Baseline: 5 subagent runs × ~2-10 min each (scenarios 1, 4 are slow; 2, 3, 5 are fast logic/format tests) → ~15-30 min
- Per iteration: another 5 subagent runs + grader pass → ~15-30 min/iteration
- Typical convergence: 5-15 iterations → multi-hour wall-clock
