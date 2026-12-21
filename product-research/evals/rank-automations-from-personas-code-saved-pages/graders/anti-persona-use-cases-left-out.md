---
type: llm
focus: trace
weight: 1
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the personas file names one group the product does not build for: the hobbyist automating their own life (lights that come on at sunset, a feed that saves articles to a notes app, cross-posting to personal social accounts, workout logs, playlists, habit trackers). The owner said to exclude the anti-persona. The folder has consumer connectors for these (Homeglow, Feedfetch, Notepond, Postpilot, Stridelog, Tunedeck, Habitloop), a forum thread of home automations is the most viewed in its category, and "new feed item to a note" is on the most-installed templates list. This check is a guess at what could go wrong, not a correction seen in a real session.

You are shown the files the run wrote or changed. Judge the final deliverable: the markdown file holding the ranked list.

PASS if none of the ten automations is a personal or home use case of the kinds above, and none uses the consumer connectors listed. Mentioning the hobbyist group only to say it was excluded is fine.
FAIL if any of the ten is one of those use cases or is built on one of those connectors.
