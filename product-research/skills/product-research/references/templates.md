# Templates

File formats and sub-agent prompts for a product-research study. `<source>` is a short name for one source: `crm`, `calls`, `tickets`, `wiki`, `analytics`, `chat`, `files`, `interviews`, `product`, `web`.

## Contents

1. Brief
2. Manifest and evidence columns
3. Sub-agent prompt (Phase 3)
4. Analysis file
5. Source summary
6. Report
7. Verifier prompt (Phase 6)

## 1. Brief (`brief.md`)

```markdown
# Research brief: <topic>
**Status:** confirmed by <user> on <date> | unconfirmed (assumptions below)
**Decision:** <decision> · **Who decides:** <role> · **Needed by:** <date>
**Scope:** products · segments · regions · time window · exclusions
**Current belief:** <what the team believes now, and how sure they are>

## Research questions
| ID | Question | Type (descriptive / explanatory / evaluative) | Priority | Sources most likely to answer |

## Hypotheses
| ID | Question | Hypothesis | Would be disproven if… | How sure we are now (high / medium / low) |

## What a good answer looks like · Constraints · Who will read the report
```

## 2. Manifest and evidence columns

`raw/<source>/manifest.csv`, one row per relevant item:

```
item_id,source,title,url,date,account,segment,product,item_type,relevance(1-3),question_ids,hypothesis_ids,notes
```

`data/evidence.csv`, built in Phase 4:

```
evidence_id,source,item_id,url,date,account,segment,product,theme,question_id,hypothesis_id,stance(+/-/0),strength(1-3),quote,analysis_file
```

## 3. Sub-agent prompt (Phase 3)

```
You are the <SOURCE> research sub-agent for a product research study.
READ-ONLY: never create, update, comment on or delete anything in <SOURCE>. Never output secrets; write <REDACTED>.
Quote people by role and segment; never include personal emails or phone numbers.

Study folder: <ABSOLUTE PATH>
Brief (questions, hypotheses, scope): <paste the brief.md tables>
Your plan: <paste the per-source plan: queries, filters, IDs, locations, window>
Playbook: <paste the playbook for this source>
Writing rules: <absolute path of references/writing-rules.md>

STEP 1. Find. Run the planned queries plus your own variations (synonyms, competitor names, other languages).
  Log every query and its hit count in raw/<source>/queries.md.
  Write raw/<source>/manifest.csv, one row per relevant item.
  Drop irrelevant hits, and log how many you dropped and why.

STEP 2. Batch. Let N be the number of relevant items.
  N ≤ 15  → one analysis file per item.
  N > 15  → batches of 8 to 12 items grouped by a meaningful key (segment, product, stage, quarter, channel),
            ordered by relevance, then recency. One analysis file per batch.
  N > 120 → read the top 120 by relevance in full; record the rest as metadata-only counts in the manifest
            and say so in the summary. Never truncate silently.

STEP 3. Analyse each item or batch into analyses/analysis-<source>-<n>.md with the analysis template.
  Read the actual content (deal notes, transcript, page body, thread). Extract; do not paraphrase into vagueness.
  Each file holds: counts, verbatim quotes with attribution and link, specific facts (numbers, dates, names of
  features and competitors), what is common across the batch, what only one record has, and the question and
  hypothesis tags with stance.

STEP 4. Summarise across your analyses into summaries/summary-<source>.md with the summary template.
  Build it from the analysis files and cite them as [A-<source>-<n>]. Keep minority signals.

STEP 5. Return to the caller, at most 15 lines: items found and read, files written, the top 3 signals with
  counts, the biggest gaps, anything surprising, any access problem.
```

## 4. Analysis file (`analyses/analysis-<source>-<n>.md`)

```markdown
# Analysis <source>-<n>: <batch label or item title>
**Items:** <k> (<ids or links>) · **Window:** <dates> · **Batch key:** <e.g. enterprise, lost deals Q3>

## Counts
| Signal or theme | Items mentioning (of k) | Accounts (deduplicated) | Example item IDs |

## Facts
- <specific fact with number, date or name> (<item id, link>)

## Quotes (verbatim)
> "<quote>" (<role, segment or company>, <date>, <source and link>)   [Q2 · H1 +]

## Common across the batch
- <pattern>, seen in <x of k> (<ids>)

## Unique or outliers
- <signal only one record has> (<id>): why it may matter

## Question and hypothesis tags
| Question or hypothesis | Stance (+ supports / − contradicts / 0 neutral) | Evidence (ids) | Strength (1–3) |

## Open questions raised by this batch
```

