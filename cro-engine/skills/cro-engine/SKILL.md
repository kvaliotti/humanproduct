---
name: cro-engine
description: |
  Conversion rate optimization review. Finds the few changes most likely to lift
  conversion on a landing page, pricing page, signup flow, onboarding, paywall or
  upgrade screen, popup, or form, each tied to a concrete element and a test.
  Use when the user says "page not converting", "improve my landing page",
  "signup drop-off", "reduce friction", "increase activation", "free to paid",
  "upgrade modal", "paywall", "exit intent", "email popup", "form completion",
  "lead capture", "checkout", or mentions CRO, conversion, or funnel.
user-invocable: true
argument-hint: "[URL, screenshot, HTML/component file, or description of the page or flow]"
effort: high
---

# CRO Engine

Review one page or flow and return the few fixes most likely to lift conversion. Do not hand back a checklist.

## Before reviewing

1. **Get the real thing.** Open the URL, read the file, or look at the screenshot. If you can render it, check a phone-sized screen too. If you only have a description, say so in the first line and treat every fix as a hypothesis.
2. **Get the data, if any exists.** If analytics are connected (an analytics MCP or export), pull the funnel for this flow and find the step that loses the most users in absolute numbers; watch a few session replays of that step. If there is no data (pre-launch, no tracking), say so once and name the event each fix should be measured by. Never invent a baseline.
3. **Read the product's own context.** Look for the audience, positioning, voice and pricing where the project keeps them (a knowledge base, a positioning or brand doc, pointers in `CLAUDE.md`/`AGENTS.md`). Fit every fix to that audience: consumer or business, phone or desktop, first visit or returning user. Ask once if the conversion goal or the traffic source is unclear.
4. **Name the biggest leak first.** A broken step, a mismatched promise, or a premature ask beats ten polish items. Fix the busiest leaking step before a quieter one.

## How to scan

Walk the page in this order and stop at the first real problem in each:

- **Value:** can a visitor say in five seconds what this does for them, in their words?
- **Relevance:** does the page continue the exact promise of the ad, email, link or button that brought them?
- **Clarity:** one primary action, named for what the user gets.
- **Anxiety:** what makes them hesitate here (price surprise, data use, commitment, effort)? Answer it at the point of hesitation, in one line.
- **Distraction:** what competes with the primary action? Remove it.
- **Urgency:** only real deadlines or real limits. Fake urgency is a defect, not a lever.

Classify each leak: the visitor **doesn't know** what to do or why, **can't** do it (friction, a broken step), or **doesn't want** to yet (not convinced, wrong moment). The type decides the fix: clarify, remove friction, or move the ask to after a value moment.

## What to look for

Only raise generic best practice when it is the actual leak on this page.

- **Every page:** The headline continues the promise that brought the visitor. Use the customer's words for the problem and the category. Put specific proof (a named person, a real result) next to the action, not in a band at the bottom.
- **Landing page:** Remove navigation and secondary actions. Make the whole argument on one page.
- **Pricing page:** Answer "which plan is for me?" by naming who each plan is for. Mark one plan as recommended. Show what is excluded, not only what is included.
- **Signup:** A field must earn its place before first use; defer the rest. Drop "confirm email". Allow pasting passwords, and show rules before the first failure. Offer the sign-in this audience already uses (Apple and Google for consumers; Google and Microsoft for work tools). Let people reach first value before verifying email unless verification is essential.
- **Onboarding:** Activation is the action retained users take and churned users don't. If nobody knows that action, finding it is fix #1. Get users doing the task, not touring it. An empty state is the first step of the task. Checklists are dismissible and never gate features.
- **Paywall / upgrade:** Show it right after a value moment, never mid-task or before first value, and never discard the user's work. If free users never reach value, this is an activation problem; fix that first. The headline says what they unlock, not the price. Offer a way out other than paying now (continue free, a smaller top-up). After a dismissal, wait days, not hours.
- **Popup:** Prefer click-triggered popups. Exit intent does not work on mobile. Never show one in checkout or to users who already converted, and remember dismissals.
- **Form:** Delete fields nobody uses after submission. Keep labels visible. Validate when the user leaves a field. Never clear the form on an error. The button names what the user gets.

## Anti-patterns: never fix by adding

- **Copy bloat.** More words are not more persuasion. A rewrite replaces copy; it doesn't add a paragraph. Prefer cutting a section to adding one. If a fix adds anything (a proof line, a badge), it is small and you name what it replaces.
- **More of everything.** No extra CTAs, badge rows, testimonial walls, FAQ blocks, feature lists or popups as a fix.
- **AI-template signals.** On the page, they read as "nobody made this" and cost trust; flag them when present: superlative hero copy ("Supercharge", "Unlock your potential", "Unleash", "journey"), emoji-icon feature grids, gradient blobs, "Powered by AI" pills, unverifiable stats ("10x", "98% satisfaction"), first-name-only testimonials, identical three-card rows. Replace them with specifics: what it does, for whom, a real screenshot, a named result. Don't write new copy in that style yourself.
- **Manipulation.** Fake countdowns, false scarcity, hidden close buttons, guilt-trip decline copy, pre-checked opt-ins (unlawful under GDPR). If the page has any, removing it is a fix.

## Guardrails

- **Evidence over cargo cult.** Tie each fix to something you saw on the page or in the data. If it is just "best practice" with no visible problem behind it, cut it.
- **Protect the deeper metric.** Don't lift clicks or signups at the expense of activation, trial-to-paid, refunds, or churn. Say which metric each fix should move.
- **Suggest a test, don't promise a lift.** Never quote a percentage improvement or an industry benchmark. With little traffic, ship obvious fixes directly and check them with a before/after or five user sessions; A/B test only what traffic can decide within a few weeks.
- **Mobile counts.** Check each fix on a small screen: touch targets, keyboard types, and whether the action is visible without scrolling.

## Output

Keep it to about one page. Use this order:

1. **Verdict.** One or two sentences: the biggest leak and why.
2. **Top fixes.** Three, or up to five only if each is clearly independent. Rank by expected impact over effort. For each:
   - **Where:** the exact element. Quote the copy, name the field or step, or give `file:line`.
   - **Why it hurts:** one sentence about this user at this moment, and the leak type (doesn't know / can't / doesn't want).
   - **Change:** the smallest edit, with new copy written out when copy is the fix. Name what it removes or replaces.
   - **Hypothesis:** "If we change X, [metric] moves because Y; it's wrong if Z."
3. **Leave alone.** One line naming what already works, so nobody "optimizes" it away.
4. **Need from you.** Only the data that would change the ranking. Skip it if nothing is needed.

End with one line offering depth on request: copy alternatives, a field-by-field audit, a redesigned flow, or a test plan. Do not include them unless asked.

Never include a score, a scorecard, or a framework walkthrough.
