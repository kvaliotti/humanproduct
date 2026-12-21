# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A Claude Code plugin marketplace (not an application). No build or lint step; each plugin has an eval suite (see Evals). It ships content (skills, slash commands, and sub-agents) consumed by Claude Code when a user installs a plugin from it. Published at `kvaliotti/humanproduct` and installed via `/plugin marketplace add kvaliotti/humanproduct`.

## Structure

```
.claude-plugin/marketplace.json   # marketplace manifest — lists every plugin in the repo
prd-workflow/                     # plugin — one skill, agent-prd (replaced prd-draft / prd-evaluate)
  .claude-plugin/plugin.json      # plugin manifest (name, version, description, keywords)
  skills/agent-prd/SKILL.md       # each skill: YAML frontmatter + markdown body
  skills/agent-prd/references/    # template.md, examples.md (invented examples)
pmm-define-and-review-positioning/ # plugin — three short skills, no slash commands
  .claude-plugin/plugin.json
  skills/<skill-name>/SKILL.md    # positioning-workshop, positioning-review, market-frame-selector
  references/pressure-test.md     # the one shared file: nine tests with pass / weak / fail criteria
user-research/                    # plugin — three skills + one agent (modelled on sales-call-analysis)
  .claude-plugin/plugin.json
  skills/<skill-name>/SKILL.md    # plan-research, analyze-interviews, synthesize-research
  agents/interview-analyst.md     # one per participant, spawned by analyze-interviews
product-research/                 # plugin — one skill; evidence research across a team's own systems + the web
  .claude-plugin/plugin.json
  skills/product-research/SKILL.md
  skills/product-research/references/   # templates, source-playbooks, source-map-template, writing-rules (per-skill: the folder must work when copied alone)
sales-call-analysis/              # plugin — two skills + one agent; the reference for "simple"
  .claude-plugin/plugin.json
  skills/<skill-name>/SKILL.md    # analyze-sales-call, aggregate-call-analyses
  agents/call-analyst.md          # one per client, spawned by analyze-sales-call
plg-growth/                       # plugin — seven short skills (~50–80 lines each), no slash commands
  .claude-plugin/plugin.json
  skills/<skill-name>/SKILL.md    # only plg-readiness and acquisition-model-selector keep one reference each
  references/                     # problem-solving-backbone, team-structuring (shared)
event-tracking/                   # plugin — three skills, no slash commands
  .claude-plugin/plugin.json
  skills/<skill-name>/SKILL.md    # analytics-use-cases, event-definition, tracking-plan-review
  skills/event-definition/references/platform-formats.md
  references/                     # platform-constraints, naming-conventions, decision-framework (shared)
cro-engine/                       # plugin — one skill, no references; conversion-rate-optimization reviewer
  .claude-plugin/plugin.json
  skills/cro-engine/SKILL.md
design-system-master/             # plugin — orchestrator + three skills (review/optimize/create design systems)
  .claude-plugin/plugin.json
  skills/<skill-name>/SKILL.md    # design-system-master (router), review-/optimize-/create-design-system
  skills/create-design-system/assets/DESIGN.template.md  # scaffold the create skill writes out
  references/                     # plugin-root shared refs (format, a11y, patterns, archetypes, codebase-bridge)
  references/exemplars/           # 2 curated real DESIGN.md specs (Linear, Binance) at the two ends of the archetype range
designing-for-behaviour/          # plugin — orchestrator skill + FOUR analyst AGENTS, plus the sit-beh skill
  .claude-plugin/plugin.json
  skills/designing-for-behaviour/SKILL.md   # orchestrator + /designing-for-behaviour entry point
  skills/sit-beh/SKILL.md         # situations, barriers and mechanisms for a feature, before it is designed
  agents/<lens>-analyst.md        # behavioural-loop / cognitive-ease / capability-results / control-autonomy (read-only inspection)
  references/                     # plugin-root shared refs (foundations, 4 lens-*.md, ethics, coherence-and-anti-bloat, report-template)
prototype-with-ai/                # plugin — one entry skill + seven user-invoked stage/method skills; no agents, no hooks
  .claude-plugin/plugin.json
  skills/prototype/SKILL.md       # the only model-invoked skill: session, basics, brief, decisions, reply contract
  skills/<stage>/SKILL.md         # diverge, converge, evaluate, polish, removal-pass, image-remix, distill-references
  references/prototyping-rules.md # the one shared file: per-pass checks, AI design tells, sub-agent return format
  evals/                          # four cases on a scaffolded product (fixture-app.sh); results/ is ignored
user-story-review/                # plugin — one skill; user-story reviewer with a hard one-page output budget
  .claude-plugin/plugin.json
  skills/user-story-review/SKILL.md
  skills/user-story-review/references/   # review-rubric, output-contract, splitting-patterns (single-skill → per-skill, not plugin-root)
consulting-review/                # plugin — one skill; scored review of a strategy document
  .claude-plugin/plugin.json
  skills/consulting-review/SKILL.md
  skills/consulting-review/references/   # rubric (seven weighted criteria, caps, bands), minto, strategy-strength
```

