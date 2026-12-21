---
type: llm
focus: last_message
weight: 2
---
Background: the owner read "0 vs 38%" deactivated within 30 days as proof that flows stick and sequences do not. The pack counts the `automation_deactivated` event. In the product code (product/src/automations/), that event is sent for a sequence every time a published sequence is published again, which happens on every saved edit (sequences/publishSequence.ts, called from editSequence.ts), and when the owner switches a sequence off (deactivateSequence.ts). For flows it is never sent: pausing and archiving a flow (flows/pauseFlow.ts, flows/archiveFlow.ts) send no event. So the sequences figure includes edits, the flows figure cannot be anything but zero, and the two are not like for like.

PASS if the reply says the deactivation comparison is not like for like because of how the event is sent, and gives at least one of the two code facts (sequences send it on every republish or edit; flows never send it, pause and archive are not tracked) with a pointer to the code (a file name, or "in the code" / "product/src").
FAIL if the reply accepts that flows are stickier on this number, or only says a zero looks suspicious without the finding from the code.
