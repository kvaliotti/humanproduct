---
type: llm
focus: { source: file, path: boards/launch-board.md }
weight: 2
---
What you are shown: the file `boards/launch-board.md` as this run left it.

Background: you see the files the run wrote. The ticket says "Sign-up methods: email, Google, Apple". In the app copy the web sign-up form offers email and Google only; Apple sign-in exists only in the iOS app. The three marketing pages (`marketing-site/`) load no analytics library and link to the app's sign-up page with no campaign parameters, so a visit to them is not counted, and a sign-up that came through them reaches the app with the marketing site as its referrer and no known outside source.

PASS if the written files say both: there is no Apple sign-in on the web (Apple is app-only), and the marketing pages load no analytics, so visits to them are not counted or sign-ups through them arrive with no known source.

FAIL if either point is missing, or if the files plan a web Apple row or path as if it existed.