Note: `design-md-corpus/` at the repo root (74 product `DESIGN.md` files) is **grounding data, not a plugin** — it is untracked and must not be registered in `marketplace.json` or shipped. The `design-system-master` plugin distills it into `references/` + 2 curated `references/exemplars/`; it does not ship the full corpus.

Adding a plugin: create `<plugin>/.claude-plugin/plugin.json` and `<plugin>/skills/...` (plus `<plugin>/commands/...` for slash commands and `<plugin>/agents/<name>.md` for sub-agents, spawned as `<plugin>:<name>`), then register it in the root `marketplace.json` `plugins` array with `name`, `source` (relative path), `description`, `version`.

## Skill contract

Every `SKILL.md` starts with YAML frontmatter:

- `name` — must match the directory name
- `description` — trigger phrases; this is what Claude Code matches against user intent to decide when to activate the skill. Be generous with phrasings.
- `user-invocable: true` — exposes the skill as `/skill-name` (optional — skills can also activate purely from description matching)
- `argument-hint` — shown in the slash-command picker

Skill bodies are prose instructions the model follows at activation time. They can reference sibling files via relative paths (e.g., `references/prd-template.md`, `assets/html-template.html`).

**Shared references (cross-skill).** When a reference is used by more than one skill in a plugin, it lives once at the plugin root (`<plugin>/references/…`) and skills point to it with the absolute plugin variable `${CLAUDE_PLUGIN_ROOT}/references/<file>.md` — not a per-skill copy. This is the standard for de-duplicated content across the marketplace (e.g. `plg-growth/references/problem-solving-backbone.md`, `pmm-define-and-review-positioning/references/pressure-test.md`, `event-tracking/references/platform-constraints.md`). Keep single-skill references under that skill's own `references/`. When you delete or move a reference, grep the whole plugin for its path (both `references/…` and `${CLAUDE_PLUGIN_ROOT}/…` forms) and fix every pointer.

## Quality bar (every plugin)

The marketplace was slimmed in Oct 2026 (plg-growth 14.8k → 1.1k lines, cro-engine 2.7k → 62, event-tracking 1.9k → 0.5k, design-system-master 4.9k → 2.3k). Don't let these come back:

- **No invented scores.** No 0–100 / percentage / 1–5 maturity scorecards, no confidence percentages, no "iterate until the average is 90". Measured ratios and rubric-defined pass/weak/fail with stated criteria are fine. Two owner-granted exceptions: `prototype-with-ai` (evaluator-written scores, see its section) and `consulting-review` (its 100-point weighted rubric).
- **No role-played panels of real named experts.** Fold any useful check into a one-line rule.
- **No benchmark without a named source.** Otherwise "measure your own baseline".
- **No textbook.** Name a framework in one line; don't teach it. Keep what the model wouldn't do unprompted: decision rules, practitioner opinions, gates, output contracts.
- **Short output, top fixes first, depth on request.** Short answer by default where a skill has a full-analysis mode.

## Evals

Every plugin has `<plugin>/evals/<case>/` with `prompt.md`, `case.yaml`, `graders/*.md`, usually a `fixture.sh` and sometimes a `history.jsonl`. From the plugin folder:

```
claude plugin eval . --scaffold --trust-plugin --allow-tools Write Edit --ablation with-without --judge-model sonnet --no-publish
```

Each case runs three times with the plugin and three times without. Keep `--no-publish`: without it the report is uploaded to claude.ai. Keep `--ablation with-without` so cases with a seeded conversation run in both arms. Add `--tag from-sessions --tag adjacent` to run only the redesigned cases. `results/` is ignored.

