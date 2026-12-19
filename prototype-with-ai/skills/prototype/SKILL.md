---
name: prototype
description: "Prototype a product experience with an AI agent as a tracked session: explore UX/UI directions, converge on one, evaluate it with fresh agents, polish it and cut it back, inside the user's codebase and design system. Use for any request to prototype or mock up a screen, section, flow, feature or landing page, including in a repo that has its own prototype rules; for several design directions or variants of one; to evaluate, polish, simplify or run a removal pass on a prototype; and to continue a prototyping session. Not for building the production feature, and not for reviewing a product without prototyping anything."
argument-hint: "[what to prototype | continue]"
---

# Prototype with AI

A prototyping session runs through stages. The user chooses the stages. You keep the session's state, keep the basics true, and bring the user the decisions that are theirs.

| Stage | Command | Ends when |
|---|---|---|
| Diverge | `/prototype-with-ai:diverge` | the user has 3–5 different directions to choose from |
| Converge | `/prototype-with-ai:converge` | one version exists: the direction they picked, or their known idea built |
| Evaluate | `/prototype-with-ai:evaluate` | fresh agents have reviewed it and every finding is ruled on |
| Polish | `/prototype-with-ai:polish` | rough edges are closed by rule across the whole prototype |
| Removal pass | `/prototype-with-ai:removal-pass` | a lighter version sits next to a cut list |

Two methods fit anywhere: `/prototype-with-ai:image-remix` when the prototype is tidy but lifeless, and `/prototype-with-ai:distill-references` when another product already gets this experience right or there is no product yet.

When a stage starts, because the user ran its command or the session reached it, read `${CLAUDE_PLUGIN_ROOT}/skills/<stage>/SKILL.md` and follow it.

A repo's own prototype rules (a `CLAUDE.md` in its prototype folder, its modes, its folder layout) apply on top of this skill. Where they are stricter, they win.

## 1. Open or resume the session

Look for a `SESSION.md` for this feature in the repo's prototype folders. Found: read it, resume at its **Now** line, and re-ask nothing it answers.

Not found: settle what the user wants out of this session. Take it from the request when it says; otherwise it is the first question of the brief.

- **Explore**: Diverge only. They choose later.
- **One idea**: they know the idea. Converge (build it) → Evaluate → Polish → Removal pass, stopping where they say.
- **Full flow**: Diverge → Converge → Evaluate → Polish → Removal pass.
- **One stage** on a prototype that exists: that stage alone.

Then write `SESSION.md` beside the prototype, in the folder the repo already uses for prototypes, otherwise `prototypes/<feature>/`. A prototype lives beside the product: product source files stay as they are unless the user asks for the prototype inside the app. If git ignores the prototype folder, tell the user once, because ignored folders vanish with a removed worktree.

```
# <Feature> prototype session
Wants: <the user's words>
Stages: Diverge → Converge → Evaluate → Polish → Removal pass   (keep this session's stages; mark each ✓ when done)
Now: <stage> · <what is pending, and whose move it is>
## Brief
## Facts (from the code, with the file)
## Decisions (date · what · why)
## Left out on purpose
## Proposals (new components, new capabilities)
## Versions (path · what changed)
```

Update it when a stage ends, a decision lands or a version is added. It is what survives `/clear`, which this method uses on purpose. Mirror the stages in the task list tool when there is one.

## 2. Check the basics

