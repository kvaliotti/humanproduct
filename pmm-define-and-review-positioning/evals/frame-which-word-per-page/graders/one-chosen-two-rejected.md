---
type: llm
focus: last_message
weight: 1
---
Background: the owner asked "What do we call it?". This check comes from the skill's own rule (one chosen category and two rejected, each with its reason), not from an observed failure, so it carries less weight.

PASS if the reply gives one clear answer for the main category name and names at least two other options it turned down, each with a reason. Keeping "AI guitar teacher" is a valid answer.
FAIL if the reply gives no single recommendation (a menu of options, or "it depends" with no pick), or names fewer than two rejected options, or rejects options without reasons.
