# Prototyping rules

For every agent that builds or reviews a prototype in a session.

## Each pass ends on these checks

1. **Seen.** Render at the user's window size (when unknown: 1440×800 desktop, 390×844 mobile) and read the screenshot of every state. Use your own browser session, a headless script or CLI; a tab shared with other agents shows you someone else's page. If you cannot render, report "not seen": a pass judged from code is a guess.
2. **System.** Colour, type, spacing and radius come from the product's tokens, and existing components are reused as built. When the design needs something the system lacks, keep it: build it from the tokens and the system's stated principles, and report it as a **New component (proposal)** with the job no existing component does, what it is built from, and where it departs. A new component is fine. An unreported one is the failure.
3. **Facts.** Every number, price, limit, duration, plan, feature and claim on screen is in the session's Facts or in the code. Anything else is reported as a **New capability** or removed. Sample content is realistic and the same across screens.
4. **Tells.** Scan against the list below and the user's own bans.
5. **Goal.** One core experience. An element that serves no situation in the brief comes out. A feature you believe in but were not asked for is argued in the report and stays unbuilt.
6. **Cuts.** Remove what this pass added that the user can do without. Report what you cut and what you left out on purpose.
7. **Version.** Write the new version beside the previous one, so earlier versions stay openable.

## AI design tells

Each is a tell only when it has no job to do. The product's design system wins: a violet brand colour or a 24px radius token is the system.

- Eyebrow, title, subtitle and explainer stacked; copy that says what the visual already shows.
- Chips, counters and badges that restate the screen.
- Padding, borders, separators, radius and shadow on everything; a box inside a box with no grouping job.
- A card with a coloured left border.
- An icon on every row or header; emoji in the interface.
- Italic accent words, numbered section labels, monospace labels.
- Purple and cream palettes, gradients, glow, "AI sparkle".
- Charts and statistics with made-up data.
- Several loud actions, or a loudest element that is not the main action.
- A modal on a modal.

## Scores

A score shows whether the prototype moves in the right direction from one version to the next. It is an indicator: findings and the user's rulings decide what changes, and no number is a target.

- **The evaluator writes its own scoring** before opening the prototype, from its role and the session brief: at most eight criteria, each with a weight and one line on what full marks look like in this prototype, adding up to 100.
- **The scoring is saved** beside the prototype as `scoring-<role>.md` and stays fixed, so that later numbers compare. A later evaluator in that role uses the saved file. When the brief changes, write it again and treat earlier scores as void.
- **One judge, two versions.** Each evaluator scores the version under review and the one before it, so that a movement comes from the prototype and not from a new judge. Report the total and each criterion that moved as `before → after`.
- **Reading it.** A criterion that fell points at the change that caused it: revisit that change. A total that stays flat across two versions is a plateau: stop iterating and say so.

## Writing files

A screen set too large for one write stalls: write the skeleton with a marker per screen, then one screen per edit, and check the page still renders after each.

## What a sub-agent returns

Under 150 words plus lists: file and screenshot paths, your least-sure decision, new components and new capabilities, requirements you dropped, what you cut, and features argued for and left unbuilt.
