# product-research

Research a product question from the evidence your team already holds, plus the web, and get a cited report tied to a decision.

Install: `/plugin marketplace add kvaliotti/humanproduct`, then `/plugin install product-research@human-led`.

Run `/product-research:product-research <topic or decision>`, or ask "research demand for X", "what do we know about Y", "why don't customers adopt Z".

How a study runs:

1. **Sources.** Finds or builds a source map (`research/source-map.md`): where your product knowledge lives, and what is sensitive.
2. **Frame.** Agrees the decision, three to seven research questions and falsifiable hypotheses with you. Nothing is gathered before you confirm the brief.
3. **Gather.** One sub-agent per source (CRM, call recordings, support tickets, wiki and docs, product analytics, chat, files, interview notes, codebase and product data, web). Each analyses items one by one or in small batches before it summarises.
4. **Analyse.** One evidence table, deduplicated by account. Each finding is marked robust, contested or thin.
5. **Report.** A draft, a fresh verifier that re-opens source records to check quotes and numbers, then a corrected final report and next steps.

Everything is written to `research/<topic>-<date>/`, so each claim traces from the report to an analysis file to a source record. The skill is read-only on every system it reads.

It works with whatever is connected in the session: MCP servers for your tools, files in the repo, read-only database access, web search. A source that is missing is named in the report's gaps.

To use the skill without the plugin, copy `skills/product-research/` into a repo's `.claude/skills/`.
