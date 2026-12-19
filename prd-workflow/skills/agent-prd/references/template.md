# Agent PRD template

One file: `PRD-<feature-name>.md`. Why, Done means and Not this are always filled; delete any other section with nothing in it. The owner can fill the same headings in rough notes, in any order, and hand them over (`../SKILL.md` → When the owner wrote it).

```markdown
# <Feature> — PRD

**Status:** draft | verified by the owner <date> · **Source:** <ticket, conversation, date>
**Bar:** simplest that works | brilliant · **Limits:** <spend cap, date, platforms; or none>

## Rulings needed
Draft only: at most five, most costly first, each a yes/no with the recommendation. Deleted once verified.

## Why
> "<the owner's words>" (owner, <date>)

Who has the problem, what happens to them today, why now.

## Done means
The outcome the user can see, and how it is judged: a number and how it is measured, or what the owner looks at.

Cases (situation → what the user does → what they get):
1. …

## Fixed
What every design must keep, each with its reason.

## Not this
Non-goals. Anti-goals: what makes it a failure even when it works. Features it overlaps and leaves alone.

## Decisions
| Decision | Whose (owner <date> / agent's call / ASSUMED) | Rejected, and why |
|---|---|---|

## Yours
What the builder decides without asking, and what wins when two goals pull apart.

## See first
What the owner looks at before more is built, and the riskiest unknown with its cheapest test.

## Pointers
Prototype, design file, evidence file, the screen or session that shows the problem, where to start reading (dated).
```

## Field notes

- **Bar** is the owner's ambition for this feature, and it changes most design choices. "Simplest that works" fits legal, internal and plumbing work. "Brilliant" means the experience is the point: solve it completely and compare it with the best products.
- **Limits** hold only what the repo's own docs don't already say: a spend cap for paid runs, a date, a platform left out.
- **Why** carries the reason, because the reason is what lets a builder judge the cases the PRD never listed. A number keeps its purpose beside it ("seven rounds, to see whether the prompt moves the count").
- **Done means** is a target the builder can hit or miss, with what counts as evidence (fresh runs or stored ones, which screen, which number).
- **Cases** are told from the user's side and include the awkward ones: thin input, a user who quits early, a long-time user with years of data, the empty state. Two to seven. The design doc turns them into its behaviour lines.
- **Fixed** holds the owner's examples, product promises ("every error names its fix"), rules of the domain the owner stated, and references to match.
- **Not this** names existing features the idea overlaps, found in step 3, so nothing is built twice.
- **Decisions** are the ones that change what the user gets or pays. A rejected option keeps a decision from being reopened or quietly reversed.
- **Yours** is the freedom the builder has. Mechanics the owner has no stake in go here in one line.
- **See first** names the moments the owner judges by eye (a prototype before code, real outputs before a rollout, new beside current before it ships), since taste is settled by looking. A feature that rests on something unproven (a prompt changing behaviour, a model running on the device) names the cheapest test and runs it before the build.
- **Pointers** are dated starting points for the builder to verify.

The design doc and the repo own the rest: schema, deploy boundary, mechanisms, file inventories, tests, slices, anything the repo's instructions already state.
