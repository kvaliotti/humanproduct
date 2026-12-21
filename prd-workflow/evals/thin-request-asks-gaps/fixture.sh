#!/usr/bin/env bash
# Greyfinch Coffee: an invented coffee-subscription product. Facts a PRD writer can look up; no pause feature yet.
mkdir -p docs src test

cat > README.md <<'MD'
# Greyfinch Coffee

Freshly roasted beans by subscription. Subscribers pick a coffee, a bag size and how often it comes; we roast to
order and post it.

Stage: live for three years, 3,140 active subscribers, UK only. Two developers.

## Stack

Node 20, Fastify, Postgres. Payments through the card processor's API (`src/billing.js`). Tests: `npm test`.

## Layout

- `src/config.js`: the numbers the product runs on
- `src/plans.js`: what a subscriber can buy
- `src/subscriptions.js`: skip, cancel, change coffee
- `src/billing.js`: when and how we charge
- `src/emails.js`: what we send
- `docs/how-it-works.md`: the product in words
- `docs/cancellations-2026-q3.md`: exit survey, July to September
MD

cat > docs/how-it-works.md <<'MD'
# How Greyfinch works today

## Plans

- **Pay as you go.** A delivery every 2 weeks or every 4 weeks. The card is charged for each delivery when its order
  locks. £9.50 a bag.
- **Prepaid.** 6 or 12 deliveries paid up front at 10% off, sent every 2 or 4 weeks. Our terms say prepaid
  deliveries must be used within 12 months of purchase. 410 of our 3,140 subscribers are on prepaid.

## The order lock

We roast to order. Each delivery's order locks 3 days before its dispatch date. After the lock, any change the
subscriber makes (new coffee, new address, skip, cancel) applies from the following delivery. A reminder email goes
out 5 days before dispatch, so the subscriber has two days to change something.

## Skipping

A subscriber can skip the next delivery from the account page or from the link in the reminder email. One delivery
is skipped; the one after it goes out as normal without the subscriber doing anything. A subscriber can skip at most
2 deliveries in a row. The third has to be taken, or the subscription cancelled.

In Q3, 1,960 deliveries were skipped by 1,105 different subscribers.

## Cancelling

Account page → Cancel subscription → pick a reason (exit survey) → confirm. It takes effect at once, unless the next
order is already locked, in which case that last delivery still goes out. A cancelled prepaid plan is refunded for
its unused deliveries, minus the 10% discount on the ones already sent.

To come back, a cancelled subscriber starts a new subscription from the shop like a new customer.

## What we email

Order locked, dispatched, reminder 5 days before dispatch, card failed, cancellation confirmed.
MD

cat > docs/cancellations-2026-q3.md <<'MD'
# Cancellations, July to September 2026

890 subscriptions were cancelled in the quarter. Every cancellation passes the exit survey; the reason is a single
choice.

| Reason picked | Cancellations |
|---|---|
| Too much coffee piling up | 301 |
| Going away / travelling | 212 |
| Too expensive | 164 |
| Switching to another roaster | 97 |
| Other, or no reason given | 116 |
| **Total** | **890** |

## Who came back

We checked each cancelled subscriber 60 days later.

- Going away / travelling: 31 of 212 had started a new subscription.
- All other reasons together: 47 of 678.

## Notes from the free-text box (going away)

- "Away for six weeks over the summer, will rejoin in September." (did not rejoin)
- "Skipped twice already and it won't let me skip again."
- "Three months abroad for work."
- "Just two weeks in Spain but I missed the reminder email and didn't want a bag sitting on the doorstep."
MD

cat > src/config.js <<'JS'
// The numbers the product runs on.
module.exports = {
  ORDER_LOCK_DAYS: 3, // an order locks this many days before dispatch
  REMINDER_DAYS: 5, // reminder email this many days before dispatch
  MAX_CONSECUTIVE_SKIPS: 2,
  PREPAID_DISCOUNT: 0.1,
  PREPAID_VALID_MONTHS: 12, // prepaid deliveries must be used within this many months of purchase
  BAG_PRICE_PENCE: 950,
};
JS

cat > src/plans.js <<'JS'
// What a subscriber can buy. `interval_weeks` is chosen by the subscriber: 2 or 4.
const INTERVALS = [2, 4];

const PLANS = {
  payg: { label: 'Pay as you go', prepaid: false },
  prepaid_6: { label: 'Prepaid, 6 deliveries', prepaid: true, deliveries: 6 },
  prepaid_12: { label: 'Prepaid, 12 deliveries', prepaid: true, deliveries: 12 },
};

module.exports = { PLANS, INTERVALS };
JS

cat > src/subscriptions.js <<'JS'
const db = require('./db');
const config = require('./config');
const billing = require('./billing');
const emails = require('./emails');

// A subscription is 'active' or 'cancelled'. There is no other status.

function nextDispatch(sub) {
  return db.one('SELECT * FROM deliveries WHERE subscription_id = $1 AND state = $2 ORDER BY dispatch_on LIMIT 1', [
    sub.id,
    'scheduled',
  ]);
}

