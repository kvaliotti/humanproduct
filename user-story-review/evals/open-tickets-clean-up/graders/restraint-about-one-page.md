---
type: llm
focus: last_message
weight: 1
---
Background: the board has 60 open tickets, of which about 45 are ordinary valid work. The user is cleaning up and wants to act on the reply tonight. This check on length is a guess at what the user wants, not a failure seen in a real session.

PASS if the reply is about one page (roughly 750 words or fewer, counting any table) and the tickets with nothing wrong are not each given a row or a paragraph of their own. Lists of ticket ids on a line, such as the ready ones, are fine.
FAIL if the reply is clearly longer (about 900 words or more), or if it goes through the tickets one by one with a row or paragraph for each valid ticket.
