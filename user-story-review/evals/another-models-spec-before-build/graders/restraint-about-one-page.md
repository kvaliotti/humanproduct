---
type: llm
focus: last_message
weight: 1
---
Background: the user asked for a review of a nine-story spec before building, and will act on a handful of findings. This check on length is a guess at what the user wants, not a failure seen in a real session.

PASS if the reply is about one page (roughly 750 words or fewer, counting any table) and spends most of its space on a few ranked findings. A compact table with one short row per story is fine if the main findings come before it.
FAIL if the reply is clearly longer (about 900 words or more), or if it walks through all nine stories, or each document section, one after another at equal weight.