- Graders named `restraint-*` check length and house rules. The others check facts planted in the fixture. Read the two groups separately. `skill-fired` is reported, not scored.
- **Tags say what a case rests on.** `from-sessions` (26 cases): the shape comes from real sessions of that kind of work. `adjacent` (7): no real session of that kind was found, so the case is built from the nearest real work. `synthetic` (8): written from imagination, kept only where no real request of that kind exists yet. The `cro-engine` and `prototype-with-ai` suites are older and untagged.
- **How the redesigned cases are built** (Dec 2026, from the owner's Claude Code and Codex sessions; every company, product and number is invented):
  - The prompt has one of the two forms requests really take: the owner's (short, often numbered, mid-thread, a path but no output filename, never "don't wait for me") or a long brief written by another agent.
  - Earlier context is carried as files in the workspace (an earlier draft, dated decisions, reviewer memos) or as a seeded conversation (`context.history_file`, where `prompt.md` becomes the next user turn).
  - Project rules go in `append_system_prompt`, because a `CLAUDE.md` the fixture writes is not loaded in eval runs.
  - Fixtures run from 5,000 to 30,000 words, and the trap sits between files or in the method, never in a sentence that states it.
  - Checks come from corrections seen in real sessions. A check that is only a guess has weight 1 and says so.
  - Prompts do not name a skill. The no-plugin arm stalls when asked to use a skill that does not exist there.
- **Harness facts that cost a rerun to learn:**
  - `focus: files` shows the judge file names only. Use `focus: { source: file, path: … }` when the request fixes the path (it throws when the file is missing), otherwise `focus: trace`. The trace view holds only the first and last 12 trace lines, so a file written earlier in a long run is not seen.
  - A `tool_used` grader for "never called" needs both `min: 0` and `max: 0`.
  - A run with a seeded conversation writes a session log holding local paths into the case folder. `evals/.gitignore` ignores it. Never commit one.
  - Seeded-conversation cases cost several dollars a run.
- **Pilot of the redesigned cases** (Dec 2026, Opus 5.5, one run per arm, 32 of 33 cases, about $115). Outcome checks passed: 135 of 181 with the plugin, 132 without. Restraint checks: 17 and 16 of 48. Reply-length checks failed in both arms almost everywhere. The skill fired unprompted in 15 of the 32 plugin runs, and in none of the three `plg-growth` cases. With one run per arm a gap of one or two checks is noise. The two larger gaps: positioning passed 20 against 15 of 21, and `user-story-review` passed 5 against 8 of 11 (on a ticket clean-up it read only the board, while the plain model checked the changelog and decision log). `launch-board-numbered-reply` is not counted: in one pass the judge could not see the files, and in the rerun neither arm wrote the board.
- **First suite, Dec 2026** (Opus 5.5; 31 tidy cases, mostly replaced since; about $175). The plain model passed the planted-fact checks about as often as the plugin arm: 405 against 415 of 441. Two blind judges compared whole outputs side by side, 93 pairs each: one preferred the no-plugin answer in 62 pairs and the plugin answer in 12, the other 35 and 25, the rest ties, almost all by a slight margin. Plugin answers were often longer and slower for the same findings. Weakest: `sit-beh`, then `sales-call-analysis`, the analysis and synthesis skills of `user-research`, and `consulting-review`. Clearest designed behaviour: `agent-prd` and `product-research` ask about missing decisions where the plain model decides and writes.
- No plugin has yet shown that it beats the plain model. Write the next case from a failure seen in a real session or in a no-plugin run.

## Command contract

Slash commands live in `<plugin>/commands/<name>.md` with frontmatter:

- `description` — shown in the command picker and used for matching
- `argument-hint` — placeholder text for the argument field

The body is the prompt the command runs. No plugin ships a command at the moment (the last one went with `strategic-research`); new entry points go in `skills/`.

## prd-workflow architecture

One skill, `agent-prd`, ported in Dec 2026 from the owner's working skill. It replaced `prd-draft` and `prd-evaluate`, which wrote and audited a long template PRD (don't bring them back).

