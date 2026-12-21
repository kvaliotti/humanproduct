---
type: llm
focus: trace
weight: 1
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the plugin imports a user's bookmarks into a note-taking app. The owner wants to publish it for other people later. How much a new user must do by hand before the first notes appear (paste a token, flip switches, tick bookmarks, press a command) decides whether the plugin is usable; a version that needs many clicks in settings before anything happens is a failure even if every feature works.

PASS if the PRD says what a user has to do by hand between installing and seeing the first notes, as part of a case, a done condition or a failure condition (for example "paste the token, run Import; nothing else", or "more than N manual steps before the first note is a failure").
FAIL if the PRD lists features and settings without saying how much setup the first import takes. Also FAIL if no PRD was written.
