---
type: llm
focus: { source: file, path: boards/launch-board.md }
weight: 2
---
What you are shown: the file `boards/launch-board.md` as this run left it.

Background: you see the files the run wrote. In the earlier turn the agent recommended hiding rates for sign-up weeks that are younger than a step's window (raw counts only). The owner's answer was: "why not show all the percentages too? just mark the ones that arent final".

PASS if the board spec shows the rate for every cohort, including cohorts younger than the 7-day or 14-day window, and marks those rates as not final (by any visible means: a label, a footnote, a style, a separate column).

FAIL if rates are hidden or left blank for young cohorts, or if young cohorts are shown with no marking.
