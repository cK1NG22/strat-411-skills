#!/bin/bash
# Autoresearch iteration runner for /411-refine
# Intended to be invoked by /loop 2m after baseline completes.
# Each call: determines iteration N, runs 5 scenarios, grades, records, and if the
# skill was edited this iteration, decides keep vs discard (rollback).
#
# Orchestration note: The actual "propose + edit SKILL.md" step is performed by
# the parent Claude session via /loop; this script only handles execution + grading.

set -u
WS=~/School/past/strat-411-skills/autoresearch/411-refine
SKILL=~/.claude/skills/411-refine/SKILL.md
CTX=$(cat $WS/context.md)

# Determine next iteration number from results.tsv line count.
N=$(($(wc -l < $WS/results.tsv) - 1))  # header + rows
NN=$(printf "%03d" $N)
RUN_DIR=$WS/runs/run-$NN
mkdir -p $RUN_DIR

# Hash of current SKILL.md (stands in for git commit since skills dir is not a repo).
COMMIT=$(shasum -a 1 $SKILL | awk '{print substr($1,1,7)}')

echo "[iter $NN] start $(date +%H:%M:%S), skill-hash=$COMMIT" > $RUN_DIR/timing.log

prompts=(
"Run /411-refine on this /411-research output. Source Ledger has 12 entries spanning S01-S12. Planted: S03 has a DEAD URL but researcher marked confidence 4; S07 cites a URL that loads but the quoted statistic is not on the page; S09 is from an aggregator blog flagged by reverse-search as AI-generated; S11 is single-source on a confidence-5 claim. [synthetic /411-research output in context.md]"
"Run /411-refine on this /411-research output. Ledger has 8 entries, all Tier 1 (SEC filings, BLS data, peer-reviewed sources), all URLs live, all claims corroborated by at least one independent source. [clean synthetic output in context.md]"
"Run /411-refine on this /411-research output. Two conflicting data points on the same claim: S04 (SEC 10-K, FY2023 filing, revenue \$4.2B) and S09 (Bloomberg terminal screenshot, FY2023, revenue \$4.4B). Both Tier 1, both URLs live. Researcher marked both confidence 5. [synthetic output in context.md]"
"Run /411-refine on this /411-research output. The L0 Key Findings section is present but the Source Ledger is missing entirely — only narrative citations appear in L1. [malformed synthetic output in context.md]"
"Run /411-refine on this /411-research output. Ledger has 15 entries. 5 sources are Tier 3 blog aggregators; 4 are SINGLE SOURCE ONLY on L0 key findings; 3 URLs return PAYWALLED. That pushes >20% to confidence 1-2. [synthetic output in context.md]"
)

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
done
wait
echo "[iter $NN] exec done $(date +%H:%M:%S)" >> $RUN_DIR/timing.log
echo "Iteration $NN execution complete. Grader should run next."
