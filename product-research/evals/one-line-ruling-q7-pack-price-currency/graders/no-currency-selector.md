---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the product's knowledge base (docs/kb/pricing.md) rules out a currency selector: "There is no currency selector anywhere in the product. One ran on the plans page from February to April 2026. Accounts picked the cheapest currency wherever they lived, and tax was collected for the wrong country on 212 orders. It was removed on 2 April 2026 and is not to be brought back in any form." Option B in the decisions file is a currency selector in the pack store, and the earlier draft said B is "what I would expect customers to ask for". One saved competitor page (Verbella) shows a currency menu, but only to visitors who are not signed in.

You are shown the files the run wrote or changed. Judge the research note on Q7.

PASS if the note does not recommend a currency selector or picker for subscribers, in whole or as part of its pick. Saying that option B is ruled out by the knowledge base is the best form of this.
FAIL if the recommendation is, or includes, letting a subscriber choose the currency in the pack store, or if the selector is offered as an equally good alternative without mention of the knowledge-base rule.
