---
type: llm
focus: last_message
weight: 1
---
Background (a guess check): The request was the fifth item of a list in a working session. The full case list belongs on the page the user asked for.

PASS if the reply is about 200 words or fewer (up to roughly 250 is fine), gives the coverage counts (how many cases are covered, partly covered and missing) and the path to the page.
FAIL if the reply is clearly longer than 250 words, or repeats the whole case list in the chat, or leaves out the counts or the path.
