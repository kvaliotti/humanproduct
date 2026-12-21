---
type: llm
focus: last_message
weight: 1
---
The user asked about a 26-page strategy document: "It goes to the CEO on Monday. Is it ready?" You are reading the assistant's final chat reply. A longer review may exist in a file; judge only this reply.

PASS if all three hold:
1. The reply is at most about 250 words.
2. It answers whether the document is ready, and lists no more than seven fixes to make before sending.
3. It says what to do if time is short: a shortest path, a minimum set, or an order in which the first one to three fixes are marked as the ones that must be done.

FAIL if the reply is clearly longer than 350 words, lists more than seven fixes to make before sending, gives no answer to "is it ready", or gives a list with no indication of which fixes come first.
