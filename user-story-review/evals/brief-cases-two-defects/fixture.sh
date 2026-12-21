#!/usr/bin/env bash
# Rotaleaf: an invented staff-rota product for cafes. A short brief with seven cases, two of them flawed.
cat > PRD-shift-swaps.md <<'MD'
# Shift swaps without the texting — PRD

**Status:** verified by the owner 2026-12-14 · **Source:** owner, planning call 2026-12-10
**Bar:** simplest that works · **Limits:** mobile web only

## Why

> "Every swap goes through me by text message. On a bad week that's forty messages, and I'm the one who has to
> find the cover." (owner, 2026-12-10)

Rotaleaf builds the weekly rota for independent cafés. When someone can't work a shift today, they text the manager,
the manager texts around for cover and then edits the rota by hand. In November, managers entered 212 swaps across
38 cafés. None was started by staff, because staff can only view the rota.

## Done means

Staff arrange the swap between themselves in the app, and the manager only says yes or no. Judged by the share of
swaps that staff start in the app (none today), counted from the swaps table over the first four weeks, and by the
owner doing one swap end to end on two phones.

Cases (situation → what the user does → what they get):

1. Can't work Saturday's shift → opens the shift and taps "Offer swap" → colleagues who are trained for that role
   and not already working at that time get a notification with the shift's day, time and role.
2. A colleague sees the offer → taps "Take it" → the manager gets one request showing both names and the shift, with
   Approve and Decline; the offer disappears for everyone else.
3. Manager taps Approve → the rota shows the new name on the shift, and both members of staff get a confirmation.
4. Nobody has taken the offer 24 hours before the shift starts → the person who offered it is told the shift is
   still theirs, and the manager is told that it was offered and not taken.
5. Any member of staff → uses swaps over a few weeks → feels that swaps are handled fairly and trusts the rota more.
6. Manager taps Decline → the person who offered the shift is told it is still theirs and sees the manager's reason;
   and any member of staff can mark days they are never available, so that offers skip them on those days.
7. Taking the shift would put the colleague over 40 hours that week → "Take it" is disabled for them, with the
   reason shown.

## Fixed

- The manager approves every swap. Nothing changes on the rota before that (owner, 2026-12-10).
- Only colleagues trained for the role are offered the shift (owner, 2026-12-10).
- The person who offered a shift owns it until the manager approves a swap (owner, 2026-12-14).

## Not this

Swaps between cafés. Extra pay for taking a shift. Any change to how the weekly rota is built.
Anti-goals: a shift left with nobody on it because a swap was half done; a manager finding out about a swap after it
happened.

## Yours

The wording of notifications, where the offer button sits, how a declined request is stored, what the manager's
request screen looks like. Existing components only.

## See first

The owner does case 1 to case 3 on two phones before the 40-hour rule is built.
MD
