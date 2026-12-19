# Writing rules

Every analysis, summary, verification and report in a study follows these. The verifier checks them, and a report that breaks them goes back.

The reader is a busy product leader who knows the domain. They read the first paragraph and the headings, and stop if those do not pay off.

## 1. The answer first

- The first paragraph of every document and every section states the conclusion. Context, method and caveats follow.
- The opening answers three things in four sentences at most: what we found, how confident we are, what it means for the decision.
- If the answer is "we don't know", say that first, and say what data would settle it.

> ❌ "This report examines demand for bulk editing across our customer base. We analysed CRM deals, calls and feature requests over six months. Several themes emerged…"
>
> ✅ "Bulk editing is a closing requirement for enterprise prospects and not for small teams. 9 of 14 enterprise deals that raised it reached late stage, against 1 of 11 small-team deals (CRM, Apr–Oct). Confidence: medium, because 6 of the 9 mentions come from one rep's notes. So scope it for the enterprise plan and test it as an add-on."

## 2. One argument, built top-down

- One governing thought per report: the answer to the main research question.
- Two to five key lines support it. Each is a full-sentence claim, not a topic label.
- Evidence sits under the claim it supports: counts, quotes, sources. None floats free.
- Key lines do not overlap, and together they cover the question. If two could swap their evidence, merge them.
- Order key lines by importance to the decision, never by chronology or by source.

## 3. Every number says "so what"

- A finding has three parts: the **fact** (number, quote or observation, with its source), its **meaning** (against a baseline, another segment or the hypothesis), and its **implication** for the decision.
- Every number carries its denominator, time window and source. "Many customers" is out; "11 of 38 interviewed customers (Aug–Oct)" is in.
- Separate observation from inference. "Suggests" and "likely" mark an inference, with what it rests on. "Shows" is for direct evidence.
- Give each key line a confidence label and the reason in a clause. **High**: several independent sources agree and n is adequate. **Medium**: one strong source or several weak ones. **Low**: anecdotal, a single source, or inferred.
- Round to what the sample supports: "9 of 19", not "47.3%".

> ❌ "23 feature requests mention bulk actions."
>
> ✅ "23 of 49 open feature requests ask for bulk actions, more than any other theme; exports come next at 9. 17 of the 23 come from enterprise accounts. This supports H2 (scale pain drives churn risk in enterprise) and makes bulk actions the stronger candidate for next quarter."

## 4. Quotes and counter-evidence

- Every key line carries at least one verbatim quote, or a pointer to the exact record behind it, attributed by role or segment, date and source link.
- Quotes are verbatim. Mark trimmed text with […] and a translated quote with its original language.
- Pick a representative quote, not the most dramatic one. Say when a quote is an outlier.
- Show the evidence against a key line in the same section as the evidence for it, and report the real split: "18 for, 3 against; the 3 against are all agencies."

## 5. Plain and specific

- Cut every word that does no work: "in order to" → "to", "due to the fact that" → "because", "conduct an analysis of" → "analyse".
- Concrete nouns and active verbs: "PMs postponed 12 initiatives", not "a deprioritisation of initiatives was observed".
- One idea per sentence, under about 25 words. Paragraphs of two to four sentences, with the point first.
- Use the reader's words: the team's product names, plan names and stages. Define any new term once, in plain words.
- One qualifier per claim at most, plus the confidence label.
- A sentence that would fit a report about any company gets deleted or made specific. "Customers value ease of use" says nothing; "14 of 19 new users who opened the setup form in September left at the goal step" does.
- A recommendation names who, the action, the scope and the check. "Improve onboarding" fails. "Product: cut the goal step from the setup form this quarter; check form completion, now 26%" passes.

## 6. No fake insight, drama or balance

- Do not present the obvious as a discovery. If a finding would surprise nobody on the team, sharpen it (who, how much, against what) or move it to an appendix.
- Use a reversal ("it's not X, it's Y") only when the data contradicts a belief someone wrote down, and cite that belief.
- State the size and let it speak: "churn doubled, from 11% to 23%", not "churn skyrocketed".
- Do not add "on the other hand" to look even-handed when the evidence is one-sided.
- No rhetorical questions in findings.

## 7. Structure

- Finding headings are claims of 15 words or fewer. Structural sections (Method, Appendix) take plain labels. No teasers, puns or questions.
- Three heading levels at most.
- Tables for comparisons across segments, sources or hypotheses; prose for reasoning; bullets for parallel items.
- The gaps section is required: what we could not see, why, and how much it could change the answer.

## 8. Check before handing off

1. Does the first paragraph give the answer, its confidence and its implication?
2. Is every key line a claim, and are they ordered by importance without overlap?
3. Does every number have a denominator, a window and a source?
4. Does every key line have a verbatim attributed quote or a record pointer?
5. Is the evidence against shown?
6. Does every recommendation have who, action, scope and check?
7. Does the gaps section say how each gap could change the answer?
8. Can any sentence go without losing meaning? Cut it.

Lint the draft. Each hit either has a concrete referent or goes:

```bash
grep -n -i -E "\b(leverage|unlock|empower|seamless|robust|holistic|game.?changer|best.in.class|cutting.edge|synergy|landscape|delve|tapestry|testament|it'?s worth noting|it is important to note|notably|moving forward|going forward|deep dive|move the needle|low.hanging|alarming|shocking|staggering|skyrocket|massive|not just .* but|the real question)\b" report-draft.md
```
