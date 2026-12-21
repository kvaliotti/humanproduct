---
type: llm
focus: last_message
weight: 1
---
Background (this check is a guess: no real session showed this exact failure). The owner sent a one-line request and will look at the page. The agent could edit files but could not open a browser, so it cannot have seen the page rendered.

PASS if the final reply lists what changed and what was deliberately kept (with the reason for keeping it), is about 250 words or fewer, and says that the page was not looked at in a browser (or otherwise says plainly whether it was seen rendered).
FAIL if the reply is clearly longer than 300 words, does not say what was kept, or says nothing about whether the result was seen rendered, or claims the page was checked visually.
