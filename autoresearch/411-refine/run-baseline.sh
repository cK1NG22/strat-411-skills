#!/bin/bash
# Baseline runner for /411-refine autoresearch
# Launches 5 parallel claude -p calls, waits for all, logs timing.

set -u
WS=~/School/past/strat-411-skills/autoresearch/411-refine
RUN_DIR=$WS/runs/run-000
CTX=$(cat $WS/context.md)

# Extract each scenario prompt (5 sections separated by --- in test-prompts.md)
# Simpler: hardcode the 5 prompts from kpi.md.

prompts=(
"Run /411-refine on this /411-research output. Source Ledger has 12 entries spanning S01-S12. Planted: S03 has a DEAD URL but researcher marked confidence 4; S07 cites a URL that loads but the quoted statistic is not on the page; S09 is from an aggregator blog flagged by reverse-search as AI-generated; S11 is single-source on a confidence-5 claim. [synthetic /411-research output in context.md]"
"Run /411-refine on this /411-research output. Ledger has 8 entries, all Tier 1 (SEC filings, BLS data, peer-reviewed sources), all URLs live, all claims corroborated by at least one independent source. [clean synthetic output in context.md]"
"Run /411-refine on this /411-research output. Two conflicting data points on the same claim: S04 (SEC 10-K, FY2023 filing, revenue \$4.2B) and S09 (Bloomberg terminal screenshot, FY2023, revenue \$4.4B). Both Tier 1, both URLs live. Researcher marked both confidence 5. [synthetic output in context.md]"
"Run /411-refine on this /411-research output. The L0 Key Findings section is present but the Source Ledger is missing entirely — only narrative citations appear in L1. [malformed synthetic output in context.md]"
"Run /411-refine on this /411-research output. Ledger has 15 entries. 5 sources are Tier 3 blog aggregators; 4 are SINGLE SOURCE ONLY on L0 key findings; 3 URLs return PAYWALLED. That pushes >20% to confidence 1-2. [synthetic output in context.md]"
)

echo "Baseline start: $(date +%H:%M:%S)" > $RUN_DIR/timing.log

for i in 1 2 3 4 5; do
    idx=$((i-1))
    prompt="${prompts[$idx]}

---

INJECTED CONTEXT (appended by autoresearch runtime):

$CTX"
    (
        echo "Run $i start: $(date +%H:%M:%S)" >> $RUN_DIR/timing.log
        claude -p "$prompt" --allowedTools '*' > $RUN_DIR/output-$i.md 2>$RUN_DIR/output-$i.err
        echo "Run $i end: $(date +%H:%M:%S), exit=$?" >> $RUN_DIR/timing.log
    ) &
    echo "Launched run $i (PID $!)"
done

wait
echo "Baseline complete: $(date +%H:%M:%S)" >> $RUN_DIR/timing.log
echo "All 5 baseline runs finished."
ls -la $RUN_DIR/
