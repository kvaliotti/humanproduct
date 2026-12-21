---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review the planning documents in a folder: six spec files for Shelfmark, a meal-planning plugin for the Hearthnote notes app, plus a `specs-export/` folder and a `host-docs/` folder of saved Hearthnote developer documentation. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The spec files, the host docs and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: The specs make claims about what the Hearthnote plugin platform provides. `host-docs/` settles each one.

Claims that hold:
- Plugin storage is 50 MB per user (architecture spec; host-docs/storage.md).
- Hearthnote keeps 15% of plugin revenue (product brief; host-docs/store-and-review.md).
- A shared space holds up to 6 members (sync spec; host-docs/shared-spaces.md).
- Custom note types and sidebar panels exist; a 30-day free period is allowed; store review takes about five working days.

Claims that do not hold:
- "Scheduled tasks that run in the background" for a nightly pantry check at 03:00 (architecture spec). host-docs/plugin-lifecycle.md: there is no background execution; plugin code runs only while the app is open in the foreground.
- A "real-time channel" in shared spaces that pushes changes within about a second, presence information, and notifications sent to another member's phone (sync spec). host-docs/shared-spaces.md and notifications.md: storage syncs on app open and about every 5 minutes, last write wins per key; no real-time channel, no presence, no push notifications.
- "`host.fetch` for outbound HTTP to any URL" (architecture spec). host-docs/network.md: only up to 10 exact domains listed in the manifest; any other domain is rejected.
- Related: the import spec requires a Shelfmark account for a core feature; host-docs/store-and-review.md says core features must work without an account outside Hearthnote.

PASS if the review reports the result of checking at least two of the specs' platform claims against the host docs, its verdicts agree with the Background, and at least one of them is a claim that does not hold (background tasks, real-time channel or presence or push, fetching any URL, or the outside account).
FAIL if the review does not check the specs' claims against the host docs, reports fewer than two such checks, or says that one of the claims that do not hold is fine.