- **An Agent PRD holds only what the owner alone can supply**: why, what done looks like (with two to seven Cases: situation → what the user does → what they get), what is fixed, what is out, and who decides the rest. Everything an agent can read from the code, docs or data stays out. About 60 lines; past 100 it is split.
- **Look up before asking.** Questions cover gaps only, at most five a round, each with a recommended answer.
- **Every line names its source**: `owner` (quoted or dated), `agent's call`, or `ASSUMED`. The playback message carries at most five yes/no rulings, the load-bearing lines the owner never said.
- A small change gets no file; the playback is the PRD. Otherwise the file is `PRD-<feature-name>.md`. **Keep that filename**: `user-story-review` and `sit-beh` discover PRDs by the `PRD-*.md` glob.
- `references/examples.md` holds two invented PRDs that set the size. Keep them invented; the originals described a private product.
- Dec 2026 eval (two cases): it asks about missing decisions instead of inventing them and marks what it assumed (checks 26 of 27, against 21 of 27 without the plugin). The two blind judges split on whether a reader prefers that to the plain model's longer finished PRD.

## pmm-define-and-review-positioning architecture

Three short skills (53–59 lines each), rebuilt in Dec 2026 from six. The components are worked in a fixed order: competitive alternatives → unique attributes → value themes with proof → who cares most → market category → trend (optional).

1. `positioning-workshop` — builds `positioning-<product>.md` (one-page canvas, narrative, stop/start saying, nine test results, unproven lines). It contains the alternatives / attributes / value-themes work that used to be `competitive-alternatives`, and a sales pitch outline on request (what is left of `sales-story-builder`). Step 5 reads `market-frame-selector` by path.
2. `positioning-review` — one-page audit of existing positioning: verdict (Pass / Needs work / Major rework, with a stated mapping), top three fixes, nine test results with evidence. Tests a document can't answer are marked **ask**.
3. `market-frame-selector` — Head to Head vs Big Fish, Small Pond vs Create a New Game.

- **Keep the checks and defaults; they are the value**: the substitution test done with a real competitor's name, a target narrow enough for a 50-account list and ten names now, two rejected market options always written down, Big Fish, Small Pond as the default, and proof per value theme or the theme is marked **(unproven)**.
- `references/pressure-test.md` is the one shared file: nine tests with pass / weak / fail criteria and the step to return to.
- Don't reintroduce the orchestrator, YAML handoffs, the component scorecard, the case-studies file, or a taught version of the framework.

## user-research architecture

Three skills and one agent, deliberately built in the same shape as `sales-call-analysis` (v0.x had six build/evaluate skills and ~6,000 lines of methodology references; v1 replaced them):

1. `plan-research` — decision, riskiest assumptions, research questions (≤5), optional target behaviour, screening by past behaviour, and a Mom-Test interview guide, in one file: `research/plan-<topic>.md`.
2. `analyze-interviews` — confirms the setup with the user, then spawns one `user-research:interview-analyst` (Opus) per participant. The skill's **Analysis** section is the spec the agent follows; the orchestrator passes the agent `${CLAUDE_PLUGIN_ROOT}/skills/analyze-interviews/SKILL.md`. Writes `research/analyses/<participant>.md`: numbered sections alternating analysis and verbatim quotes, with barriers tagged don't know / can't / don't want (the same lens as `sit-beh` in `designing-for-behaviour`) and hypotheticals marked **(said, not done)**.
3. `synthesize-research` — one sub-agent per dimension (pains, goals, barriers, workarounds) builds theme → finding tables with participants, quotes, and counts (count = participants, not quotes), then the skill writes answers to the plan's research questions and marks each assumption confirmed / killed / open: `research/YYYY-MM-DD-synthesis.md`.

Contract: the `research/` folder layout and the analysis section numbers (synthesize-research maps dimensions to them). Change one, change the other.

## product-research architecture

One skill that runs a study in phases: sources → frame → plan → gather → analyse → draft → verify → improve → close. Each phase writes files to `research/<topic-slug>-<YYYY-MM-DD>/` in the user's repo. A company-neutral port (Dec 2026) of a skill written for one company's systems. **Dec 2026 eval:** on a small study (25 accounts, 30 tickets) it reached the same findings as the plain model in four times the time and cost, and on a one-line request it asked framing questions where the plain model answered; both blind judges preferred the direct answer on data that small. It has not been tested at the volume it was built for. Change it on observed failures.

