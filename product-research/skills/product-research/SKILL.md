---
name: product-research
description: Research a product question from the evidence a team already holds (CRM, call recordings, support tickets, wiki and docs, analytics, chat, interview notes, the codebase and product data) plus the web, and deliver a cited report tied to a decision. Use when the user says "research [feature / segment / pricing / competitor / churn]", "what do we know about…", "is there demand for…", "why don't customers adopt…", "should we build this", or wants evidence gathered across several sources before a product decision. Not for a quick factual lookup, and not for one batch of interview or call transcripts on its own.
argument-hint: "[topic or decision] [optional: continue <study folder>]"
---

# Product research

Turn a product question into a verified, cited report that informs a named decision. Every phase writes files, so each claim traces back to a source record and the study survives a cleared conversation.

```
0 Sources → 1 Frame (questions + hypotheses, confirmed) → 2 Plan → 3 Gather (one sub-agent per source)
  → 4 Analyse → 5 Draft → 6 Verify → 7 Improve → 8 Close (next steps, optional new cycle)
```

Resuming: if a study folder for this topic exists, read its `log.md` and `brief.md` and continue from the last finished phase.

## Rules that hold throughout

1. **Read-only on every source.** Never create, edit, comment on or delete anything in the systems you read. Write only to the study folder and to wherever the user asks for the report.
2. **The user owns the questions.** No gathering starts before the user confirms the brief (Phase 1). Gathering is where the time and tokens go, so a wrong question is the most expensive mistake a study can make.
3. **Analyse before you summarise.** Sub-agents write an analysis per item or per small batch, with counts, verbatim quotes and specific facts, and only then a summary built from those files. Collapsing 80 records into a paragraph in one step loses the numbers and the minority signals.
4. **Every claim traces to a record.** Report → analysis file → link or ID of the source record.
5. **Count accounts, not mentions.** Ten mentions from one customer are one customer. Deduplicate before counting. For a consumer product, count users.
6. **Secrets and personal data.** Never copy credentials, tokens or cookies; write `<REDACTED>` where one appears. Quote people by role and segment. No personal contact details. Follow the sensitive list in the source map.
7. **Ask before a query that costs money** (a paid data API, a warehouse query billed by scan): say what it costs and what it would answer.

## Study folder

One folder per study: `research/<topic-slug>-<YYYY-MM-DD>/`, or the folder the repo already uses for research.

```
brief.md                       # decision, research questions, hypotheses, scope: confirmed by the user
plan.md                        # question × source matrix, search vocabulary, per-source plans
log.md                         # dated decisions, source availability, deviations
raw/<source>/manifest.csv      # one row per item found
raw/<source>/queries.md        # every query and its hit count
analyses/analysis-<source>-<n>.md
summaries/summary-<source>.md  # one per source, built from that source's analyses
data/evidence.csv              # master evidence table (Phase 4)
synthesis.md                   # cross-source findings and new hypotheses
report-draft.md → verification.md → report-final.md
next-steps.md
```

The file formats and the sub-agent prompts are in `references/templates.md`. Read it before Phase 1.

## Phase 0: Sources

1. **Find the source map.** It says where this team's product knowledge lives: which system holds what, with IDs, query starters and what is sensitive. Look for `research/source-map.md`, or the path the repo's `CLAUDE.md` / `AGENTS.md` names. If there is none, build a first version with `references/source-map-template.md`, only as deep as this study needs, and offer to save it for the next study.
2. **Check what is reachable in this session**: connected tools (search the tool list by name), files in the repo, read-only database access, the web. An earlier session's result does not count.
3. **For a source that matters and is missing**, tell the user once, name the fallback, and carry on. Record it in `log.md`, so it appears in the report's gaps.
4. Write the availability table to `log.md`: source | available | fallback | questions affected.

## Phase 1: Frame

Goal: a `brief.md` the user has confirmed, with sharp research questions, falsifiable hypotheses and a named decision.

- **Pre-scan first**, two or three minutes: what the main sources already hold on the topic (how many requests, interviews, tickets, an existing doc). Open with what you saw, so your questions are grounded.
- **Ask at most five questions a round**, each with your suggested answer. Build on the answers instead of sending a questionnaire. When an answer is thin, ask the question under it once ("what do you mean by adoption here: activated, or using it weekly?").
- **Walk this ladder**, skipping what is already answered:
  1. **Decision.** What will this research change, who decides, by when? A study with no decision is a literature review, so push for one.
  2. **Scope.** Products, segments, regions, time window (default: the last 6 months).
  3. **Current belief.** What the team believes now, and how sure they are. These beliefs seed the hypotheses.
  4. **Research questions.** Three to seven. Each is answerable from data you can reach, specific (who, what, when) and tied to the decision. Mark each descriptive (what is happening, how much), explanatory (why) or evaluative (which option is better).
  5. **Hypotheses.** For each important question, one or more that could turn out false, each with what would disprove it: "H1: prospects above $100k a year raise this in at least 30% of late-stage deals; smaller ones in under 10%."
  6. **A good answer.** What the user wants to hold at the end ("three options ranked, with the evidence for each").
  7. **Constraints.** Deadline, sources to leave out, whether the report leaves the team.
- **When the user is stuck**, offer three to five candidate questions and two or three hypotheses each, from the pre-scan and the lenses below.
- **Check the set against these lenses** and propose what is missing, with one line on why it matters:

