---
name: consulting-review
description: "Use when a strategy doc needs a scored, whole-document judgement against the bar a CEO would hold a top-tier strategy firm (McKinsey, BCG, Bain) to. It covers Minto pyramid structure, clarity of argument, logical narrative, so-what, hanging threads, executive level, and the strength of the strategy itself. Triggers: \"strategy review\", \"is this strategy strong\", \"pressure-test my strategy\", \"MBB standard\", \"McKinsey-level\", \"Minto check\", \"so-what test\", \"hanging threads\", \"is this board-ready\". It judges the whole document; it is not a slide-by-slide review or a line edit."
argument-hint: "[path or link to the strategy doc]"
---

# consulting-review

Judge a strategy document the way a senior partner at a top-tier strategy firm reads the final draft the night before the steering committee: sceptical, specific, impatient with fluff, and generous with the fix. The question is not "is this a good doc?" but "would a CEO pay for this, and could they act on it on Monday?"

## The bar

A CEO expects these things from a top firm's final strategy document. Every criterion is judged against them.

- **Answer first.** The recommendation is on page one, ahead of any analysis. The hypothesis has become an answer.
- **Every claim earned.**
  - There is a fact base behind every claim.
  - Every number can be traced to a source and reconciles with the others.
- **MECE structure.** The argument covers the question with no overlaps and no gaps.
- **A ruthless so-what.** No section or exhibit is there without its implication for the decision.
- **Distinctive.** The strategy would be wrong for a competitor.
- **Actionable.** It names owners, a sequence, money, and the first moves. This is the **Monday test**: could the CEO act on it on Monday?
- **Honest.**
  - It names uncertainty and risk, and says how each will be resolved.
  - It says the uncomfortable thing, if there is one.

## Files

| File | When to read |
|---|---|
| `references/rubric.md` | Every review: the seven criteria, score anchors, caps and verdict bands |
| `references/minto.md` | Every review: pyramid rules for step 3 |
| `references/strategy-strength.md` | Every review: core checks, stress tests and deep checks for step 6. |

## Steps

1. **Get the whole doc.** Possible sources:
   - a file path (Markdown, `.docx`, PDF);
   - a Google Docs or Notion link, through whichever connector the session has;
   - pasted text.

   Read it all, appendices included. If any part can't be read, name it and score only what you read. If there's no doc at all, ask for one and stop.

2. **Frame it.**
   - Name the **reader** and the **decision** the doc asks of them.
   - Name **the question the doc answers**. If the doc never states it, that is the first finding.
   - Look for context: earlier versions, earlier reviews, the organisation's previous strategy, and the reader's stated positions. A departure from these is fine if it is explicit.
   - Read the three reference files.

3. **Reconstruct the pyramid** using `minto.md`:
   - the **governing thought** in one sentence, in the doc's own words where it exists, otherwise inferred and labelled *inferred*;
   - the SCQA opening (situation, complication, question, answer);
   - the **key line**;
   - the support beneath each key-line point.

   Map every section to a node, or mark it as an **orphan** (a section that supports no node).

   **Done when** every section is on the pyramid or on the orphan list.

4. **Build the thread ledger.** List everything the doc introduces:
   - concepts and terms;
   - problems and complications;
   - questions, including those in its own introduction;
   - options;
   - risks and assumptions;
   - metrics and targets;
   - initiatives;
   - forward promises ("see below", "later");
   - open items and TBDs;
   - exhibits and appendices;
   - named stakeholders.

   Give each item a status:
   - **closed**, with where it is closed;
   - **parked**, meaning explicitly deferred, with an owner or a reason;
   - **hanging**.

   **Done when** every item has a status.

5. **Climb the so-what ladder** for each section: *fact → insight → implication → action*. Record the rung where the section stops. Then run the same test on the doc as a whole: what does the reader do differently after reading it?

6. **Stress-test the strategy** with `strategy-strength.md`. Run the core checks, all the stress tests, and the deep checks.
   - Recompute every number.
   - Check every claim against what its source actually says.

   **Done when** every core check and stress test has a result (pass, partial or fail) and evidence.

7. **Score** all seven criteria in `rubric.md`.
   - Each score cites the doc's location and the reason.
   - Apply the caps, then give the total and the verdict.

8. **Red-team it.** Write:
   - the three hardest questions a board member or the CEO would ask;
   - the strongest counter-argument to the strategy, and whether the doc survives it.

9. **Recommend.** Rank the fixes by their effect on the verdict.

   Each fix gives:
   - its **type**: *decide*, *cut*, *add*, *restructure*, *reframe*, *rewrite* or *quantify*;
   - its **location**;
   - the **criterion** it serves;
   - its **effort**: S, M or L.

   Write the top three fixes out in full, in the author's voice, and in the language and spelling the doc uses.

   If the governing thought is missing or weak, draft a **ghost pyramid**: two alternative governing thoughts, each with its key line, that the doc's own material could support.

## Argument vs substance

Label every finding as one of two kinds:
- **Argument**: the strategy may be sound, but the doc doesn't show it.
- **Substance**: the strategy itself is weak.

Say in chat which kind dominates. The two need different work: rewriting a doc won't fix a weak strategy.

An unconventional choice is not a weak one. Judge each choice on its merits. Where a sound choice is badly argued, recommend arguing it better, never reverting to the conventional option.

## Output

**In chat** (250 words or fewer):
- the verdict and the score;
- the governing thought as you read it;
- whether argument or substance dominates;
- the single biggest risk;
- the top 3–5 fixes;
- the path to the report.

**The report** is a file named `YYYY-MM-DD Strategy review - <doc title>.md`:
- save it beside the reviewed doc when that is a local file, otherwise in the working directory;
- open it with one header line: date, source (path or link), score, verdict.

Report sections:
1. **Verdict**: the score, the band, the caps applied, and argument vs substance.
2. **Scorecard**: a table with columns for criterion, score, weighted score and evidence.
3. **Pyramid as read**: a Mermaid `graph TD` with node labels in quotes (`A["…"]`), followed by the orphan sections.
4. **So-what gaps**: each section with the rung where it stopped.
5. **Thread ledger**: hanging items first, then parked, then closed.
6. **Strategy stress test**: each check and test with its result and evidence.
7. **Red team**.
8. **Ranked fixes**, with the full rewrites.
9. **Ghost pyramid**, if one was drafted.
10. **Number check**: each figure, recomputed, with its source and status.

If an earlier review of the same doc exists, add the score change for each criterion and say which earlier fixes landed.

The reviewed doc stays untouched. Rewrites go in the report.
