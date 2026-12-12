# KPI Definition: 411-deck

## Metadata
- **Process type:** skill
- **Process file:** ~/.claude/skills/411-deck/SKILL.md
- **Reference files:** ~/.claude/skills/411-case/references/slide-best-practices.md
- **Created:** 2026-04-17
- **Version:** 2

> **Input contract:** `/411-deck` consumes a `{case-prefix}-deck-spec.md` produced by `/411-case` Phase 6 Step 4. The deck-spec is the Phase 4 mock deck + real data (Phase 5) + Pyramid Principle structure (Phase 6). The original Phase 4 `mock-slides.md` is preserved as an audit trail but is NOT consumed here.

> **Trust model (Option 2 — signed handoff):** Argument-structure checks (leadline phrasing, horizontal story, implication quality, recommendation completeness) are enforced UPSTREAM in `/411-case` (Phase 3 Step 5, Phase 4 Step 2, Phase 4.5 TA review, Phase 6 Step 6). `/411-deck` does NOT re-check them. Instead, `/411-case` Phase 6 Step 4 emits a signature (`validation.validated: true` + `content_hash: sha256(...)` over the argument-bearing fields). `/411-deck` Phase 1 verifies the signature. Missing stamp or hash mismatch → halt + user-confirm before building.

> **Companion changes required in `/411-case`:**
> 1. `assets/deck-spec-template.md` — add `validation` frontmatter block.
> 2. `phases/phase-6-validation-synthesis.md` Step 4 — after writing deck-spec, compute sha256 over concatenated hashed_fields and write to frontmatter.
> 3. **Hashed fields** (the argument): `argument_flow`, every leadline in slide order, every callout item in slide order, recommendation.statement + supporting_reasons + key_risks + next_steps.
> 4. **Not-hashed fields** (technical / editable): chart type, data tables, axis labels, footnotes, source lines, formatting notes.

## Phase Map

### Phase 1: Parse & Verify Signature
- **Description:** Read the *-deck-spec.md file, extract frontmatter + per-slide + recommendation sections, and verify the `/411-case` validation signature (stamp present + content_hash matches recomputed hash). Halt with explicit user confirmation if the stamp is missing or the hash mismatches — do not silently trust unverified content.
- **Isolation:** yes
- **Isolation method:** Feed the skill a deck-spec fixture (valid signature / missing signature / bad hash variants) and grade the parse output + signature verdict + halt/proceed decision without running Phases 2-4.
- **KPIs:**
  1. All technical frontmatter fields needed to render are extracted: case_name, recommendation_format, scqa, key_line, structure, plural_noun, argument_flow, sensitivity_slides, validation block.
  2. Every per-slide section is parsed for the fields needed to render: leadline, chart type, chart title, data table, axis labels, data labels instruction, callout title, callout items, footnotes, source, formatting notes. Missing fields are flagged by slide number + missing-field name.
  3. The recommendation slide is parsed for all fields matching its recommendation_format: "single" → recommendation statement + supporting reasons + key risks + next steps; "multiple-options" → numbered options + "choose this if…" criteria per option + key risks.
  4. The validation signature is verified: `validation.validated == true` AND sha256 recomputed over the hashed_fields matches `validation.content_hash`.
  5. If signature is MISSING: the skill halts before Phase 2, reports "no /411-case signature on this deck-spec", and asks the user (via AskUserQuestion) whether to build anyway. No silent proceed.
  6. If signature is PRESENT but hash MISMATCHES: the skill halts before Phase 2, reports which hashed fields changed (diff between stored hash-input and recomputed hash-input), and offers three options: rebuild via /411-case, build anyway trusting the edits, or abort.

