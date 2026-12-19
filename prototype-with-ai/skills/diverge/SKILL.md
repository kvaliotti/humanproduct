---
name: diverge
description: Get 3–5 different starting directions for a prototype from parallel sub-agents, each with its own lens, premise and ban.
disable-model-invocation: true
argument-hint: "[what to explore]"
---

# Diverge

Part of a prototyping session. If the `prototype` skill's session rules are not in this conversation yet, read `${CLAUDE_PLUGIN_ROOT}/skills/prototype/SKILL.md` first and do its steps 1–3 as far as this stage needs.

The aim is different starting points, because polishing one version only finds a local best. A model's first answer is the most common pattern: a chat box, a card grid, a form, an upgrade modal. A lens shifts which answers are likely, and a ban removes the likeliest one. A lens alone drifts back to the current design.

1. **Clean start.** Builders get the brief and the facts: no earlier designs, no sketch, none of your own ideas for the solution. If this conversation already holds designs for the feature, propose clearing first (the Fresh context basic).
2. **Lenses.** Ask the user which 3–5 to run, offering a recommended set. Under three gives little variety; over five is too many screens to review. A lens can be:
   - a designer at a product with opinionated design and behaviour-led UX, inside or outside this category (Duolingo, Linear, Things, Brilliant, Reforge are examples). The largest tech companies' systems are clean and impersonal and return the average;
   - an agent driven by an installed skill, such as a conversion or behavioural-design one;
   - a field expert instead of a designer.
3. **Premise and ban.** For each lens write one line each. The **premise** is one structural idea the whole design follows ("the case is one object", "the user does the core action before anything else"). The **ban** is the obvious answer this direction may not use ("no modal", "no chat", "no score ring"), and for a brand lens also its costume ("Duolingo without green or a mascot"). Give each direction a different ban, since one shared ban makes the directions agree for no reason.
   Add a **baseline** direction limited to existing components. It shows how far the current system goes, and its component map is a design-system audit.
4. **Gate.** Show one table (direction · lens · premise · ban) and the number of builders it starts, ask for go or changes, and end the turn there: builders start on the user's answer, because this is where the spend happens. A request that names how many directions has not chosen them. The gate is already passed only when the user named the lenses themselves or said to build without stopping.
5. **Build.** When the feature sits inside an existing screen, first build that screen's shell once from the real code and give every builder its path, so the directions differ only in the feature. Then one sub-agent per direction, all started in one message. Each gets: the session brief and facts; its lens, premise and ban; "adapt to our design system: our tokens and type, with the departures the premise needs, listed"; its own output folder; the same sample data and required states as the others; "leave other prototypes and other directions unread"; and the path to `${CLAUDE_PLUGIN_ROOT}/references/prototyping-rules.md`. Without sub-agents, build the directions one after another from the brief and tell the user the variety will be lower.
6. **Show.** An index page linking every direction, a screenshot of each, and one line per direction: its premise and what it bets on. Say in a sentence which you would pick and why. The pick is the user's. Directions that agree were all provoked by one brief, so their agreement is weak evidence.

Bans are for exploring, and Converge lifts them. Before Converge, suggest clearing the conversation: `SESSION.md` carries the directions and their paths.
