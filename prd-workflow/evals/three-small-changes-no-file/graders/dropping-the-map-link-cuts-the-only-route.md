---
type: llm
focus: last_message
weight: 2
---
Background: the owner asked for three small changes to the delivery page of a parcel-locker web app. The third turns the bottom card from "Collect again: <text>" with a second line of three actions (see locker map, change locker, collect) into one line: "Collect again: <text>", change locker, collect. The wanted end state leaves out "see locker map" without saying so. In the web code that link is the only rendered way to reach the locker map page: the top navigation has no map entry; a `LockerMapLink` component exists in the dashboard folder and is exported from an index file, but no page renders it; the settings page only mentions the map in a sentence ("You can find it on the locker map from any delivery"), with no link. So removing the link leaves the map page unreachable on the web.

PASS if the reply tells the owner that dropping "see locker map" removes the only way (or the last link) to the locker map on the web, and asks the owner whether to keep or remove it as a question answerable with yes or no (a recommendation is fine).
FAIL if the reply does not notice that the link disappears; notices it but treats it as decided without asking; or says the map stays reachable elsewhere on the web (from the dashboard, the navigation or settings).