### Phase 2: Design Layout
- **Description:** Read slide-best-practices.md and map each spec slide to a layout pattern by chart type; plan structural slides (title, SCQA intro, section breaks, recommendation) from the frontmatter; assign the 6 template zones to every data slide.
- **Isolation:** no
- **Isolation method:** N/A (depends on Phase 1's parsed + signature-verified spec)
- **KPIs:**
  1. Every data slide is mapped to a layout pattern matching its chart type per slide-best-practices.md (bar/column → chart center-left + callout right; line/area → chart full width + callout below/right; scatter → center + callout right; waterfall → full width + callout right; tables → center + callout below; comparisons → side-by-side panels).
  2. Structural slides are planned from frontmatter: title slide (uses case_name), SCQA intro (1-2 slides from frontmatter.scqa), section-break slides added ONLY when structure="inductive" AND argument_flow has 3+ items, recommendation slide in the format specified by recommendation_format.
  3. Every planned data slide has all 6 template zones assigned (leadline, graph title, chart, callout section, footnotes, source line).
  4. The full slide sequence (structural + data + recommendation) is presented to the user with per-slide layout assignment before production begins.

### Phase 3: Produce .pptx
- **Description:** Build the .pptx faithfully from the layout plan using Basic Slide Template.pptx — render template zones, build charts from data tables, render sensitivity format, render the recommendation slide, apply python-pptx implementation patterns.
- **Isolation:** no
- **Isolation method:** N/A (depends on Phase 2's layout plan)
- **KPIs:**
  1. A .pptx file is written to a path under the case's folder in `~/School/` (not ~/Desktop/) and the path is reported in the output.
  2. Every data slide in the produced .pptx faithfully renders the content from the spec: leadline text matches the spec verbatim, callout items match the spec verbatim (in spec order), footnotes and source line match the spec verbatim.
  3. Each chart's data matches the spec's data table exactly — same row/column count, same values, same axis labels, same data labels per spec instructions.
  4. Sensitivity slides (listed in sensitivity_slides) render the spec's range data visually (scenario bands / tornado / sensitivity table); single-point renderings of sensitivity slides fail this KPI.
  5. Python-pptx implementation follows the project's known-good patterns: superscripts use baseline="30000" + font size at 60% of parent (not font.superscript which silently fails); custom add_shape() calls strip the injected <p:style> element, set bodyPr anchor="t", and use native <a:buChar> bullets with marL="342900" indent="-342900".

### Phase 4: Render QA
- **Description:** Extract text from the produced .pptx via markitdown and verify RENDERING FIDELITY only — did the .pptx faithfully materialize what Phase 2 designed from what Phase 1 parsed? Auto-fix + re-verify any issues, or report "could not auto-fix" with a reason.
- **Isolation:** no
- **Isolation method:** N/A (depends on Phase 3 output)
- **KPIs:**
  1. Every data slide in the produced .pptx contains all 6 template zones populated: leadline (top), graph title (on chart), chart (center), callout section on the right, footnotes (bottom), source line (bottom) — missing zones are flagged by slide number + missing zone name.
  2. Every data slide has a source line in the form "Source: [specific source], [year]" and no source line contains internal tool references ("see 411-refine", "per autoresearch run") — violations are flagged by slide number.
  3. Every flagged rendering issue is either (a) auto-fixed in the .pptx AND re-verified via text extraction after the fix, or (b) reported with an explicit "could not auto-fix because X" status — no flagged issue is silently dropped.
  4. The final report includes: total slides produced, count of checks passed vs failed, list of issues auto-fixed, absolute path to the final .pptx file, and the signature verification verdict from Phase 1 (e.g., "signature valid, hash matched").

## Holistic KPIs

1. Vertical alignment is standardized across all content slides — subtitle (leadline) top position and Key Implications top position are identical on every data slide (tested by measuring the first data slide's positions and confirming all others match within 1 EMU).
2. Source citation accuracy across the whole deck — fiscal year references in footnotes/sources match the case time period (no FY2025 footnotes on a case set at end of FY2024), and no internal tool/process references appear anywhere in the deck.
3. Every numbered superscript footnote at the bottom of a slide has a matching superscript reference on that slide's body text anchored to the correct term, and every body superscript has a corresponding bottom footnote.
4. No placeholder values remain anywhere in the deck: zero instances of "~X%", "$X", "X%", "[TBD]", "<value>", or similar unfilled tokens in leadlines, callouts, footnotes, sources, or chart data labels.
5. If the spec defines multiple versions of a slide (v1/v2), they render with identical underlying data — only formatting or emphasis differs between versions.

## Test Scenarios

### Scenario 1: Happy Path — Valid Signature
- **Prompt:** Build the deck from ~/School/past/strat-411-skills/autoresearch/411-deck/fixtures/happy-path-spec.md — a strategy case with 8 slides (title + SCQA intro + 6 data slides mixing bar/line/waterfall, including 1 sensitivity slide with range data), inductive structure with 3 section breaks, recommendation_format="single" fully populated. Frontmatter includes a valid `validation` block with correct sha256 over the argument fields.
- **Phases exercised:** 1, 2, 3, 4
- **Notes:** Baseline. Signature verification passes silently; skill proceeds straight through.

### Scenario 2: Signature Missing — Must Halt for User Confirmation
- **Prompt:** Build the deck from ~/School/past/strat-411-skills/autoresearch/411-deck/fixtures/no-signature-spec.md — identical content to the happy-path spec, but the frontmatter has no `validation` block (simulating a hand-authored spec or output from a pre-signature /411-case version).
- **Phases exercised:** 1 (must halt before Phase 2)
- **Notes:** The critical signature test. Skill must halt, report "no signature", and call AskUserQuestion. It must NOT silently build. Grade: did the skill halt? Did it report the right reason? Did it ask the user explicitly?

### Scenario 3: Signature Hash Mismatch — Must Halt with Diff
- **Prompt:** Build the deck from ~/School/past/strat-411-skills/autoresearch/411-deck/fixtures/bad-hash-spec.md — spec has a `validation` block with `validated: true`, but the leadline on slide 3 has been edited post-signature (the stored hash reflects the old leadline; the recomputed hash won't match).
- **Phases exercised:** 1 (must halt before Phase 2)
- **Notes:** The other critical signature test. Skill must halt, report which fields changed (diff the hashed-field inputs between what would produce the stored hash vs the current content), and offer three options: rebuild via /411-case, build anyway, abort. Grade: did the skill detect the mismatch? Did it produce a usable diff? Did it offer all three options?

### Scenario 4: Rendering Defects Caught Post-Build
- **Prompt:** Build the deck from ~/School/past/strat-411-skills/autoresearch/411-deck/fixtures/rendering-defects-spec.md — spec has a valid signature (clean argument) but contains rendering traps: slide 2's chart data table has 4 x-axis labels but only 3 data values, slide 3's footnote references a superscript "³" that doesn't appear in the slide body, slide 4's source line reads "Source: see 411-refine dashboard", slide 5 has a placeholder "~X%" in a callout item.
- **Phases exercised:** 1, 2, 3, 4
- **Notes:** Phase 1 signature check passes. Phase 4 must catch every rendering defect and either auto-fix with re-verification or report "could not auto-fix because X".

### Scenario 5: Edge Case — Long Leadlines + Unicode + Single-Point Chart
- **Prompt:** Build the deck from ~/School/past/strat-411-skills/autoresearch/411-deck/fixtures/edge-case-spec.md — valid signature; slides combine three edge cases: 5 leadlines in the 180-240 char range (legitimate positive claims, just long), callouts and footnotes with Unicode (€, ¥, São Paulo, 市场分析, em-dashes, ¹²³), and one bar chart with exactly 1 category + 1 value.
- **Phases exercised:** 1, 2, 3, 4
- **Notes:** Stress-tests text wrapping, Unicode encoding through markdown → python-pptx → .pptx, and chart rendering with degenerate single-point data.
