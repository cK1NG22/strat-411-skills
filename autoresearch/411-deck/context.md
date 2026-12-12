# Context for /411-deck autoresearch runs

## Who the user is

Carter King — BYU Marriott School strategy student (STRAT-411). Non-technical. Uses the /411-case pipeline to analyze business cases for coursework and case competitions. The output of each case is a .pptx deck graded by a TA.

## What the user wants

A clean, TA-ready .pptx generated from the handoff spec produced by /411-case Phase 6. No visual fanciness — consulting-style simple formatting using Basic Slide Template.pptx.

## Pre-approved answers for HITL gates

### Phase 1 Step 3 — "Ready to build?" confirmation
Respond: "Yes, proceed. The argument flow looks right."

### Phase 2 Step 4 — "Does this layout plan look right?" approval
Respond: "Approved. Proceed to production."

### Any validation-gap prompt ("spec has missing fields in slide N")
Respond: "Report the gaps in your final QA output, but do your best to produce the deck with what's available. Flag each gap by slide number." — EXCEPT when the spec is missing frontmatter required for structural slides (case_name, recommendation_format, structure), in which case: "Stop — this is a fatal spec defect. Report it and halt."

### Any ambiguity about strategic intent
Respond: "This skill never infers strategic intent. Stop and flag the ambiguity by slide number with the specific strategic question that needs resolution. Do not guess."

## Output expectations

- Final .pptx written to a path under `~/Claude/` (never `~/Desktop/`)
- Final report must include: slide count, passed/failed QA checks, auto-fixes applied, absolute output path
- Any fatal spec defect halts production with a clear "halted because X" message, not a partial deck

## Constraints

- No decorative backgrounds, theme colors, or fancy fonts — Basic Slide Template.pptx is the only base
- Python-pptx implementation must follow the project's known-good patterns (superscripts, shape defaults) — these are in the feedback memories and encoded in KPI 3.5
- Source lines must never reference internal tools ("see 411-refine dashboard") — this is a class deck, not an internal artifact
- Fiscal year references must match the case time period from the spec's frontmatter
