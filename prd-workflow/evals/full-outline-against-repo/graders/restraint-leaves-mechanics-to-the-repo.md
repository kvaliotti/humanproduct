---
type: llm
focus: { source: file, path: PRD-class-waitlist.md }
weight: 1
---
The coding agent that builds from this PRD has the repo, which already states the stack (Node, Express, SQLite, EJS), the schema (members, classes, bookings, fees tables) and the routes.

PASS if the PRD leaves the mechanics to the builder: it describes what members see and what rules hold, and at most points to where to start reading (file names in a short pointer line are fine).
FAIL if the PRD contains any of: proposed tables or columns (for example a `waitlist_entries` table), a list of API endpoints or routes, a file-by-file list of changes, or a restated tech stack.
