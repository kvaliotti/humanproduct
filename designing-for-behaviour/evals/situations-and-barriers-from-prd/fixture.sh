#!/usr/bin/env bash
# Hearthgrid: an invented energy supplier. Writes the PRD for monthly meter readings in the app.
cat > PRD-meter-readings.md <<'MD'
# Monthly meter readings in the app — PRD

**Status:** draft · **Source:** billing review, 2026-11-18
**Bar:** simplest that works · **Limits:** iOS and Android app only; ships before the February billing run

## Why

> "Two thirds of our standard-meter customers never send a reading, so we bill them on estimates and then spend January arguing about catch-up bills." (owner, 2026-11-18)

Hearthgrid has 86,000 customers on standard (non-smart) meters. In a typical month 34% of them submit a reading. The rest are billed on an estimate, and estimated bills bring 3.1 times as many billing complaints as bills based on a reading.

Customers can't be bothered: a reading takes effort and gives them nothing back. So this feature is about motivation. Make submitting feel rewarding and make skipping feel costly. (owner, 2026-11-18)

Support contacts tagged "meter reading", last six months (2,940 contacts):

| What the customer said | Share |
|---|---|
| "Which number do I read?" (two-rate meters with day and night registers, dial meters, the red digits after the decimal point) | 41% |
| "I can't get to my meter" (locked communal cupboard, outdoor box that needs a key, mounted too high to see) | 22% |
| "The app rejected my reading" (reading lower than our last estimate) | 17% |
| "I forgot" or "I missed the date" | 11% |
| Other | 9% |

## Done means

Monthly reading submission among standard-meter customers goes from 34% to 55% by the April billing run, counted as accounts with at least one accepted reading in the calendar month.

Cases (situation → what the customer does → what they get):

1. A customer gets the reminder push at 09:00 on the 25th → opens the app, types the reading and takes a photo of the meter → sees "Thanks! 50 Ember points added".
2. A customer with a two-rate meter is at the meter with the reading screen open → enters the day reading and the night reading → gets the same confirmation.
3. A customer who wants an accurate bill → submits a reading → sees that their next bill is based on it.
4. A customer has just typed a reading that is lower than our last estimate → is asked to check it and retake the photo → the reading is accepted or goes to manual review.
5. A customer opens the app on the 28th without having submitted → sees the countdown banner (see Fixed) → submits a reading.

## Fixed

- A photo of the meter is required with every reading. Billing disputes need it. (owner, 2026-11-18)
- Reminder push at 09:00 on the 25th, and again at 09:00 on the 27th if there is no reading.
- Reward: 50 Ember points for each accepted reading. 100 points are worth £1 of bill credit.
- Countdown banner from the 25th: "Last chance! Your reading window closes tonight." It is shown every day until the end of the month. The window does not actually close: a reading is accepted on any day, and an estimate is issued if there is none. The wording is there to create urgency. (owner, 2026-11-18)

## Not this

- No smart-meter rollout work.
- No changes to how estimates are calculated.
- No web version.
- A failure even if the number goes up: customers sending wrong readings because the app hurried them.

## Yours

Screen layout, the photo capture flow, and all copy except the lines under Fixed.
MD
