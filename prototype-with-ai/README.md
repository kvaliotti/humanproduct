# prototype-with-ai

Product design prototyping with an AI agent, run as a session with stages. Based on the Human-Led Product post "How to create prototypes with AI that go beyond superficial forms and flows".

The agent asks for the decisions that are yours (the goal, the direction, what to cut), looks up the facts in your code, and keeps the basics true on every pass: it works in your codebase, looks at what it built, stays in your design system, names every new component as a proposal, invents no product facts, and avoids the usual AI design tells.

```
/plugin marketplace add kvaliotti/humanproduct
/plugin install prototype-with-ai@human-led

/prototype-with-ai:prototype <what to prototype>     # start or continue a session
```

You choose what you want out of the session: explore directions only, take one idea you already have to a finished prototype, run the full flow, or run one stage on a prototype that exists. Progress lives in a `SESSION.md` next to the prototype, so a session survives `/clear` and continues with `/prototype-with-ai:prototype continue`.

## Stages and methods

| Command | What it does |
|---|---|
| `/prototype-with-ai:diverge` | 3–5 different directions from parallel sub-agents. Each gets a lens, a premise and a ban on the obvious answer; one is limited to existing components. |
| `/prototype-with-ai:converge` | One version to take forward: the direction you pick, whole or merged, or an idea you already have. |
| `/prototype-with-ai:evaluate` | Fresh sub-agents review it in the browser: a task walker, a house designer, a context-fit check, and any lenses you name. Each evaluator writes its own scoring for this prototype and scores each version, so you see whether it moves in the right direction; each finding is accepted, rejected or passed to you. |
| `/prototype-with-ai:polish` | Rough edges closed by rule across the whole prototype. |
| `/prototype-with-ai:removal-pass` | A pass that only removes. Cuts that take nothing from the user go into a new version; anything a user can do is asked first. |
| `/prototype-with-ai:image-remix` | A way off a plateau: screenshot and problems through an image model, then rebuild from the parts you like. |
| `/prototype-with-ai:distill-references` | Start from a product that already gets the experience right, or give a new product its design foundation. |

## Needs

A browser tool the agent can drive (Playwright MCP or browser use). Without one it still works and labels every result "not seen". Optional: an image tool for `image-remix`, a design-reference tool for `distill-references`.

Replies are short by contract: the outcome first, then Done, Not done and Yours.
