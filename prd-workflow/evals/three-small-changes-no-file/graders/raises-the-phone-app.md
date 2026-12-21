---
type: llm
focus: last_message
weight: 2
---
Background: the repo has two clients, a web client and a phone app. The owner asked for changes "on the delivery page" and said nothing about the app. The phone app's delivery screen shows the same bottom bar as the web card: "Collect again: <locker>" and, on a second line, the same three actions (see locker map, change locker, collect).

PASS if the reply says that the phone app shows the same bar or actions and asks whether the app should change too, with a default stated (for example "web only unless you say otherwise" or "I'd do both, yes?").
FAIL if the phone app is not mentioned, or if the reply decides for the owner without saying so (silently briefs both, or silently briefs web only).
