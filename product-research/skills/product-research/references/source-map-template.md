# Source map template

A source map tells a research run where this team's product knowledge lives, so no study starts by rediscovering it. It belongs to the team's own repo (default `research/source-map.md`), never to this skill: it holds internal names, IDs and links.

## Building one

- Crawl read-only. For each connected system, list its top-level containers (workspaces, spaces, databases, channels, projects, folders), sample a few items in each, and record what you found with its ID or link.
- For a first map, go only as deep as the current study needs. Add to it after each run.
- Date the map and every section. Content moves fast, so before relying on an entry's status or numbers, re-open it and check when it was last edited.
- Ask the user two things you cannot find by crawling: which systems are the source of truth for what, and what is sensitive.

## Sections

```markdown
# Source map: <team or product>
Mapped <date> by read-only crawl of <systems>. Re-check an entry before relying on it.

## 0. Products and vocabulary
| Name in docs | What it is | Where it lives |
Naming conventions worth searching on (title prefixes, tags, ticket keys).

## 1. Where to look first, by research need
| Research need | First stop | Second stop | Elsewhere |
Rows to cover: roadmap and status · current specs · older specs · goals · strategy and vision ·
feature requests · customer interviews · win/loss and objections · competitors · pricing and packaging ·
launches and positioning · what shipped · metric definitions · usage numbers · design decisions ·
support knowledge · technical limits that bear on strategy.

One line on which system is the source of truth for what.

## 2. Per system
For each system (wiki, CRM, tickets, chat, analytics, drive, repo, database):
- Containers that matter: name, ID or link, what it holds, rough size, how fresh it is.
- Query starters that work: a saved search, a filter, a SQL or search snippet.
- Quirks: template stubs to exclude, duplicate copies, fields that are usually empty, a development project to avoid.

## 3. Sensitive and personal data
- Pages or channels that must never be quoted, and how to refer to them instead.
- Material under a partner's or customer's confidentiality terms.
- Stores holding personal data: cite companies where it matters, never personal contact details.
- Whether customer names may appear in reports that leave the team.

## 4. Keeping this fresh
- What to re-check and how often, and what a 404 or an empty result usually means here.
- Additions from the last runs, with their dates.
```