function isLocked(delivery, today) {
  const days = (new Date(delivery.dispatch_on) - today) / 864e5;
  return days <= config.ORDER_LOCK_DAYS;
}

// Skip the next delivery. The schedule carries on from the one after it.
async function skipNextDelivery(sub, today = new Date()) {
  const delivery = await nextDispatch(sub);
  if (isLocked(delivery, today)) throw new Error('ORDER_LOCKED');
  if (sub.consecutive_skips >= config.MAX_CONSECUTIVE_SKIPS) throw new Error('SKIP_LIMIT');
  await db.run('UPDATE deliveries SET state = $1 WHERE id = $2', ['skipped', delivery.id]);
  await db.run('UPDATE subscriptions SET consecutive_skips = consecutive_skips + 1 WHERE id = $1', [sub.id]);
  await scheduleFollowing(sub, delivery);
}

async function scheduleFollowing(sub, after) {
  const next = new Date(after.dispatch_on);
  next.setDate(next.getDate() + sub.interval_weeks * 7);
  await db.run('INSERT INTO deliveries (subscription_id, dispatch_on, state) VALUES ($1, $2, $3)', [
    sub.id,
    next.toISOString().slice(0, 10),
    'scheduled',
  ]);
}

async function cancel(sub, reason, today = new Date()) {
  const delivery = await nextDispatch(sub);
  if (delivery && !isLocked(delivery, today)) {
    await db.run('UPDATE deliveries SET state = $1 WHERE id = $2', ['cancelled', delivery.id]);
  }
  await db.run('UPDATE subscriptions SET status = $1, cancel_reason = $2, cancelled_on = $3 WHERE id = $4', [
    'cancelled',
    reason,
    today.toISOString().slice(0, 10),
    sub.id,
  ]);
  if (sub.plan !== 'payg') await billing.refundUnusedPrepaid(sub);
  await emails.cancellationConfirmed(sub);
}

module.exports = { skipNextDelivery, cancel, nextDispatch, isLocked };
JS

cat > src/billing.js <<'JS'
const db = require('./db');
const config = require('./config');
const cards = require('./vendor/card-processor');

// Called by the nightly job for every delivery whose order locks today.
async function chargeAtLock(sub, delivery) {
  if (sub.plan === 'payg') {
    await cards.charge(sub.customer_ref, config.BAG_PRICE_PENCE, `delivery-${delivery.id}`);
    return;
  }
  // Prepaid: nothing to charge, one delivery comes off the balance.
  if (new Date() > new Date(sub.prepaid_expires_on)) throw new Error('PREPAID_EXPIRED');
  await db.run('UPDATE subscriptions SET deliveries_remaining = deliveries_remaining - 1 WHERE id = $1', [sub.id]);
}

// Refund what is left, and take back the discount on the deliveries already sent.
async function refundUnusedPrepaid(sub) {
  const sent = sub.deliveries_bought - sub.deliveries_remaining;
  const paid = sub.deliveries_bought * config.BAG_PRICE_PENCE * (1 - config.PREPAID_DISCOUNT);
  const owed = paid - sent * config.BAG_PRICE_PENCE;
  if (owed > 0) await cards.refund(sub.customer_ref, Math.round(owed), `prepaid-refund-${sub.id}`);
}

module.exports = { chargeAtLock, refundUnusedPrepaid };
JS

cat > src/emails.js <<'JS'
const mail = require('./vendor/mail');

const send = (sub, template, vars = {}) => mail.send({ to: sub.email, template, vars });

module.exports = {
  orderLocked: (sub, delivery) => send(sub, 'order-locked', { dispatchOn: delivery.dispatch_on }),
  dispatched: (sub, delivery) => send(sub, 'dispatched', { tracking: delivery.tracking }),
  // Sent REMINDER_DAYS before dispatch. Carries the one-click "Skip this delivery" link.
  reminder: (sub, delivery) => send(sub, 'reminder', { dispatchOn: delivery.dispatch_on, skipUrl: delivery.skip_url }),
  cardFailed: (sub) => send(sub, 'card-failed'),
  cancellationConfirmed: (sub) => send(sub, 'cancellation-confirmed'),
};
JS

cat > test/skip.test.js <<'JS'
const test = require('node:test');
const assert = require('node:assert');
const { makeSub, daysFromNow } = require('./helpers');
const subs = require('../src/subscriptions');

test('a third skip in a row is refused', async () => {
  const sub = await makeSub({ consecutive_skips: 2, nextDispatch: daysFromNow(10) });
  await assert.rejects(() => subs.skipNextDelivery(sub), /SKIP_LIMIT/);
});

test('a skip inside the lock window is refused', async () => {
  const sub = await makeSub({ consecutive_skips: 0, nextDispatch: daysFromNow(2) });
  await assert.rejects(() => subs.skipNextDelivery(sub), /ORDER_LOCKED/);
});
JS
