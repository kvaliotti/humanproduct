---
name: positioning-workshop
description: Define a product's positioning from scratch with the user - what customers would use instead, what only this product has, the value with proof, who cares most, and the market category - ending in a one-page canvas. Use for "position my product", "define our positioning", "positioning workshop", "what would customers use instead of us", "find our differentiators", "map our competitive alternatives", or "turn our positioning into a sales pitch". To audit positioning that already exists, use positioning-review.
argument-hint: "[product, plus any notes, site or deck]"
---

# Positioning workshop

Work the components in this order, because each depends on the one before: competitive alternatives → unique attributes → value → who cares most → market category → trend (optional).

**Output:** `positioning-<product>.md`, one page, and a short reply.

## How to run it

- Read what the user gave first (site, deck, notes, call analyses, a CRM export). Ask only for what cannot be read: at most five questions a round, each with the answer you would propose from what you read.
- Each step ends on a check. An answer that fails it is asked again once, then written down marked **(unproven)**.
- A line that rests on what the team believes, and not on what customers did or said, is marked **(belief)**.
- With no customers yet, say that the whole canvas is a hypothesis and name the first test of it.
- Sum up each step in two or three lines before the next.

## Steps

0. **Best-fit customers.** The happiest ones: they understood the product fast, bought without a heavy discount, and refer others. Not the average customer and not a survey of all of them. Check: three to five named accounts, or named prospects before launch.
1. **Competitive alternatives.** Ask "what would these customers do if the product did not exist?", not "who are your competitors?". Probe for a general-purpose tool (spreadsheet, documents), a person doing it by hand, hiring someone, several tools stitched together, building it in-house, and doing nothing. For each, ask whether it was observed or assumed. Rank by how common, and group into two to five. Check: at least two are not direct competitors. More than five groups means the best-fit customers are too broad. Red flags: only startups the customers have never heard of; a giant listed because the team would like to compete with it.
2. **Unique attributes.** For each group: what do you have that it does not? Attributes are things the product or company has or does, not the value of them. Look past features: delivery model, pricing model, expertise, partnerships, the team. Collect eight to fifteen, then keep those that pass three checks: provable to a sceptic (data, a demo, a quote), no alternative has it, and it matters when buying and not only after. Ask what some people see as a downside; it may be a strength for the best-fit customers. If nothing survives, say so: the positioning problem is a product problem.
3. **Value themes.** For each attribute ask "so what?" twice: attribute → benefit → the customer's goal. Cluster into one to four themes, named in the customer's words. Each theme needs proof: a named customer quote, a measured outcome, a third-party review, something that can be shown. A theme without proof is **(unproven)** and stays out of the narrative.
4. **Who cares most.** For each theme: who cares about it intensely, and which traits you can see from outside make them care (situation, trigger, tools, team shape; not "SMBs" or "product teams"). Check: a list of 50 accounts could be built from the description, and ten can be named now. If near-term sales targets can be met from best-fit customers alone, stay narrow; otherwise widen until they can.
5. **Market category.** Follow `${CLAUDE_PLUGIN_ROOT}/skills/market-frame-selector/SKILL.md`. Check: one chosen category and two rejected options, each with its reason.
6. **Trend (optional).** Use one only if it links to the product's strengths, to the market category, and to something customers care about now. If any link is forced, leave the trend out. Market first, trend second.
7. **Pressure test.** Run the nine tests in `${CLAUDE_PLUGIN_ROOT}/references/pressure-test.md`. A weak or fail sends you back to the step it names: patch it and re-run those tests once. Report what still fails.

## Output

```markdown
# Positioning: <product>
<date> · Status: based on customer evidence | hypothesis

## 1. Competitive alternatives (most common first; observed or assumed)
## 2. Unique attributes (each: against which alternative, how it is proven)
## 3. Value themes
| Theme | Attributes behind it | Proof |
## 4. Best-fit customers (traits, trigger, ten named accounts)
## 5. Market category (chosen, why it wins, two rejected and why)
## +1. Trend (or "none")

## Narrative
For [best-fit customer] who [struggle], most teams rely on [top alternatives]. [Product] is a [category] that
[unique mechanism], so they can [value]. Unlike [top alternative], we [differentiator].

## Stop saying / start saying (three each)
## Pressure test (nine lines: pass / weak / fail / ask, each with its reason)
## Unproven and belief lines, each with how to test it
```

Reply in chat with the narrative, the tests that still fail, the most important unproven line with its test, and the path.

## Sales pitch (only when asked)

From a finished canvas, write a one-page pitch outline in this order: the insight about the problem; the alternatives and where each falls short for this customer; what a good solution must have; the product in its category; the value themes, each with its proof; likely objections and answers; the next step to ask for. Every line traces to the canvas. If the pitch needs a claim the canvas lacks, fix the canvas first.
