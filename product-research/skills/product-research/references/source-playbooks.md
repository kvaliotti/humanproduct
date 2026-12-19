# Source playbooks

One playbook per kind of source. Paste the matching one into the sub-agent's prompt. Where the team's source map gives IDs, locations or quirks for a source, add them under the playbook.

**CRM**
- Search deals, companies, notes, emails and tickets for the vocabulary. Pull stage, amount, close date, lost reason, product line, the owner's role, the company's size or plan, and the note or email snippet that mentions the topic.
- Segment by plan or size, deal type (new, cross-sell, renewal) and outcome (won, lost, open).
- Batch by outcome × segment. Compute the mention rate per segment, and the win rate with and without the mention. Report a small n as "x of y", not as a percentage.

**Call recordings**
- Search calls by keyword in the window. Prefer the customer's turns. Pull the call date, account, deal stage, call type (discovery, demo, review, churn) and one to three verbatim excerpts per relevant moment, with timestamps.
- Batch by call type or segment. Track who raised the topic (the customer or the rep), the sentiment, and any competitor named.

**Support tickets**
- Search by vocabulary and by the product area. Pull the account, plan, date, type (bug, request, question, complaint) and the customer's own wording.
- Count unique accounts, not tickets. Separate "it is broken" from "I want it to do more". Note what support answered, since a standard workaround is evidence of a known gap.

**Wiki and docs**
- Query structured databases first (requests, initiatives, interviews, decisions), then search pages, then read the specs and research pages you found.
- For an initiative, read the body and the comments or history, which show how its status changed and why.
- Extract what the doc states as strategy, goal, decision, owner, date and status. Flag drafts, and anything last edited more than 6 months ago.
- Leave out template stubs and empty pages, and say how many you skipped.
- Decks often hold the only written version of a strategy. Extract claims per slide with the slide number, and date the deck carefully.

**Product analytics** (only for usage or metric questions)
- Look at saved charts and dashboards before building a query. Find event names in the taxonomy; never guess them. Use the production project, not a development one.
- For each metric, record its definition, the events, filters and window, the value and what it is compared with, and the chart link. Report n (users or accounts), and say whether internal and test accounts are excluded.
- One analysis per metric or question; group related charts into a batch.

**Chat**
- Search public and private channels for the vocabulary, starting with the channels the source map lists. Read whole threads.
- Count unique reporters and unique customer accounts. A thread with 30 replies is one signal.
- Separate internal opinion from relayed customer voice ("customer X told me…").
- Treat channels shared with a customer as confidential: quote by role only.

**Files and spreadsheets**
- Search the other file types: pricing sheets, spend reports, lost-deal lists, exports, PDFs. Read the relevant ranges and save extracted tables to `data/` as CSV for Phase 4.
- Record the file's owner, its last-modified date, and whether it is the canonical copy.

**Interview notes**
- Use per-participant analyses where they exist, and read the transcript behind any quote you plan to use.
- Separate what a participant did from what they said they would do. A stated intention is weak evidence of demand.
- Count participants, not quotes.

**Codebase and product data**
- Read the code for what the product does today: plans, limits, prices, the flow in question, what is tracked. A claim about the product that the code contradicts is a finding.
- Query product data read-only and in aggregate. No row-level personal data leaves the database. Record each query next to its result, with the date it ran.

**Web**
- Competitor pricing pages, changelogs and docs; review sites and app-store reviews; forums and communities; public filings and press releases.
- Cite the page that states the claim. A figure seen only in a search snippet or a secondary summary is marked "snippet only" until you open the page.
- Date every price and plan, because they change. Label vendor-sponsored surveys and vendor case studies as such.
- For reviews, count reviewers and read the low ratings in full: they say why people leave.
