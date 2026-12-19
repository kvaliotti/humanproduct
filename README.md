# Human-Led Product Claude Plugins

A Claude Code plugin marketplace for product work — writing one-screen PRDs, researching product questions and users, pulling voice-of-customer out of sales calls, positioning, growth, design systems and prototypes, and reviewing strategy documents, all grounded in real user behaviour.

## Plugins at a glance

| Category | Plugin | What it does |
|---|---|---|
| Define what to build | [prd-workflow](#prd-workflow) | A one-screen PRD for a feature an agent or a developer will build |
|  | [user-story-review](#user-story-review) | One-page triage of a PRD's cases or user stories |
| Research products and users | [product-research](#product-research) | A cited report on a product question, from the evidence your team already holds |
|  | [user-research](#user-research) | Plan interviews, analyze each participant, synthesize answers |
|  | [sales-call-analysis](#sales-call-analysis) | Pains, objections, and decision criteria from sales calls, with quotes |
| Position and grow | [pmm-define-and-review-positioning](#pmm-define-and-review-positioning) | Define or audit positioning, and choose the market category |
|  | [plg-growth](#plg-growth) | Product-led growth: fit, revenue levers, free model, activation, loops, sales, experiments |
|  | [cro-engine](#cro-engine) | Conversion review of pages, signup, paywalls, onboarding, and forms |
|  | [event-tracking](#event-tracking) | Analytics tracking plans: use cases, event specs, and audits |
| Design | [design-system-master](#design-system-master) | Review, optimise, or create a design system as a DESIGN.md |
|  | [designing-for-behaviour](#designing-for-behaviour) | How well a product drives behaviour, with fixes; situations and barriers for a new feature |
|  | [prototype-with-ai](#prototype-with-ai) | Prototyping sessions: diverge, converge, evaluate, polish, cut |
| Review strategy | [consulting-review](#consulting-review) | Scored review of a strategy document against a top-firm bar |

## Install

In Claude Code:

```
/plugin marketplace add kvaliotti/humanproduct
```

Then install the plugins you want:

```
/plugin install prd-workflow@human-led
/plugin install user-story-review@human-led
/plugin install product-research@human-led
/plugin install user-research@human-led
/plugin install sales-call-analysis@human-led
/plugin install pmm-define-and-review-positioning@human-led
/plugin install plg-growth@human-led
/plugin install cro-engine@human-led
/plugin install event-tracking@human-led
/plugin install design-system-master@human-led
/plugin install designing-for-behaviour@human-led
/plugin install prototype-with-ai@human-led
/plugin install consulting-review@human-led
```

## Define what to build

Write the brief a builder works from, then check it before engineering starts.

### prd-workflow

One skill, **agent-prd**: a one-screen PRD for a feature an agent or a developer will build. It holds only what the owner alone can supply (why, what done looks like, what is fixed, what is out, who decides the rest). The agent looks up everything else, asks about gaps only, marks every line with its source, and plays back at most five yes/no rulings.

```
/prd-workflow:agent-prd <feature outline, or path to a PRD to check>
```

To build what the PRD describes, pair it with [superpowers](https://github.com/obra/superpowers). See [prd-workflow/README.md](./prd-workflow/README.md) for details.

### user-story-review

Reviews the cases or user stories in a PRD or backlog and hands back **one page**: the few things that will sink the milestone, a verdict per story, and rewrites for the worst offenders. Depth on request — a review you have to work through is not a review, it's a new task.

One skill (`user-story-review`), backed by a six-gate rubric and ten value-oriented splitting patterns.

It reads the whole PRD before judging any story, doesn't reward template compliance, separates the causal chain (system change the team *controls* → behaviour change it *influences* → business impact it *contributes to*), names the work that shouldn't be a user story at all, and refuses to emit a quality score. Grounded in *Fifty Quick Ideas to Improve Your User Stories*.

```
/user-story-review              # auto-discovers the newest PRD-*.md
```

Pairs with `prd-workflow` as the last gate before engineering. See [user-story-review/README.md](./user-story-review/README.md) for details.

## Research products and users

Product questions, interviews, and sales calls, with every finding sourced or quoted.

### product-research

Research a product question (demand for a feature, a segment, pricing, churn, a competitor) from the evidence your team already holds, plus the web. Every claim traces to a source record.

One skill:
- **product-research** — agrees the decision, research questions and hypotheses with you; one sub-agent per source (CRM, calls, tickets, wiki, analytics, chat, interview notes, codebase, web) gathers and analyses; a fresh verifier re-opens source records before the final report

See [product-research/README.md](./product-research/README.md) for details.

### user-research

Plan interviews, analyze each participant, then roll everyone up into answers. Every finding carries verbatim quotes and a count of who said it.

Three skills:
- **plan-research** — the decision the research informs, riskiest assumptions, who to talk to, and an interview guide that asks about past behaviour
- **analyze-interviews** — one Opus sub-agent per participant: what they actually did, pains, goals, barriers, each with quotes
- **synthesize-research** — answers to the research questions, assumptions marked confirmed / killed / open, and theme → finding tables

See [user-research/README.md](./user-research/README.md) for details.

### sales-call-analysis

Turn sales call transcripts into pains, outcomes, objections and decision criteria, each with verbatim quotes, plus what it would take to convert each prospect and which hooks would land with them. Then roll all clients up into cross-client tables.

Two skills:
- **analyze-sales-call** — one Opus sub-agent per client, with each client's transcripts merged into one analysis
- **aggregate-call-analyses** — category → item tables for pains, outcomes, objections and decision criteria, with companies, quotes and counts

See [sales-call-analysis/README.md](./sales-call-analysis/README.md) for details.

## Position and grow

Positioning, product-led growth, conversion, and the tracking to measure it.

### pmm-define-and-review-positioning

Product positioning in three short skills. The components are worked in a fixed order: competitive alternatives → unique attributes → value themes with proof → who cares most → market category.

- **positioning-workshop** — builds a one-page positioning canvas with the user, including the alternatives and differentiators work; a sales pitch outline on request
- **positioning-review** — one-page audit of existing positioning: verdict, top three fixes, nine test results with evidence
- **market-frame-selector** — head to head, a subsegment (Big Fish, Small Pond), or a new category, with two rejected options written down

See [pmm-define-and-review-positioning/README.md](./pmm-define-and-review-positioning/README.md) for details.

### plg-growth

Product-led growth help for PMs. Each skill answers the question you asked in a few paragraphs, and runs the full analysis (about one page) only when you ask for it. No benchmark appears unless it has a source.

Seven short skills:
- **Fit and levers:** `plg-readiness` (is PLG right here?), `plg-revenue-analysis` (which revenue lever matters most)
- **Free model and first value:** `acquisition-model-selector` (freemium, trial, reverse trial, ungated, demo), `activation-domain`
- **Growth:** `growth-loops`, `product-led-sales`, `plg-experimentation`

See [plg-growth/README.md](./plg-growth/README.md) for details.

### cro-engine

A conversion-rate-optimization reviewer for landing pages, pricing, signup, onboarding, paywalls, popups, and forms. One skill (`cro-engine`) returns the biggest leak and the top few fixes, each tied to a concrete element (quoted copy, a named field or step), why it hurts, and a test to run. No scores, no borrowed benchmarks.

It starts from the page, any analytics it can reach, and the product's own audience and positioning, and it never fixes a page by adding copy, sections or AI-template styling. `cro-engine/evals/` holds five planted-leak cases for `claude plugin eval` (run with `--scaffold`).

### event-tracking

Define what to track, name it, and review what you already track. Every event traces back to a question someone will act on, and existing naming conventions are detected and matched, not replaced.

Three skills:
- **analytics-use-cases** — stakeholder questions, analysis types, and dashboards, before any event is named
- **event-definition** — event specs (names, properties, firing conditions, user properties, PII), with an optional final step that formats them for Amplitude, Mixpanel, PostHog, Segment, or GA4
- **tracking-plan-review** — audit existing tracking; leads with the top fixes, then measured ratios per check

See [event-tracking/README.md](./event-tracking/README.md) for details.

## Design

Design systems and behavioural design.

### design-system-master

Your design-system master — review an existing design system, optimise one (including retrofitting it into a product codebase), or build one from scratch as a lintable `DESIGN.md`. Grounded in a corpus of 74 real-world design systems (minimal dev-tools → dense financial/enterprise → expressive consumer/automotive), with a complexity-calibration gate so it never naively simplifies complexity a domain legitimately needs (dual-coded green/red, dual font stacks, multi-surface theming, semantic ramps).

An orchestrator plus three skills:
- **design-system-master** — entry point / router: diagnoses whether you need review, optimize, or create, and what input you have
- **review-design-system** — accessibility gate (real WCAG contrast math) and complexity-fit gate, then the top fixes and a Keep list; about one page, no scores
- **optimize-design-system** — consolidate tokens, fill gaps, fix contrast, and/or roll the system into a codebase (CSS variables / Tailwind / Style Dictionary), protecting the signature
- **create-design-system** — build a complete `DESIGN.md` from scratch, sized to the product's archetype

Run the router with `/design-system-master`, or call any skill standalone. See [design-system-master/README.md](./design-system-master/README.md) for details.

### designing-for-behaviour

A behavioural-design reviewer — point it at a codebase or at an idea/PRD and it answers: how well does this drive behaviour, adoption, and engagement, where are the gaps, and what integrated set of fixes strengthens one coherent core experience rather than bloating it.

An orchestrator skill driving four read-only analyst agents in parallel:
- **behavioural-loop-analyst** — trigger → action → reward → investment (Atomic Habits, Tiny Habits, Hooked)
- **cognitive-ease-analyst** — System 1/2, friction, framing, defaults, peak-end (Thinking, Fast and Slow)
- **capability-results-analyst** — does the user get more capable and get results they care about (Badass)
- **control-autonomy-analyst** — what the user is trying to control, plus the anti-manipulation backbone (Perceptual Control Theory)

Six books collapse into four de-duplicated lenses, then an **anti-bloat coherence review** turns four lenses' worth of additive suggestions into the smallest integrated set — with an explicit "deliberately NOT adding" list. Two-page report, no score. Run with `/designing-for-behaviour`.

A second skill, **sit-beh**, works before there is anything to review: the real-life situations a feature is for, the behaviour wanted in each, what stops it (don't know / don't want / can't), and the product mechanism that removes each barrier. Run with `/designing-for-behaviour:sit-beh`.

### prototype-with-ai

Product design prototyping run as a session with stages, in your codebase and design system. You choose what you want out of the session; the agent asks for the decisions that are yours, tracks progress in a `SESSION.md`, and ends every pass on the same checks: seen in a browser, built from your design system, new components named as proposals, no invented product facts, no AI design tells, and a list of what it cut.

```
/prototype-with-ai:prototype <what to prototype>   # start or continue a session
/prototype-with-ai:diverge                         # 3–5 different directions
/prototype-with-ai:converge                        # one version to take forward
/prototype-with-ai:evaluate                        # fresh agents review and score it
/prototype-with-ai:polish                          # rough edges, fixed by rule
/prototype-with-ai:removal-pass                    # a pass that only removes
/prototype-with-ai:image-remix                     # off a plateau via an image model
/prototype-with-ai:distill-references              # start from a product that gets it right
```

See [prototype-with-ai/README.md](./prototype-with-ai/README.md) for details.

## Review strategy

### consulting-review

Judge a strategy document the way a senior partner at a top-tier strategy firm reads the final draft. One skill reconstructs the argument as a Minto pyramid, lists hanging threads, recomputes the numbers, stress-tests the strategy itself, and scores seven weighted criteria out of 100 with evidence for each. Findings are labelled argument or substance, and the top three fixes are written out in full.

```
/consulting-review:consulting-review <path or link to the strategy doc>
```

See [consulting-review/README.md](./consulting-review/README.md) for details.

## Author

Konstantin Valiotti — [PM blog on Substack](https://kvaliotti.substack.com)
