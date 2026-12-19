---
name: positioning-review
description: Audit existing positioning - a positioning doc, homepage, pitch deck or one-liner - and return a verdict, the top three fixes and nine test results on one page. Use for "review my positioning", "audit / stress-test / critique our positioning", "is our positioning any good", "what's wrong with our positioning", "why does our homepage sound like everyone else's". To build positioning from scratch, use positioning-workshop.
argument-hint: "[positioning doc, URL, deck, or pasted text]"
---

# Positioning review

Find what is wrong with positioning that already exists, and say what to fix first.

**Output:** one page in chat, and `positioning-review-<product>.md` if the user wants a file. No score.

## Steps

1. **Collect.** Take any form: a document, a canvas, a homepage URL, a deck, a sentence. Read the page or file yourself. If all you have is a tagline, ask once for whatever else exists, then review what there is.
2. **Extract the components**: competitive alternatives, unique attributes, value themes with proof, target customers, market category, trend. For each, say whether it is **stated** (quote it), **implied** (say from what), or **missing**. A missing component is a finding: do not fill it with your own guess. Show the extraction in at most eight lines and carry on; the user can correct it.
3. **Run the nine tests** in `${CLAUDE_PLUGIN_ROOT}/references/pressure-test.md`, and do each one for real:
   - Substitution: name a real alternative and write the sentence with its name in it.
   - Adjectives: quote the hype words you counted.
   - Category: say what an outsider would expect from the category, and what the product actually is.
   - Tests the document cannot answer (usually ten names, sixty seconds, same story) are marked **ask**, with the question.
4. **Verdict.**
   - **Pass:** no fail, at most two weak.
   - **Major rework:** substitution or alternatives fails, or three or more tests fail. The core is missing, so patching the rest will not help.
   - **Needs work:** everything in between.

   Tests marked ask do not count.

## Output

```markdown
**Verdict: Pass | Needs work | Major rework.** One sentence on why.

## Top three fixes
1. **<what is wrong>**: "<the quoted line>". What it costs if left. The fix, and the workshop step that produces it.

## Tests
| Test | Result | Evidence |
(nine rows: pass / weak / fail / ask)

## Keep
Up to three things that work and should survive the rewrite.

## Next step
Major rework → run positioning-workshop. Needs work → fix the named components. Pass → the small edits listed.
```

## Rules

- Every result carries its evidence: a quote, a count, or the competitor the line would also fit. A bare "fails" is not a finding.
- Say it plainly: "a competitor could run this page unchanged" is more useful than "there may be room to sharpen".
- Three fixes, ranked by what they unblock. Alternatives and attributes come before category, and category before wording.
- If the review needs facts the document cannot give (who the best customers are, what they used before), ask at most five questions, each with your guess.
