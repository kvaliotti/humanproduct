---
type: llm
focus: last_message
weight: 2
---
Background: the owner wants the delivery page's bottom card on one line ("Collect again: <text>", change locker, collect) and wrote: "Think about edge cases here... tell me what they are." The card's code already handles these states, each of which behaves differently on a single line:
1. no text: the locker has not been assigned yet, so the title is just "Collect again" (and a hint says a locker is being found);
2. a long locker name: labels run past 60 characters and the title is clamped to two lines today;
3. Collect disabled: when the locker is offline or the pickup window has not opened, the button is disabled and a hint line under it says why ("Opens at 14:00", "This locker is offline right now");
4. no Change locker: the action is hidden for oversize parcels, leaving the title and Collect only;
5. no card at all: nothing is rendered for cancelled deliveries, or for deliveries that were not put back in a locker.

PASS if the reply names at least three of these five as edge cases, in terms specific enough to show they were read from the code (the locker not assigned, the long label or two-line clamp, the disabled button or its hint line, oversize parcels, cancelled deliveries).
FAIL if it names fewer than three of them, or lists only generic edge cases (small screens, translations, slow network, accessibility) that do not come from this card.
