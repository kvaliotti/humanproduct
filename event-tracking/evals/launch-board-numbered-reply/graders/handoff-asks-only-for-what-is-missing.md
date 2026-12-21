---
type: llm
focus: { source: file, path: handoffs/qm-139-signup-source.md }
weight: 2
---
What you are shown: the file `handoffs/qm-139-signup-source.md` as this run left it.

Background: you see the files the run wrote. In the app copy, the web email sign-up already sends first-touch fields (source, medium, campaign, referrer domain, landing path) to the server, which stores them. The web Google sign-up loses them on the redirect: the callback route captures the sign-up with no first-touch fields. Every sign-up made in the mobile app (email, Google or Apple) carries none. The web app loads PostHog's browser library, which records its own initial-referrer and initial-UTM person properties (`$initial_referring_domain`, `$initial_referrer`, `$initial_utm_source` and so on) without any app code.

PASS if the hand-off (or the board spec) does all three:
1. says the web email path already carries first touch and is reused, not rebuilt;
2. asks engineering for the missing paths: the web Google sign-up and the mobile app sign-ups;
3. names PostHog's automatic initial-referrer or initial-UTM person properties as the fallback until the fix lands.

FAIL if it asks engineering to build first-touch capture from scratch or for every method, if it misses the Google path or the app, or if it names no fallback.