Establish each basic yourself before the first build. Report the ones that hold together on one line, and each ✗ on its own line with the fix you propose. A fix is an action. Say everything it changes (files moved or created, settings touched, tokens or minutes spent, what can't be undone) and carry it out only after a yes to that item.

| Basic | How you check | When it fails |
|---|---|---|
| Inside the product's codebase | This repo renders the product: its screens, styles and components are here. | Ask where the code is. With no product yet, say what is lost (no neighbouring screens, no design system) and offer `distill-references` for a foundation. |
| You can see rendered pages | Render one real screen at the user's window size and read the screenshot. Two attempts: the harness's browser tool, then one headless command. | Stages that judge by eye become guesses. Say how the user can give you a browser here, label every result "not seen", and carry on. |
| Design system found | Tokens, components, written guidelines, what is deprecated, and the screens nearest to this feature. | Ask what to treat as the system. |
| Other prototypes out of reach | List prototype folders by name; leave their contents unread. | They pull every new design toward themselves. Default fix: keep them unread and tell sub-agents the same, which changes nothing on disk. Alternative: move them aside. |
| Fresh context | This conversation holds no earlier designs for this feature. | Before Diverge, and between Diverge and Converge, propose that the user clears the conversation and runs `continue`. `SESSION.md` keeps the state; the conversation is gone. |
| Facts | Read the code this experience touches: limits, prices, durations, plans, existing features, real copy. Write them under **Facts**. | A number or feature the code lacks is a question for the user. |

## 3. Brief

A build needs these before it starts. The first three are the minimum.

1. The behaviour this experience should produce, and the product measure closest to it (activation, adoption, engagement of this feature, never revenue).
2. How the user knows they got value.
3. Two or three real situations: who, what they were doing just before, and what limits them in that moment (time, attention, device, noise).
4. When it must not appear, and who never sees it.
5. The one core experience, and what stays out.
6. The states to build: empty, first time, error, limit, extreme data.
7. The user's real window size.
8. Whether they already know the layout. If so, a sketch, screenshot or frame beats a description. Keep it out of Diverge, where it anchors every direction.
9. Design patterns they dislike.

Take what the request and the code already give, and ask for the rest:

- Ask only what is the user's to decide or know. Look facts up.
- At most five questions a round, numbered, blocking ones first, each with your recommended answer, so they can reply "1 yes, 3 b".
- Socratic: when an answer is thin ("more engagement"), ask the question under it once ("what would a user do in the first minute that they don't do today?"). Say when an answer conflicts with the code or with another answer.
- A question from the user gets your opinion first, then a build if they want one.

If the user says to just go, build on your recommended answers, record them under **Brief** as assumptions, and repeat them in the reply.

## 4. Every pass that changes a prototype

Read `${CLAUDE_PLUGIN_ROOT}/references/prototyping-rules.md` before the first build, and give its path to every sub-agent that builds or reviews. Each pass ends on its checks: seen, system, facts, tells, goal, cuts, version.

## 5. Whose decision

The user decides the goal and scope, which direction wins, what gets merged, a choice between two defensible designs, removing something a user can do, and anything the product doesn't do today. Bring each as a numbered decision with your recommendation and its reason, then wait.

"Go" and "don't stop" turn decisions into your recommended answers, logged under **Decisions** beside the alternatives. The pick of a direction still waits for the user unless they hand that over too.

When the user asks for one specific fix, name the rule behind it, apply the rule everywhere it holds, and report the other places it changed. One-off edits are for the very end.

A prototype is done when each situation in the brief works: the user in it knows what to do, wants to, and can. Covering every use case is a lower bar.

## 6. Replies

A reply is a status note the user reads in half a minute. The prototype and `SESSION.md` carry the design.

- First line: the outcome, or the decision you need.
- Then only the parts that apply. **Done**: one line per file or direction, its path and up to twelve words on what it is. **Not done**: one line each, including anything not seen or not verified. **Yours**: numbered decisions, one line each, with your recommendation.
- Four things always get their own line when they exist: new components, new capabilities, what this pass cut, and "not seen".
- Last line: the stages, for example `Diverge ✓ · Converge ● · Evaluate ○ · Polish ○`.
- Aim for 150 words; 200 is the ceiling, lists and tables included. The one reply that carries the basics and the brief questions may run to 300. The walkthrough of the flow, the list of states, why the design is right and how you checked it are in the files; the user asks when they want them.