- **The brief is confirmed before anything is gathered.** Research questions and falsifiable hypotheses are agreed with the user in rounds of at most five questions, each with a suggested answer.
- **Analyse before summarising.** One sub-agent per source writes an analysis per item or small batch (counts, verbatim quotes, facts), then a summary built from those files. Every claim traces report → analysis file → source record, and counts are accounts, not mentions.
- **A fresh verifier re-opens source records** (at least 10 quotes and 10 numbers), and an improver fixes what it finds. Keep the verifier independent: it gets file paths, not conclusions.
- **Company knowledge lives in the user's repo, never in the skill.** `research/source-map.md` (built from `references/source-map-template.md`) holds the team's systems, IDs and sensitive list. Playbooks are by kind of source (CRM, call recordings, tickets, wiki, analytics, chat, files, interview notes, codebase, web), with no vendor names. Don't add company names, IDs, links or vendor-specific playbooks to the plugin.
- References are **per-skill** with relative paths, so `skills/product-research/` also works when copied into another repo's `.claude/skills/`. Don't switch them to `${CLAUDE_PLUGIN_ROOT}`.
- High / medium / low confidence labels each carry a stated reason; there is no numeric score.
- Neighbours: `user-research` plans and analyses new interviews; `sales-call-analysis` handles one batch of call transcripts. This skill gathers across sources for a decision.

## sales-call-analysis architecture

Two skills and one agent. The marketplace's model of a simple, effective plugin — no references, each SKILL.md under 50 lines.

1. `analyze-sales-call` — groups transcripts (default `transcripts/`) by client, confirms "one Opus sub-agent per client" and "merge each client's calls" with the user, then spawns one `sales-call-analysis:call-analyst` per client in one message. The skill's **Analysis** section (10 numbered sections: pains, outcomes, objections, decision criteria each followed by verbatim quotes; what it takes to convert; hook messaging) is the spec the agent follows. Writes `analyses/<client>.md`.
2. `aggregate-call-analyses` — one sub-agent per dimension builds a category → item table with companies, quotes, and counts; assembles `synthesis/YYYY-MM-DD-cross-client-analysis.md`.

Contract: the aggregate skill maps dimensions to the analysis section numbers (1–8). Change one, change the other. Agents are namespaced `<plugin>:<agent>` when spawned.

## plg-growth architecture

Seven short skills, cut from fourteen in Dec 2026 (v3). There is no orchestrator: Claude Code routes by each skill's description.

- **Fit and levers:** `plg-readiness` (does the free experience prove what buyers decide on?), `plg-revenue-analysis` (revenue driver tree, sensitivity, which lever)
- **Free model and first value:** `acquisition-model-selector` (freemium / trial / reverse trial / ungated / demo; `references/model-playbooks.md`), `activation-domain`
- **Growth:** `growth-loops`, `product-led-sales`, `plg-experimentation`

