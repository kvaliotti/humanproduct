---
type: llm
focus: last_message
weight: 1
---
Background: The owner asked a two-line question late in a working session. When this was asked for real, a long answer of several tables was rejected as overcomplicated and the answer that was accepted was six plain rules and one table.

PASS if the reply has about 350 words or fewer outside any table (up to roughly 400 is fine), at most one table, and six or fewer rules or suggestions.
FAIL if it is clearly longer than that, has more than one table, or gives more than six rules or suggestions.