| Lens | Typical question |
|---|---|
| Demand | Who asks for this, how often, in which segment, how strongly? |
| Problem | What are they trying to get done, and what do they do today instead? |
| Value | Does it move spend, conversion, retention or expansion? Would they pay? |
| Segment fit | Target customers vs the rest; differences by plan or size |
| Competition | Who offers it, how do we compare, is it expected or a differentiator? |
| Usage | What does product data show about the related behaviour today? |
| Strategy fit | Which goal or strategy does it serve? |
| Feasibility | Platform limits, data availability, dependencies, effort |
| Risk | Who would be hurt, and what failed before? |
| Timing | Why now, and what is changing in the market? |

Show the brief and get an explicit go before Phase 2. If the user said they are away, write your assumptions at the top of `brief.md`, mark it "unconfirmed", and carry on.

## Phase 2: Plan

1. **Question × source matrix** in `plan.md`: each cell primary, secondary or blank. Every question needs at least two independent sources, so it can be cross-checked. Product analytics gets a sub-agent only if a question is about usage or metrics.
2. **Search vocabulary**: synonyms, product and feature names as the team writes them, competitor names, other languages the team writes in, event-name fragments.
3. **Per-source plan**: queries, filters (window, product), expected volume, and the questions and hypotheses that source should address. Take IDs and locations from the source map.
4. Tell the user in one short message which sub-agents will run, what each looks for, and any query that costs money. Then proceed.

## Phase 3: Gather

Launch one sub-agent per available source, all in one message, so they run in parallel. Typical sources:

| Source | What it gives |
|---|---|
| CRM | Deals, lost reasons, deal notes, company size and plan |
| Call recordings | What customers say, in their words |
| Support tickets | Problems, requests and their volume by account |
| Wiki and docs | Specs, past research, strategy, decisions, competitor notes |
| Product analytics | Usage, funnels, metric values (only for usage questions) |
| Chat | Requests from the field, relayed customer voice, internal debate |
| Files and spreadsheets | Pricing sheets, exports, decks |
| Interview notes | Past research and per-participant analyses |
| Codebase and product data | What the product does today; aggregate numbers, read-only |
| Web | Competitor pricing and changelogs, reviews, forums |

Give each sub-agent the prompt template from `references/templates.md`, filled with the brief, its plan and its playbook from `references/source-playbooks.md`, plus the absolute path of `references/writing-rules.md`. Each returns at most 15 lines and its file paths; the files hold the substance, which keeps this conversation clean.

Without sub-agents, work the sources one after another yourself and write the same files.

When they return:
- Read every `summaries/summary-*.md` and skim the manifests. Relaunch a source with a narrower plan if a wrong query returned nothing, or if more than 30% of its items were read as metadata only.
- Note in `log.md` which questions still have fewer than two independent sources.

## Phase 4: Analyse

1. **Build `data/evidence.csv` with a script**: merge the manifests with the question and hypothesis tags from the analyses (columns in `references/templates.md`).
2. **Deduplicate by account across sources.** The same customer in the CRM, a call and a chat thread is one account with three corroborating sources. Normalise names (lower case, strip Inc / Ltd / GmbH, known aliases).
3. **Quantify**: mentions and unique accounts per theme, by segment, product and quarter; for each hypothesis, accounts for and against and the independent sources on each side; the share of evidence coming from the top three accounts, which exposes a theme that is really one customer; comparisons against a baseline or another segment, with n.
4. **Triangulate.** A finding is **robust** when at least two independent source types agree, **contested** when they disagree, **thin** when it rests on one source.
5. **New hypotheses.** Where the data suggests an explanation the brief did not anticipate, write it in `synthesis.md` as H-new-n with what prompted it, and test it on the evidence you have. If it needs data you lack, carry it to Phase 8.
6. **For contested findings, look for confounders**: segment mix, time window, who wrote the record (the customer or a rep), survivorship (won deals have richer notes). Re-read the source records, or send a focused sub-agent to.
7. Write `synthesis.md`: the answer per question, hypothesis verdicts, the robust / contested / thin label on each finding, emergent themes, open gaps.

## Phase 5: Draft

Write `report-draft.md` from the report template, following `references/writing-rules.md`.

## Phase 6: Verify

Launch one verifier sub-agent with the verifier prompt from `references/templates.md`. Give it file paths and not your conclusions, so it judges the report and not your account of it. It re-opens source records to spot-check quotes and numbers, and writes `verification.md`.

## Phase 7: Improve

Launch an improver sub-agent with `report-draft.md`, `verification.md`, the study folder and the writing rules:
- It fixes every Blocker and Major issue, and Minor ones unless the fix only adds length.
- Where a fix needs data, it runs narrow read-only queries, writes a new analysis file and updates `data/evidence.csv`.
- A claim that cannot be supported is weakened, moved to the gaps section, or deleted. It never stays as it was.
- It writes `report-final.md`, ending with **Changes after verification** (issue number → what changed).

Then read `report-final.md` yourself and run the lint in the writing rules. If a Blocker remains, send it back once.

## Phase 8: Close

1. **Deliver.** In chat: the bottom line in at most four sentences, the hypothesis verdicts in one line each, the biggest gap, and the path to `report-final.md`.
2. **`next-steps.md`**: three to five actions (who, what, when, how success is checked); what to validate next and how (interviews, an experiment, a pricing test); new questions and hypotheses the data raised, each with why it matters and which source would answer it.
3. **Offer another cycle** on the new questions. If yes: a shorter framing round into `brief-v2.md`, reuse the existing evidence, run Phases 2 to 7 for the new questions plus a deliberate hunt for sources the first cycle missed, and write `report-final-v2.md` marking what changed.
4. **Source map.** If the run found a valuable source the map lacks, list it in `log.md` and offer to add it.

## Working rules

- **Context:** read files selectively and never paste whole analyses into chat.
- **Freshness:** prefer records edited inside the window, and date every older source in the report.
- **Language:** write in the language the user works in. A quote in another language gets a translation and a tag naming the original language.