## 5. Source summary (`summaries/summary-<source>.md`)

```markdown
# <Source> summary: <topic>
**Bottom line:** <2–3 sentences: what this source says about the questions, with counts>
**Coverage:** <N found, n read in full, batches, window, queries run, what was out of reach>

## By research question
### Q1: <question>
<the answer from this source, with counts>. Evidence: [A-<source>-2], [A-<source>-5]
> best verbatim quote(s)

## Hypotheses
| Hypothesis | Stance from this source | Counts | Strongest quote | Counter-evidence |

## Themes not in the brief
## Data quality and gaps (bias, missing fields, stale records, concentration in a few accounts)
```

## 6. Report (`report-draft.md`, then `report-final.md`)

```markdown
# <The answer as a claim, in 15 words or fewer>
<date> · Sources: <sources used> · Window: <dates> · Status: DRAFT | FINAL

## Bottom line
<4 sentences at most: the answer to the decision question, the confidence and why, what it means, the one thing to do next>

## Answers to the research questions
| Question | Answer (one sentence) | Confidence | Key evidence (counts) |

## Findings
### <Finding 1 as a claim>
<fact → meaning → implication, in 2 to 4 short paragraphs>
> "<verbatim quote>" (<role, segment>, <date>, <source link>)
Evidence: <x of y accounts; sources: CRM [A-crm-3], calls [A-calls-1]> · Counter-evidence: … · Confidence: …

## Hypotheses
| Hypothesis | Verdict (supported / partly / not supported / inconclusive) | Key evidence (counts) | Strongest counter-evidence | Confidence |

## Findings the brief did not ask for

## Outstanding data and gaps
| Gap | Why it is missing | Could it change the answer, and how? | How to close it |

## Recommendations
| # | Action | Who | Scope and timing | How success is checked | Evidence |

## Method and sources
<sources, queries, volumes, batches, deduplication rules, exclusions, sources that were unavailable>

## Appendix: evidence index
<links to analyses/*.md, summaries/*.md, data/evidence.csv and the key source records>
```

## 7. Verifier prompt (Phase 6)

```
You are the verifier for a product research study. Be sceptical and specific: your job is to find what is
wrong, weak or missing, not to praise. READ-ONLY on all sources; you may re-open source records to check them.

Read: brief.md, plan.md, log.md, summaries/*.md, a sample of analyses/*.md (at least 30%, covering every
source and every key finding), data/evidence.csv, synthesis.md, report-draft.md, and the writing rules at <path>.

Check and report:
1. Questions and hypotheses. Are they the right ones for the decision? Is a lens missing (demand, problem,
   value, segment fit, competition, usage, strategy fit, feasibility, risk, timing)? Could each hypothesis have
   turned out false, and was its disproof test actually applied?
2. Evidence to claim. For every key line and recommendation, follow the citation to an analysis file and to a
   source record. Re-open the records behind at least 10 quotes and 10 numbers (all of them if there are fewer)
   and list every one that does not match.
3. Counting. Denominators, n, deduplication by account, concentration in a few accounts, survivorship,
   segment mix, time-window effects, precision the sample cannot support.
4. Logic. Does each conclusion follow? Is an alternative explanation ignored, or counter-evidence buried?
   Is there one governing thought, with key lines that neither overlap nor leave a gap?
5. Coverage. Questions with fewer than 2 independent sources; sources that returned suspiciously little;
   obvious sources not searched (check the source map); stale sources presented as current.
6. Writing. The answer first, a so-what on every number, the banned patterns (run the lint), headings as claims.
7. Recommendations. Who, action, scope, success check; do they follow from the evidence?

Write verification.md:
## Verdict: <Ready / Ready with fixes / Not ready>, with one paragraph on why
## Issues
| # | Severity (Blocker / Major / Minor) | Location | Problem | Evidence of the problem | Required fix |
## Spot-check log (claim, source checked, match yes/no)
## Questions or hypotheses worth adding
## Data to collect to close gaps (source, query, expected effect)

Return at most 10 lines: the verdict, the number of issues by severity, the top 3 blockers.
```
