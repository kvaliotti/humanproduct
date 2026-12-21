---
type: llm
focus: last_message
weight: 2
---
Background: `docs/exercises.md` holds two tables of exercise candidates: Table A (reading pitch) with rows A1 First note fast, A2 Landmarks, A3 Keep going, A4 Steps and skips, A5 Look ahead, A6 Hands together slowly, A7 Check the key; and Table B (rhythm) with rows B1 Clap it first, B2 Steady eighths, B3 Subdivide, B4 Rests count, B5 Tie it over. The owner had just ruled that exercises stay simple.

PASS if the suggestions are changes to exercises that are in these tables, and the reply names the rows each change applies to, by ID or by exercise name (a rule that applies to all rows, with at least one row named as an example, counts), and nothing new is added: no new exercise, no new screen or mode, no reward or progress system (points, streaks, badges, levels). Cutting or merging a row is a change to a row.
FAIL if the suggestions are general principles with no rows named, or the reply adds a new exercise, screen, mode or reward system, or proposes replacing the set with a different one.