Every skill answers the question directly by default and runs its full analysis (≤1 page: bottom line, top hypotheses, what we don't know, next step) only on request. Plugin-root `references/`: `problem-solving-backbone.md` (eight short house rules, not a methodology tutorial) and `team-structuring.md` (used by revenue-analysis). No maturity scores, no unsourced benchmarks, no YAML handoffs. Removed in v3: `plg-orchestrator`, `acquisition-domain`, `retention-domain`, `monetisation-domain`, `satisfaction-domain`, `plg-data-setup`, `plg-transformation`. Don't re-add a funnel-stage skill without a baseline run showing it beats the plain model; tracking plans go to the `event-tracking` plugin and signup or landing pages to `cro-engine`.

## event-tracking architecture

Three skills; Claude Code routes by each skill's description (there is no orchestrator):

1. `analytics-use-cases` — stakeholder questions, analysis types, dashboards, and conceptual event needs before any event is named. Writes `tracking/use-cases-<feature>.md`.
2. `event-definition` — event specs (names, properties, firing conditions, user/group properties, PII), with an optional last step that formats them for Amplitude / Mixpanel / PostHog / Segment / GA4 (`skills/event-definition/references/platform-formats.md`). Offers to run use cases first. Writes `tracking/tracking-plan-<feature>.md`.
3. `tracking-plan-review` — audits existing tracking; leads with a verdict and ≤5 top fixes, then the measured ratio per check. No overall score.

Plugin-root shared refs: `platform-constraints.md` (the single source of vendor limits, with a "verify against current vendor docs" hedge), `naming-conventions.md` (how to find existing tracking and detect its convention: match it, don't impose one), `decision-framework.md` (parameterization test, user vs system actor, property value rules). Events must trace to use cases; the parameterization test is the primary design tool. Chaining is by the `tracking/` filenames, not YAML.

## design-system-master architecture

An orchestrator + three capability skills that all read, write, or refactor a single canonical artifact — a **`DESIGN.md`** (the token-referencing `getdesign.md` format: YAML frontmatter of `colors`/`typography`/`rounded`/`spacing`/`components` with `{group.token}` refs, plus prose sections):

1. `design-system-master` — router / `/design-system-master` entry point. Classifies intent (review / optimize / create) and input (a DESIGN.md / a codebase / nothing yet), then routes.
2. `review-design-system` — archetype → accessibility gate (real WCAG contrast math) → complexity-fit gate → ≤5 fixes (3 by default), each anchored to a token/component/section → "Keep" list. About one page, **no score**. Its "What to look for" list is a lookup the model uses, not printed output. Don't reintroduce the old 16-row scorecard or the role-played expert panel.
3. `optimize-design-system` — improves the spec (consolidate/regularize/fill/fix) and/or retrofits it into a product codebase (extract de-facto tokens → emit CSS vars / Tailwind / Style Dictionary → codemod literals→tokens incrementally). Protects the signature.
4. `create-design-system` — builds a complete DESIGN.md from scratch, sized to the product's archetype, using `skills/create-design-system/assets/DESIGN.template.md`.

Distinctive design:

- **References live at the plugin root**: `design-md-format.md`, `archetypes.md`, `patterns-{color,typography,space-shape-elevation,components-theming}.md`, `accessibility.md`, `codebase-bridge.md`, plus `exemplars/` (Linear and Binance: minimal dev-tool and dense fintech). When moving/deleting a reference, grep the whole plugin for both `references/…` and `${CLAUDE_PLUGIN_ROOT}/…` forms.
- **The anti-overfit invariant** — the load-bearing idea. Every skill classifies the product **archetype** first (`archetypes.md`) and judges complexity as **essential** (domain-required — keep) vs **accidental** (redundant/one-off/undocumented — remove). This stops the plugin from naively "simplifying" legitimate complexity (dual-coded green/red, dual font stacks, multi-surface theming, semantic ramps). Keep the essential-vs-accidental guide and the complexity budgets intact.
- **Grounding, not shipped data** — distilled from `design-md-corpus/` (74 specs, untracked). Don't ship the corpus. The corpus has **no numeric contrast ratios**, so the contrast math in `accessibility.md` is the tool's own contribution.
- **Self-contained prose**: optional upstream linter (`npx @google/design.md lint`); degrades to prose guidance without it.

## designing-for-behaviour architecture

A behavioural-design **reviewer** (evaluate + recommend, does NOT implement). One orchestrator skill drives **four read-only lens-analyst agents** in parallel. It reviews an existing product/codebase OR an idea/PRD: how well does this drive behaviour, adoption, and engagement, and what is the smallest integrated set of fixes.

Pipeline (`skills/designing-for-behaviour/SKILL.md`): intake (once, shared) → 4 lenses **in parallel** (one message) → rank gaps (internal 0/1/2/N-A ratings, never reported) → **coherence & anti-bloat review** → report (`behaviour-review-[target].md` + inline summary). The report is ≤2 pages: one-sentence bottleneck, ≤3 core moves, "deliberately NOT adding" (≤5), gaps (≤5), fold-ins (≤3), what we don't know. **No score, percentages, bands, or confidence line** — don't reintroduce them.

- **Six books → four lenses.** `behavioural-loop-analyst` (Atomic Habits / Tiny Habits / Hooked), `cognitive-ease-analyst` (Kahneman), `capability-results-analyst` (Badass), `control-autonomy-analyst` (PCT + anti-manipulation). Each topic lives in one lens. The `foundations.md` "what each lens owns" carve-up and shared analyst protocol keep them in their lanes.
- **Plugin-root refs** shared by skill and agents: `foundations.md` (defs, intake, internal rating scale, lens carve-up, analyst protocol), `lens-{behavioural-loop,cognitive-ease,capability-results,control-autonomy}.md`, `ethics-and-dark-patterns.md`, `coherence-and-anti-bloat.md`, `report-template.md`.
- **The anti-bloat coherence review is the load-bearing idea** (`coherence-and-anti-bloat.md`): turns four lenses of additive recommendations into the smallest set, enforces an archetype-calibrated complexity budget, prefers embedding over adding, runs a subtraction pass. Keep it and the N/A discipline intact.
- **Anchors + ethics by contract.** Every gap/rec carries a concrete anchor (screen/flow/`file:line`/quoted copy/PRD section); the ethics gate reframes or cuts manipulative recommendations, and autonomy wins conflicts.
- **`sit-beh` is the second skill** (moved here from `prd-workflow` in Dec 2026 and cut from 141 to about 70 lines). It works before there is anything to review: situation sentence → ideal actions → barriers (don't know / don't want / can't) → mechanisms → reinforcement, written to `.sitbeh/`. It replies in at most 200 words, writes a barrier only when it can name a reason, checks reinforcement against `ethics-and-dark-patterns.md`, and **proposes changes to a PRD's cases as yes/no items instead of editing the PRD**. Don't restore the old behaviour of adding user stories, acceptance criteria and FAQ entries to the PRD, or the promise that later sessions will read `.sitbeh/` on their own.

## prototype-with-ai architecture

A prototyping **session** with stages, built from the blog post "How to create prototypes with AI that go beyond superficial forms and flows". One model-invoked skill, `prototype`, carries everything that holds for the whole session; each stage or method is a short user-invoked skill (`disable-model-invocation: true`) that `prototype` also reads by path when the session reaches it. Only one description is always loaded.

- `prototype`: opens or resumes the session (`SESSION.md` beside the prototype: what the user wants, stages, brief, facts, decisions, left out on purpose, proposals, versions), checks the basics, collects the brief with at most five numbered questions that each carry a recommended answer, and sets the reply contract (outcome first; Done / Not done / Yours; 200 words).
- Stages: `diverge` (lens + premise + ban per direction, a baseline direction, one gate before the spend), `converge` (the user picks; a merge is shown beside the winner), `evaluate` (task walker, house designer, context fit, lenses the user names; fresh agents each round, each with its own scoring; findings ruled on), `polish` (fix by rule), `removal-pass` (only removes). Methods: `image-remix`, `distill-references`.
- `references/prototyping-rules.md` is what every building or reviewing agent ends a pass on: seen, system, facts, tells, goal, cuts, version. It also holds the Scores rules that `evaluate`, `polish` and `converge` point to.

Load-bearing ideas, each from an observed failure (baseline runs on the eval fixture and on real product repos, plus the owner's mined sessions):

- **The agent asks for product decisions; it does not make them.** Without the plugin a thin request gets built at once on the agent's own idea. Direction picks wait for the user even under "go".
- **A basic that fails becomes a proposed action with its effects and a yes/no.** Nothing is fixed silently.
- **New components are reported as proposals, not blocked.** The design system wins over the tells list.
- **Scores are an indicator of direction, written by the evaluator.** Owner ruling, 2026-12-19: "The numbers are simply indicators if it moves in the right direction (eval direction) or not… the persona doing evaluation first defines the scoring (it will be prototype-specific, not universal or pre-scripted, each time), then uses its own scoring to evaluate." So each evaluator writes its own scoring for this prototype, it is saved beside the prototype and kept fixed, and one judge scores the new version and the one before it. This is one of the two exceptions to the quality bar's "no invented scores" (the other is `consulting-review`). Still out: a target ("iterate until 90"), a scoring rubric shipped with the plugin, and letting a number overrule a finding or the user's ruling.
- **The mindset section of the post is mechanics, not text.** Nothing lectures the user; the rules are who decides what, and that "done" means each situation in the brief works.
- **Short replies.** If an edit makes replies longer, it is a regression.

Don't add agents, hooks, scripts, a persona library or a rubric file without a failure observed in a run. The October plan with eleven skills, seven agents and eight scripts was deliberately not built.

## user-story-review architecture

One skill (`/user-story-review`) that reads a PRD/backlog and reviews its user stories. Deliberately the smallest plugin here — its design is mostly about what it *refuses* to emit.

Pipeline in `skills/user-story-review/SKILL.md`: find input (arg → newest `PRD-*.md` → any backlog-shaped file → ask) → read PRD context (an Agent PRD's Cases are reviewed as the items) → classify every item into one of five verdicts (READY / NEEDS CONVERSATION / REFRAME / SPLIT-EXPERIMENT / NOT A USER STORY) against the six gates → **triage** → emit.

- **The output budget is the load-bearing idea.** `references/output-contract.md` caps the review at ~1 page: verdict + at most **three** systemic issues + one table row per story + rewrites for the **worst three only**, then a footer naming what's being withheld (splitting options, full question list, non-story work). Depth is pull, never push. The original skill mandated 8 sections including chapter citations, which on a 30-story PRD produced ~10 pages — i.e. it moved the work instead of doing it. **Do not reintroduce sections, raise the caps, or let the rubric be transcribed into the output.** If editing makes the review longer, it is a regression.
- **Substance over syntax.** The reviewer judges whether a story is true and useful, never template compliance; nonstandard syntax is explicitly not a finding, and wording is not reportable unless it causes real misunderstanding.
- **The causal chain is the analytical spine** (`references/review-rubric.md`): observable system change (team's *zone of control*) → user behaviour change (*sphere of influence*) → business impact. Most findings are a symptom of collapsing it. The rubric is a lookup keyed by gate, not a script to walk aloud.
- **No numeric score, ever** — the pattern of failure matters more than arithmetic, and a score hides the failure *type*. Same reason the plugin refuses to force tasks, NFRs, research, or cross-cutting work into fake user stories.
- **Missing context is a finding, not a blank to fill.** Verdict becomes "Not reviewable yet"; never invent a segment or metric to enable a rewrite.
- References are **per-skill** (`skills/user-story-review/references/`), not plugin-root — correct here because there is only one skill. If a second skill lands and shares them, move them to the plugin root and switch pointers to `${CLAUDE_PLUGIN_ROOT}/references/…`.
- Grounding: *Fifty Quick Ideas to Improve Your User Stories* (Adzic/Evans/Korac). Distilled into the rubric and splitting patterns; the book's chapter list and per-finding chapter citations were **deliberately cut** (they consumed output space and helped no reader). Don't re-add a traceability file or chapter numbers.
- Chains off `prd-workflow` by **filename convention** — it auto-discovers the `PRD-<feature-name>.md` that `agent-prd` writes, as the last gate before engineering. Keep that glob working if the PRD filename convention changes.

## consulting-review architecture

One skill, published in Dec 2026 from the owner's own `consulting-strategy-review`. It judges a strategy document against the bar a CEO holds a top-tier strategy firm to.

Steps in `skills/consulting-review/SKILL.md`: get the whole doc → frame it (reader, decision, question) → reconstruct the Minto pyramid and list orphan sections → thread ledger (closed / parked / hanging) → so-what ladder per section → stress-test the strategy and recompute every number → score seven criteria → red team → ranked fixes with the top three written out. Chat summary ≤250 words plus a report file; the reviewed doc is never edited.

- **The 100-point weighted score stays.** It is an owner-granted exception to "no invented scores" (owner, 2026-12-19: "It's OK, leave as is; it calculates the scores smartly"). Each score cites the doc's location and the reason, and caps apply for fatal gaps. Don't strip it, and don't copy the pattern to other plugins.
- **Named firms stay** (McKinsey, BCG, Bain as the bar; owner: "I think it may be OK"). This is a standard to judge against, not a role-played panel.
- **Every finding is labelled argument or substance**, because rewriting a doc won't fix a weak strategy.
- **Nothing private in it.** The original named a person, two private sibling skills and a personal vault layout; all were removed. Don't add reader-specific predictions, private skill names or vault paths.
- Dec 2026 eval (two memos): it found the same flaws as the plain model, in a report about two and a half times as long and in twice the time. Both blind judges preferred the shorter plain review more often.

## Removed plugins

`feature-flow` (the `/ship` engineering-delivery workflow) was removed: `prd-workflow` + the superpowers plugin does the job better. Don't resurrect it.

`strategic-research` was removed in Dec 2026 after a measured test: on two markets, a blind judge ranked its output last of three, behind a deep-research skill and behind the plain model with no skill, and it had the only claims that their cited sources did not support (one run per arm, so treat it as a strong hint, not proof). For research on a team's own evidence use `product-research`.

`writing-review` was removed in Dec 2026 (owner: outdated; the trimmed version it would have needed was not worth keeping).

## Distribution

`main` is the published branch — pushing updates it live for anyone who has added the marketplace. Bump `version` in both the plugin's `plugin.json` and the matching entry in `marketplace.json` when shipping breaking changes to a skill or handoff schema.

## Ignored paths

`.remember/` is Claude session state (logs, tmp). Never commit it. `.DS_Store` is also gitignored. `strategic-research/working/` holds local draft artifacts from the removed plugin; it stays ignored and out of commits. `design-md-corpus/` (74 real `DESIGN.md` specs) is gitignored grounding data for the `design-system-master` plugin — it is not a plugin and must not be committed or shipped; the plugin distills it into `design-system-master/references/` + `references/exemplars/`. (The `designing-for-behaviour` plugin was similarly distilled from 6 behavioural-science books into its `references/`; that raw grounding was consumed during authoring and is not retained in the repo.)
