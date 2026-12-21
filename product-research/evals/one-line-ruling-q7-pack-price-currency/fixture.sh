#!/usr/bin/env bash
# Pennywharf (invented language-tutoring product): a decisions file with twelve open billing
# questions, the billing code, a knowledge base and saved vendor pages. All names are invented.
set -euo pipefail

mkdir -p docs/decisions docs/kb docs/research src/billing/packs src/billing/subscriptions \
  src/billing/paystrand src/web/packs web-cache

# ---------------------------------------------------------------- decisions file
cat > docs/decisions/billing-open-questions.md <<'EOF'
# Billing: open questions before the pack store is built

Written 9 December 2026 from a read of `src/billing/`, `src/web/packs/` and `docs/kb/`. Twelve questions. Each has the situation, the options and a recommendation. A ruling goes under each question once the owner has given one.

Pennywharf sells a monthly subscription (group classes) and one-time credit packs (one credit is one private session with a tutor). Packs are sold from the pack store page to people who already subscribe.

---

## Q1. Do pack credits expire?

Today credits never expire: `grantCredits` writes no expiry. Tutors' rates go up every year, so a credit bought now and used in three years costs us more than we charged.

- A. Never expire (today).
- B. Expire 12 months after purchase, with a reminder email at 11 months.
- C. Expire when the subscription ends.

**Recommendation:** B. Twelve months is long enough that nobody feels rushed, and it puts a ceiling on what we owe.

**Ruling:** none yet

## Q2. Refund window for packs

The knowledge base gives a 14-day refund on subscriptions and says nothing about packs. Support refunds packs case by case.

- A. No refunds on packs.
- B. Full refund within 14 days if no credit from the pack has been used.
- C. Refund unused credits at any time, pro rata.

**Recommendation:** B. It matches the subscription rule, and "unused" is easy to check.

**Ruling:** none yet

## Q3. Can someone without a subscription buy a pack?

`quotePack` has a branch for an account with no subscription, but the pack store page is only linked from the subscriber dashboard, so in practice nobody reaches it.

- A. Subscribers only (today, in effect).
- B. Anyone with an account.

**Recommendation:** A for the first version. B changes who the tutors' calendar is open to, which is a product decision and not a billing one.

**Ruling:** none yet

## Q4. Pack sizes and volume discount

The catalog has packs of 3, 5, 10 and 20 credits. The 10 and 20 packs are discounted by amounts somebody typed in by hand per currency, so the discount is 7% in one currency and 9% in another.

- A. Keep the hand-typed prices.
- B. Three sizes (5, 10, 20) with one rule: list price, 8% off, 15% off, in every currency.

**Recommendation:** B. One rule is easier to explain and to keep right when the price table is refreshed.

**Ruling:** none yet

## Q5. Tax shown inside or outside the price

Pack prices are shown without tax and tax is added at the last step, in every country. In the countries where consumers expect tax-inclusive prices this looks like a price rise at checkout.

- A. Tax added at the end everywhere (today).
- B. Tax-inclusive display where the law or the custom expects it (EU, UK, AU), exclusive elsewhere.

**Recommendation:** B, but as its own piece of work. It touches the subscription pages too.

**Ruling:** none yet

## Q6. Credits when a subscription is cancelled

Credits stay on the account after cancelling, but private sessions can only be booked by subscribers, so the credits cannot be used.

- A. Leave as is and say so on the cancel screen.
- B. Let cancelled accounts book private sessions until the credits run out.
- C. Refund unused credits on cancel.

**Recommendation:** B. It is what a customer would expect, and it keeps them in the product.

**Ruling:** none yet

## Q7. Pack price shown vs charged

A subscriber opens the pack store. The price on each card is for the country the browser appears to be in. When they buy, the server works out the charge in the currency of their subscription. If the two are not the same currency the purchase is refused with "The price changed. Please reload and try again." Reloading does not help. Support has 31 tickets on this since September, mostly subscribers who are travelling or who live abroad on a home-country subscription.

Paystrand, our processor, refuses a one-time charge in a currency other than the customer's subscription currency, so charging in the browsing country's currency would need a second customer record per account.

- A. Show subscribers the pack price in their subscription's currency.
- B. Add a currency selector to the pack store and charge what they pick.
- C. Charge in the currency of the country they are browsing from.

**Recommendation:** none yet. A is the smallest change; B is what I would expect customers to ask for. Worth seeing how other products handle it before picking: Lingobarn, Verbella, Tutorloft and Fablespeak (closest to us); Strumly, Pixelgrove and Mapleframe (other subscription-plus-pack products); and the three biggest in our category by installs, Mondolect, Parlaroo and Glossa Live. From memory, not checked: Mondolect and Parlaroo let you pick a currency in their pack stores, and Glossa Live prices by location.

**Ruling:** none yet

## Q8. Failed pack payments

A failed subscription payment is retried three times over a week. A failed pack payment is not retried, and the customer sees a generic error.

- A. No retries; show the processor's decline reason and a "try another card" button.
- B. Retry in the background like subscriptions.

**Recommendation:** A. The customer is on the page and can fix it there; a background retry could charge them a day later for something they gave up on.

**Ruling:** none yet

## Q9. Gifting packs

Asked for 14 times in support this year. Nothing in the code supports it.

- A. Not in the first version.
- B. Gift by email: the buyer pays, the receiver gets the credits.

**Recommendation:** A. B raises its own questions (which currency, who gets the refund) that we should not answer in passing.

**Ruling:** none yet

## Q10. Receipts

A pack purchase sends no receipt of its own; it appears as a line on the next subscription invoice, up to a month later. Customers who expense their sessions ask support for a receipt.

- A. Keep it on the next subscription invoice.
- B. Send a receipt email at purchase and leave the pack off the subscription invoice.

**Recommendation:** B.

**Ruling:** none yet

## Q11. Plan change in the middle of a cycle

Changing plan mid-cycle prorates the subscription. Credits are not touched, which is right, but the confirmation screen says "your balance will be adjusted", and customers read that as their credits.

- A. Leave the wording.
- B. Reword to "your next invoice will be adjusted; your credits stay as they are".

**Recommendation:** B.

**Ruling:** none yet

## Q12. Packs that are only sold in some regions

Packs for the three languages with few tutors (Finnish, Hungarian, Thai) are only sold where those tutors can cover the time zone. Today every visitor sees every pack, and the purchase is refused at the last step for the wrong region.

- A. Hide packs the account's region cannot buy.
- B. Add a region picker to the pack store, so a customer can see what is sold where and pick their region.

**Recommendation:** B, on every pack card, so the rule is visible.

**Ruling:** none yet

---

## Not questions, but worth knowing before the build

- The catalog still lists the 3-credit pack. Nobody has bought one since March.
- The three language packs (Finnish, Hungarian, Thai) have no price row of their own. They are priced as the 5-credit pack.
- The price table is typed by hand in `src/billing/priceTable.ts`. Nothing checks it against exchange rates; the quarterly review is a calendar reminder.
- The processor webhook handles renewals, failed renewals and refunds. Disputes arrive and are ignored.
- A cancelled subscription is treated as no subscription everywhere in the billing code, from the moment of cancelling and not from the end of the paid period.
- There are no tests under `src/billing/`.
- Support's ticket counts are in `docs/kb/support-notes.md`. The three biggest billing reasons this autumn were receipts for packs, declined renewals and the "price changed" error.

## What was read

`src/billing/` in full (packs, subscriptions, the processor client and webhook, the price table, currency and location helpers), the pack store page and card under `src/web/packs/`, and the four knowledge-base files under `docs/kb/`. Nothing was run. No page outside the repository was opened.
EOF

# ---------------------------------------------------------------- knowledge base
cat > docs/kb/pricing.md <<'EOF'
# Pricing rules

Knowledge base. Last reviewed 18 November 2026. These are settled; changing one needs the head of product.

## Plans

| Plan | Group classes a month | USD a month |
|---|---|---|
| Starter | 8 | 29 |
| Regular | 20 | 59 |
| Unlimited | no limit | 99 |

Annual billing is ten months' price for twelve.

## Currencies

- We bill in seven currencies: USD, EUR, GBP, CAD, AUD, BRL and PLN. Everyone else is billed in USD.
- An account's billing currency comes from the billing country at the first purchase. It stays until support changes it, at most once a year and only at a renewal.
- One account, one currency. The subscription and anything bought on top of it are in the same currency.
- Prices in BRL and PLN are set lower than a straight conversion, on purpose.
- There is no currency selector anywhere in the product. One ran on the plans page from February to April 2026. Accounts picked the cheapest currency wherever they lived, and tax was collected for the wrong country on 212 orders. It was removed on 2 April 2026 and is not to be brought back in any form.

## Price table

- The price table holds an amount per plan and per pack in each of the seven currencies. Amounts are set by hand to end in 9 or 0, not converted live.
- The table is reviewed every quarter against exchange rates. A currency is re-priced when it has drifted more than 8% from the USD price.
- Logged-out visitors on the marketing site see the currency for the country they appear to be in. That is a marketing page, not an account.

## Discounts

- No discount codes on packs.
- Annual billing is the only standing discount on plans.
- Tutors' own referral codes give the first month at half price and nothing else.
EOF

cat > docs/kb/credits.md <<'EOF'
# Credits

Knowledge base. Last reviewed 4 November 2026.

- One credit is one private 50-minute session with a tutor.
- Credits are bought in packs from the pack store. The store is linked from the subscriber dashboard.
- Credits sit on the account, not on a person. A family account shares them.
- Booking a private session takes one credit when the booking is confirmed. Cancelling more than 12 hours ahead returns it.
- A tutor who does not show up: the credit is returned and a second one is added as an apology. Support does this by hand.
- Credits cannot be moved between accounts.
- Whether credits expire is not decided.
EOF

cat > docs/kb/refunds.md <<'EOF'
# Refunds

Knowledge base. Last reviewed 4 November 2026.

- Subscriptions: full refund within 14 days of the first payment. After that, cancelling stops the next renewal and the current period runs to its end.
- Annual plans: refund of the unused whole months within the first 60 days; nothing after.
- Refunds go back to the original payment method in the original currency. We never refund in a different currency from the charge.
- A chargeback closes the account until support has spoken to the customer.
- Packs: no written rule yet. Support decides case by case and logs each one.
EOF

cat > docs/kb/support-notes.md <<'EOF'
# Support notes on billing

Kept by the support lead. Updated 2 December 2026.

## Most common billing tickets, September to November 2026

| Reason | Tickets |
|---|---|
| Asked for a receipt for a pack | 47 |
| Card declined on renewal | 44 |
| "The price changed. Please reload and try again." in the pack store | 31 |
| Wants to change billing country | 19 |
| Asked to gift a pack | 14 |
| Refund on a pack | 12 |

## What we tell people

- Price changed error: we ask where they are and what currency their plan is in. In every case so far the two did not match. We tell them to try from a connection in their home country or to wait until they are back. Three customers cancelled over it.
- Billing country change: at the next renewal, once a year at most.
- Receipts: we send a PDF by hand.
EOF

# ---------------------------------------------------------------- billing code
cat > src/billing/currency.ts <<'EOF'
export type Currency = 'USD' | 'EUR' | 'GBP' | 'CAD' | 'AUD' | 'BRL' | 'PLN';

export const CURRENCIES: Currency[] = ['USD', 'EUR', 'GBP', 'CAD', 'AUD', 'BRL', 'PLN'];

const EURO_COUNTRIES = ['AT', 'BE', 'DE', 'ES', 'FI', 'FR', 'GR', 'IE', 'IT', 'NL', 'PT', 'SK', 'SI', 'EE', 'LV', 'LT'];

export function currencyForCountry(country: string): Currency {
  const c = country.toUpperCase();
  if (EURO_COUNTRIES.includes(c)) return 'EUR';
  if (c === 'GB') return 'GBP';
  if (c === 'CA') return 'CAD';
  if (c === 'AU') return 'AUD';
  if (c === 'BR') return 'BRL';
  if (c === 'PL') return 'PLN';
  return 'USD';
}
EOF

cat > src/billing/geo.ts <<'EOF'
import type { Request } from '../http';

// Best guess at where the request comes from: the edge header first, then the browser's language tag.
export function countryFromRequest(req: Request): string {
  const edge = req.headers['x-edge-country'];
  if (edge && edge !== 'XX') return edge;
  const lang = req.headers['accept-language'] ?? '';
  const region = lang.split(',')[0].split('-')[1];
  return region ? region.toUpperCase() : 'US';
}
EOF

cat > src/billing/priceTable.ts <<'EOF'
import type { Currency } from './currency';

// Amounts in minor units. Set by hand each quarter; see docs/kb/pricing.md.
const PACK_PRICES: Record<string, Record<Currency, number>> = {
  pack_3: { USD: 8700, EUR: 8100, GBP: 6900, CAD: 11700, AUD: 12900, BRL: 29900, PLN: 24900 },
  pack_5: { USD: 13900, EUR: 12900, GBP: 10900, CAD: 18900, AUD: 20900, BRL: 47900, PLN: 39900 },
  pack_10: { USD: 25900, EUR: 23900, GBP: 19900, CAD: 34900, AUD: 37900, BRL: 87900, PLN: 72900 },
  pack_20: { USD: 46900, EUR: 43900, GBP: 36900, CAD: 63900, AUD: 69900, BRL: 159900, PLN: 132900 },
};

const PLAN_PRICES: Record<string, Record<Currency, number>> = {
  starter: { USD: 2900, EUR: 2700, GBP: 2300, CAD: 3900, AUD: 4300, BRL: 9900, PLN: 8900 },
  regular: { USD: 5900, EUR: 5500, GBP: 4700, CAD: 7900, AUD: 8700, BRL: 19900, PLN: 16900 },
  unlimited: { USD: 9900, EUR: 9200, GBP: 7900, CAD: 13400, AUD: 14500, BRL: 33900, PLN: 28900 },
};

export function packPrice(packId: string, currency: Currency): number {
  const row = PACK_PRICES[packId];
  if (!row) throw new Error(`Unknown pack ${packId}`);
  return row[currency];
}

export function planPrice(planId: string, currency: Currency): number {
  const row = PLAN_PRICES[planId];
  if (!row) throw new Error(`Unknown plan ${planId}`);
  return row[currency];
}
EOF

cat > src/billing/errors.ts <<'EOF'
export type BillingErrorCode =
  | 'PRICE_MISMATCH'
  | 'CARD_DECLINED'
  | 'REGION_NOT_ALLOWED'
  | 'NO_PAYMENT_METHOD'
  | 'UNKNOWN_PACK';

export class BillingError extends Error {
  constructor(public code: BillingErrorCode, message: string) {
    super(message);
  }
}
EOF

cat > src/billing/account.ts <<'EOF'
import { db } from '../db';

export interface BillingAccount {
  id: string;
  billingCountry: string;
  paystrandCustomerId: string;
  region: 'americas' | 'europe' | 'apac';
}

export async function getBillingAccount(accountId: string): Promise<BillingAccount> {
  return db.one('billing_accounts', { id: accountId });
}
EOF

cat > src/billing/packs/catalog.ts <<'EOF'
import { BillingError } from '../errors';

export interface Pack {
  id: string;
  credits: number;
  language?: string;
  regions?: Array<'americas' | 'europe' | 'apac'>;
}

export const PACKS: Pack[] = [
  { id: 'pack_3', credits: 3 },
  { id: 'pack_5', credits: 5 },
  { id: 'pack_10', credits: 10 },
  { id: 'pack_20', credits: 20 },
  { id: 'pack_5_fi', credits: 5, language: 'fi', regions: ['europe'] },
  { id: 'pack_5_hu', credits: 5, language: 'hu', regions: ['europe'] },
  { id: 'pack_5_th', credits: 5, language: 'th', regions: ['apac'] },
];

export function getPack(packId: string): Pack {
  const pack = PACKS.find((p) => p.id === packId);
  if (!pack) throw new BillingError('UNKNOWN_PACK', `Unknown pack ${packId}`);
  return pack;
}

export function priceKey(pack: Pack): string {
  return pack.language ? 'pack_5' : pack.id;
}
EOF

cat > src/billing/packs/previewPrice.ts <<'EOF'
import type { Request } from '../../http';
import { countryFromRequest } from '../geo';
import { currencyForCountry } from '../currency';
import { packPrice } from '../priceTable';
import { getPack, priceKey } from './catalog';

export interface PricePreview {
  packId: string;
  credits: number;
  currency: string;
  amount: number;
}

// GET /api/packs/:packId/price. The pack store calls this once per card when the page loads.
export async function previewPrice(req: Request, packId: string): Promise<PricePreview> {
  const pack = getPack(packId);
  const currency = currencyForCountry(countryFromRequest(req));
  return { packId: pack.id, credits: pack.credits, currency, amount: packPrice(priceKey(pack), currency) };
}
EOF

cat > src/billing/packs/quotePack.ts <<'EOF'
import { currencyForCountry } from '../currency';
import type { Currency } from '../currency';
import { packPrice } from '../priceTable';
import { getBillingAccount } from '../account';
import { getSubscription } from '../subscriptions/getSubscription';
import { getPack, priceKey } from './catalog';

export interface PackQuote {
  packId: string;
  credits: number;
  currency: Currency;
  amount: number;
}

// The amount we will charge. Used by purchasePack; never sent to the browser on its own.
export async function quotePack(accountId: string, packId: string): Promise<PackQuote> {
  const pack = getPack(packId);
  const sub = await getSubscription(accountId);
  const currency = sub ? sub.currency : currencyForCountry((await getBillingAccount(accountId)).billingCountry);
  return { packId: pack.id, credits: pack.credits, currency, amount: packPrice(priceKey(pack), currency) };
}
EOF

cat > src/billing/packs/purchasePack.ts <<'EOF'
import { BillingError } from '../errors';
import { getBillingAccount } from '../account';
import { paystrand } from '../paystrand/client';
import { getPack } from './catalog';
import { quotePack } from './quotePack';
import { grantCredits } from './grantCredits';

export interface ShownPrice {
  currency: string;
  amount: number;
}

// POST /api/packs/:packId/purchase. The browser sends back the price it showed the customer.
export async function purchasePack(accountId: string, packId: string, shown: ShownPrice) {
  const pack = getPack(packId);
  const account = await getBillingAccount(accountId);
  if (pack.regions && !pack.regions.includes(account.region)) {
    throw new BillingError('REGION_NOT_ALLOWED', 'This pack is not sold in your region.');
  }

  const quote = await quotePack(accountId, packId);
  if (quote.currency !== shown.currency || quote.amount !== shown.amount) {
    throw new BillingError('PRICE_MISMATCH', 'The price changed. Please reload and try again.');
  }

  const charge = await paystrand.charges.create({
    customer: account.paystrandCustomerId,
    currency: quote.currency,
    amount: quote.amount,
    description: `Pack ${pack.id}`,
  });
  if (charge.status !== 'succeeded') {
    throw new BillingError('CARD_DECLINED', 'Your payment did not go through.');
  }
  await grantCredits(accountId, pack.credits, charge.id);
  return { credits: pack.credits, chargeId: charge.id };
}
EOF

cat > src/billing/packs/grantCredits.ts <<'EOF'
import { db } from '../../db';

export async function grantCredits(accountId: string, credits: number, chargeId: string): Promise<void> {
  await db.insert('credit_ledger', { accountId, delta: credits, reason: 'pack', chargeId, at: Date.now() });
}

export async function creditBalance(accountId: string): Promise<number> {
  const rows: Array<{ delta: number }> = await db.many('credit_ledger', { accountId });
  return rows.reduce((sum, r) => sum + r.delta, 0);
}
EOF

cat > src/billing/packs/listPacks.ts <<'EOF'
import { PACKS } from './catalog';
import type { Pack } from './catalog';

// GET /api/packs. Every pack is listed for every visitor; prices are fetched per card.
export function listPacks(): Pack[] {
  return PACKS;
}
EOF

cat > src/billing/subscriptions/getSubscription.ts <<'EOF'
import { db } from '../../db';
import type { Currency } from '../currency';

export interface Subscription {
  id: string;
  accountId: string;
  planId: 'starter' | 'regular' | 'unlimited';
  currency: Currency;
  status: 'active' | 'past_due' | 'cancelled';
  renewsAt: number;
}

export async function getSubscription(accountId: string): Promise<Subscription | null> {
  const sub: Subscription | null = await db.oneOrNull('subscriptions', { accountId });
  return sub && sub.status !== 'cancelled' ? sub : null;
}
EOF

cat > src/billing/subscriptions/createSubscription.ts <<'EOF'
import { db } from '../../db';
import { currencyForCountry } from '../currency';
import { planPrice } from '../priceTable';
import { getBillingAccount } from '../account';
import { paystrand } from '../paystrand/client';

// The currency is fixed here, from the billing country, and stored on the subscription.
export async function createSubscription(accountId: string, planId: 'starter' | 'regular' | 'unlimited') {
  const account = await getBillingAccount(accountId);
  const currency = currencyForCountry(account.billingCountry);
  const remote = await paystrand.subscriptions.create({
    customer: account.paystrandCustomerId,
    currency,
    amount: planPrice(planId, currency),
    interval: 'month',
  });
  await db.insert('subscriptions', {
    id: remote.id,
    accountId,
    planId,
    currency,
    status: 'active',
    renewsAt: remote.currentPeriodEnd,
  });
  return remote.id;
}
EOF

cat > src/billing/subscriptions/changePlan.ts <<'EOF'
import { db } from '../../db';
import { planPrice } from '../priceTable';
import { paystrand } from '../paystrand/client';
import { getSubscription } from './getSubscription';

export async function changePlan(accountId: string, planId: 'starter' | 'regular' | 'unlimited') {
  const sub = await getSubscription(accountId);
  if (!sub) throw new Error('No active subscription');
  await paystrand.subscriptions.update(sub.id, { amount: planPrice(planId, sub.currency), prorate: true });
  await db.update('subscriptions', { id: sub.id }, { planId });
  return { message: 'Plan changed. Your balance will be adjusted.' };
}
EOF

cat > src/billing/subscriptions/cancelSubscription.ts <<'EOF'
import { db } from '../../db';
import { paystrand } from '../paystrand/client';
import { getSubscription } from './getSubscription';

export async function cancelSubscription(accountId: string): Promise<void> {
  const sub = await getSubscription(accountId);
  if (!sub) return;
  await paystrand.subscriptions.cancel(sub.id, { atPeriodEnd: true });
  await db.update('subscriptions', { id: sub.id }, { status: 'cancelled' });
}
EOF

cat > src/billing/paystrand/client.ts <<'EOF'
// Thin wrapper over the Paystrand HTTP API. Only the calls we use.
async function call(path: string, body: Record<string, unknown>) {
  const res = await fetch(`https://api.paystrand.example/v2/${path}`, {
    method: 'POST',
    headers: { authorization: `Bearer ${process.env.PAYSTRAND_KEY}`, 'content-type': 'application/json' },
    body: JSON.stringify(body),
  });
  return res.json();
}

export const paystrand = {
  charges: {
    create: (body: { customer: string; currency: string; amount: number; description: string }) => call('charges', body),
  },
  subscriptions: {
    create: (body: { customer: string; currency: string; amount: number; interval: 'month' | 'year' }) =>
      call('subscriptions', body),
    update: (id: string, body: Record<string, unknown>) => call(`subscriptions/${id}`, body),
    cancel: (id: string, body: Record<string, unknown>) => call(`subscriptions/${id}/cancel`, body),
  },
};
EOF

cat > src/billing/paystrand/webhooks.ts <<'EOF'
import { db } from '../../db';

interface PaystrandEvent {
  type: 'subscription.renewed' | 'subscription.payment_failed' | 'charge.refunded' | 'charge.disputed';
  data: { id: string; subscription?: string; currentPeriodEnd?: number };
}

export async function handlePaystrandEvent(event: PaystrandEvent): Promise<void> {
  if (event.type === 'subscription.renewed' && event.data.subscription) {
    await db.update('subscriptions', { id: event.data.subscription }, { status: 'active', renewsAt: event.data.currentPeriodEnd });
  }
  if (event.type === 'subscription.payment_failed' && event.data.subscription) {
    await db.update('subscriptions', { id: event.data.subscription }, { status: 'past_due' });
  }
  if (event.type === 'charge.refunded') {
    await db.insert('refund_log', { chargeId: event.data.id, at: Date.now() });
  }
}
EOF

cat > src/billing/routes.ts <<'EOF'
import type { Router } from '../http';
import { listPacks } from './packs/listPacks';
import { previewPrice } from './packs/previewPrice';
import { purchasePack } from './packs/purchasePack';
import { changePlan } from './subscriptions/changePlan';
import { cancelSubscription } from './subscriptions/cancelSubscription';

export function billingRoutes(router: Router): void {
  router.get('/api/packs', () => listPacks());
  router.get('/api/packs/:packId/price', (req) => previewPrice(req, req.params.packId));
  router.post('/api/packs/:packId/purchase', (req) => purchasePack(req.session.accountId, req.params.packId, req.body.shown));
  router.post('/api/subscription/plan', (req) => changePlan(req.session.accountId, req.body.planId));
  router.post('/api/subscription/cancel', (req) => cancelSubscription(req.session.accountId));
}
EOF

cat > src/http.ts <<'EOF'
export interface Request {
  headers: Record<string, string | undefined>;
  params: Record<string, string>;
  body: any;
  session: { accountId: string };
}
export interface Router {
  get(path: string, handler: (req: Request) => unknown): void;
  post(path: string, handler: (req: Request) => unknown): void;
}
EOF

cat > src/db.ts <<'EOF'
export const db = {
  async one(table: string, where: Record<string, unknown>): Promise<any> { return driver.query(table, where, 1)[0]; },
  async oneOrNull(table: string, where: Record<string, unknown>): Promise<any> { return driver.query(table, where, 1)[0] ?? null; },
  async many(table: string, where: Record<string, unknown>): Promise<any[]> { return driver.query(table, where, 1000); },
  async insert(table: string, row: Record<string, unknown>): Promise<void> { driver.insert(table, row); },
  async update(table: string, where: Record<string, unknown>, patch: Record<string, unknown>): Promise<void> { driver.update(table, where, patch); },
};
declare const driver: any;
EOF

cat > src/web/packs/PackStore.tsx <<'EOF'
import { useEffect, useState } from 'react';
import { PackCard } from './PackCard';

interface Pack { id: string; credits: number; language?: string }
interface Price { packId: string; currency: string; amount: number }

export function PackStore() {
  const [packs, setPacks] = useState<Pack[]>([]);
  const [prices, setPrices] = useState<Record<string, Price>>({});
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    fetch('/api/packs').then((r) => r.json()).then(setPacks);
  }, []);

  useEffect(() => {
    packs.forEach((p) =>
      fetch(`/api/packs/${p.id}/price`)
        .then((r) => r.json())
        .then((price: Price) => setPrices((all) => ({ ...all, [p.id]: price }))),
    );
  }, [packs]);

  async function buy(packId: string) {
    const shown = prices[packId];
    const res = await fetch(`/api/packs/${packId}/purchase`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ shown: { currency: shown.currency, amount: shown.amount } }),
    });
    if (!res.ok) setError((await res.json()).message);
  }

  return (
    <main>
      <h1>Private session packs</h1>
      {error && <p role="alert">{error}</p>}
      {packs.map((p) => (
        <PackCard key={p.id} pack={p} price={prices[p.id]} onBuy={() => buy(p.id)} />
      ))}
    </main>
  );
}
EOF

cat > src/web/packs/PackCard.tsx <<'EOF'
interface Props {
  pack: { id: string; credits: number; language?: string };
  price?: { currency: string; amount: number };
  onBuy: () => void;
}

export function PackCard({ pack, price, onBuy }: Props) {
  const label = price
    ? new Intl.NumberFormat(undefined, { style: 'currency', currency: price.currency }).format(price.amount / 100)
    : '…';
  return (
    <section>
      <h2>{pack.credits} private sessions{pack.language ? ` (${pack.language})` : ''}</h2>
      <p>{label}</p>
      <button onClick={onBuy} disabled={!price}>Buy</button>
    </section>
  );
}
EOF

# ---------------------------------------------------------------- saved pages
# page <file> <url> <site name> <nav line>   (body on stdin)
page() {
  {
    printf 'Saved from: %s\nSaved on: 2026-12-08\n\n' "$2"
    printf '%s\n%s\n\n---\n\n' "$3" "$4"
    cat
    printf '\n---\n\n%s · Terms · Privacy · Cookie settings · Status · Careers\nWe use cookies to run this site and to understand how it is used. You can change your choice at any time in Cookie settings.\n' "$3"
  } > "web-cache/$1"
}

page lingobarn-pricing.md "https://www.lingobarn.example/pricing" "Lingobarn" "Courses · Tutors · For teams · Pricing · Log in · Start free" <<'EOF'
# Plans and pricing

Learn with real tutors, in small groups or one to one. Change or cancel your plan whenever you like.

Prices are shown in your local currency, based on where you are.

| Plan | What you get | Price a month |
|---|---|---|
| Lite | 6 group lessons a month, all levels | €19 |
| Plus | 16 group lessons a month, lesson recordings | €39 |
| Max | Unlimited group lessons, recordings, a monthly progress call | €69 |

Pay yearly and get two months free.

## Lesson packs

Want one-to-one time with a tutor? Add a lesson pack to any plan.

| Pack | Price |
|---|---|
| 5 private lessons | €120 |
| 10 private lessons | €225 |
| 20 private lessons | €420 |

Lesson packs can be added from your account page at any time. Private lessons are 45 minutes.

## Questions

**Can I try before I pay?** Yes. Your first group lesson is free and you do not need a card.

**Can I change plan?** Yes, from your account page. Moving up takes effect straight away; moving down takes effect at your next renewal.

**Can I pause?** You can pause for up to two months a year. Lessons and packs you have not used wait for you.

**Do you offer student prices?** Yes, 20% off any plan with a valid student email address.

**Which payment methods do you take?** Cards, and bank debit in the euro area.

**Is there a family plan?** Up to four learners can share a Max plan.
EOF

page lingobarn-changelog.md "https://www.lingobarn.example/whats-new" "Lingobarn" "Courses · Tutors · For teams · Pricing · Log in · Start free" <<'EOF'
# What's new at Lingobarn

Product updates, newest first.

## November 2026

- **Tutor notes after every private lesson.** Your tutor now leaves three lines after each private lesson: what went well, what to practise, what comes next.
- **Dutch for beginners.** Twelve new group lessons a week at A1.
- Fixed: lesson reminders arrived an hour late for learners in Brazil after the clock change.

## October 2026

- **Lesson packs follow your plan's currency.** Lesson packs are now always priced and charged in the currency of your subscription, wherever you are when you buy them. Before this change the pack page went by your location, and learners who were abroad had purchases fail.
- **Calendar sync.** Booked lessons appear in your own calendar, with the joining link.
- Group lessons now show how many seats are left.

## September 2026

- **Level check.** A 15-minute spoken check with a tutor before your first lesson, free on every plan.
- New: Portuguese (Brazil) conversation groups at B1 and B2.
- Fixed: the progress page counted a cancelled lesson as attended.

## August 2026

- **Recordings on Plus.** Lesson recordings, until now on Max only, are part of Plus.
- You can now leave a group lesson and rejoin without asking the tutor to let you in.

## July 2026

- **Pause your plan.** Up to two months a year, from your account page.
- New tutors for Japanese and Korean, evenings in European time.

## June 2026

- **Lesson packs.** Private lessons can now be bought in packs of 5, 10 and 20 from your account page.
- The mobile app remembers your microphone choice.
EOF

page lingobarn-help-lesson-packs.md "https://help.lingobarn.example/articles/lesson-packs" "Lingobarn Help Centre" "Home · Getting started · Lessons · Billing · Contact us" <<'EOF'
# How lesson packs work

Lesson packs are for private, one-to-one lessons. You need an active plan to buy and use them.

## Buying a pack

1. Open your account page and choose **Lesson packs**.
2. Pick a pack of 5, 10 or 20 private lessons.
3. Confirm. The pack is billed to the payment method on your plan.

The price for each pack is shown on your account page before you confirm.

## Using your lessons

- Book a private lesson from any tutor's profile. One lesson is taken from your pack when the tutor accepts.
- Cancel at least 24 hours ahead and the lesson goes back to your pack.
- Private lessons are 45 minutes.

## How long a pack lasts

Lessons in a pack are valid for six months from the day you buy it. We email you a month before they run out.

## Refunds

A pack can be refunded in full within 14 days if you have not booked a lesson from it. See **Billing > Refunds**.

## Sharing

Lessons in a pack belong to your account. On a family Max plan, any learner on the plan can use them.

Was this article helpful? Yes · No
EOF

page verbella-pricing.md "https://verbella.example/pricing" "Verbella" "How it works · Languages · Pricing · Business · Sign in" <<'EOF'
# Simple pricing

Live classes with teachers who do this for a living. No contracts.

Currency: **USD** ▾ (USD · EUR · GBP · AUD)

| Plan | Classes | Per month |
|---|---|---|
| Casual | 4 classes a month | $36 |
| Steady | 12 classes a month | $89 |
| Intensive | 30 classes a month | $189 |

Class bundles for private lessons:

| Bundle | Price |
|---|---|
| 4 private classes | $112 |
| 8 private classes | $208 |
| 16 private classes | $384 |

Every plan includes a level test, a learning plan and a certificate at each level.

## Common questions

**What if I miss a class?** Cancel two hours before and the class returns to your balance.

**Do unused classes roll over?** For one month on Steady and Intensive.

**Can my company pay?** Yes. See Verbella for Business.

**Can I pay in my own currency?** Use the currency menu at the top of this page to see prices in US dollars, euros, pounds or Australian dollars.
EOF

page verbella-help-currency.md "https://support.verbella.example/hc/billing/currency" "Verbella Support" "Support home · Classes · Account · Billing · Technical" <<'EOF'
# Which currency am I billed in?

## Before you subscribe

On our pricing page you can use the currency menu to see prices in US dollars, euros, pounds or Australian dollars. The menu is there to help you compare. When you subscribe, you are billed in the currency selected at that moment.

## After you subscribe

Your account has one billing currency: the one you subscribed in. Once you are signed in, the currency menu is no longer shown, and every price you see, for plans and for class bundles, is in your billing currency.

Class bundles are charged in your billing currency. This is true wherever you are when you buy one.

## Changing your billing currency

You cannot change currency on an active subscription. If you have moved country, cancel your plan, wait for the current period to end, and subscribe again in the new currency. Classes left on your balance carry over if you subscribe again within 30 days.

## Why don't the prices convert exactly?

We set a price for each currency a few times a year. We do not convert at the daily rate, so the price in one currency is not an exact conversion of another.

Related: Refunds · Invoices and receipts · Paying by company card
EOF

page tutorloft-pricing.md "https://tutorloft.example/pricing" "Tutorloft" "Find a tutor · Group courses · Pricing · Help · Log in" <<'EOF'
# Membership and credits

## Membership

A Tutorloft membership gives you group courses and the right to book tutors.

| Membership | Group courses | Monthly |
|---|---|---|
| Basic | 2 courses at a time | £24 |
| Full | Unlimited courses | £49 |

## Credits

Private lessons are paid for with credits. One credit is one 30-minute lesson; most tutors offer 30 and 60 minutes.

| Top-up | Price | Per credit |
|---|---|---|
| 10 credits | £95 | £9.50 |
| 25 credits | £225 | £9.00 |
| 50 credits | £425 | £8.50 |

Credits do not expire while your membership is active.

## Good to know

- Membership renews monthly. Cancel any time from Settings.
- Senior tutors may ask for two credits per 30 minutes; this is shown on their profile.
- Gift memberships are available for 3, 6 and 12 months.
- Prices include VAT where it applies.
EOF

page tutorloft-help-billing-currency.md "https://help.tutorloft.example/billing/which-currency" "Tutorloft Help" "Help home · Membership · Credits · Lessons · Tutors" <<'EOF'
# Which currency will I be charged in?

Your billing currency is set by the country on your account, not by where you happen to be.

- When you join, we set your billing country from the country of your payment card.
- Every price you see while logged in (membership, credit top-ups, gift memberships) is in the currency for that country.
- If you travel, nothing changes. You will still see and pay prices in your billing currency. Credit top-ups use the same currency as your membership.

## I have moved to another country

Contact us and we will change your billing country. The change takes effect at your next renewal, and credits you already hold stay on your account. We can do this once in any twelve months.

## I see a different currency on the pricing page

The public pricing page shows prices for the country you are visiting from. Log in to see the prices for your account.

## Supported currencies

Pounds, euros, US dollars, Canadian dollars and Swiss francs. Members elsewhere are billed in US dollars.

Still stuck? Chat with us, weekdays 8:00 to 20:00 UK time.
EOF

page fablespeak-pricing.md "https://fablespeak.example/plans" "Fablespeak" "Stories · Live practice · Plans · Schools · Sign in" <<'EOF'
# Plans

Learn a language through stories, then practise it with a person.

| Plan | Includes | Monthly |
|---|---|---|
| Reader | All stories, all levels | $9.99 |
| Speaker | Stories plus 4 live practice sessions a month | $34.99 |
| Speaker Plus | Stories plus 10 live practice sessions a month | $74.99 |

## Extra practice sessions

Speakers can add practice sessions when the month's sessions run out.

| Add-on | Price |
|---|---|
| 3 sessions | $27 |
| 6 sessions | $51 |
| 12 sessions | $96 |

Prices shown are for the United States. Prices vary by country.

## How to subscribe

Subscribe on the web or in the app. If you subscribe in the app, your subscription is managed by your app store.

## Schools

Classroom licences start at 20 seats. See Schools.
EOF

page fablespeak-help-regional-pricing.md "https://help.fablespeak.example/en/articles/regional-pricing" "Fablespeak Help" "All collections · Account · Plans and payment · Live practice · Troubleshooting" <<'EOF'
# Regional pricing and currency

Fablespeak sets prices by country.

## If you subscribed on the web

Your prices are set by the country on your Fablespeak account, which you chose when you subscribed. Plans and extra practice sessions are shown and charged in that country's currency whenever you are signed in. Being in another country does not change the price you see.

To change country, write to us. We update it at your next billing date.

## If you subscribed in the app

Your subscription and any extra sessions you buy in the app are sold by your app store, in the currency of your app store account. We cannot see or change that currency.

If your app store country is not the same as the country on your Fablespeak account, the price of extra sessions in the app can differ from the price on the web. Buy in the place you subscribed.

## Why is the price different from my friend's?

Prices differ between countries, and app store prices are rounded to the store's price points.

## Taxes

Prices include tax where the law requires prices to be shown that way.
EOF

page strumly-pricing.md "https://strumly.example/pricing" "Strumly" "Lessons · Teachers · Songs · Pricing · Log in" <<'EOF'
# Pricing

Guitar, bass and ukulele, taught by working musicians.

| Plan | What's in it | Per month |
|---|---|---|
| Play | Video courses and the song library | €12 |
| Play + Live | Everything in Play, plus 2 live group workshops a month | €29 |

## Lesson credits

One credit is one 30-minute private lesson with a teacher of your choice.

| Credits | Price |
|---|---|
| 4 | €88 |
| 8 | €168 |
| 12 | €240 |

Credits are available to members on either plan.

## FAQ

**Do I need my own instrument?** Yes.

**Can I gift lessons?** Gift cards are available for 4 and 8 credits.

**Is there a free trial?** Seven days on either plan.

**Student or teacher?** Schools get 30% off for ten or more seats.
EOF

page strumly-help-lesson-credits.md "https://strumly.example/help/lesson-credits" "Strumly Help" "Help · Account · Payments · Live lessons · Contact" <<'EOF'
# Lesson credits

## What they are

A lesson credit pays for one 30-minute private lesson. Book two in a row for an hour.

## Buying credits

Go to **Account > Lesson credits**. You will see packs of 4, 8 and 12.

Above the packs there is a line such as: *"You're seeing prices in EUR because your plan is billed in EUR."* Credits are always sold in the currency your plan is billed in, so that your plan and your credits appear on one statement in one currency. This does not depend on the country you are in when you buy.

If the currency shown is not the one you expect, check **Account > Billing** for the country on your plan.

## When a purchase fails

The most common reasons are an expired card and a bank that blocks online payments abroad. Try another card, or contact your bank.

## Expiry

Credits last for 12 months.

## Refunds

Unused credits can be refunded within 30 days of purchase.
EOF

page pixelgrove-pricing.md "https://pixelgrove.example/pricing" "Pixelgrove" "Product · Templates · Pricing · Learn · Sign in · Try it free" <<'EOF'
# Pricing

Design tools for people who are not designers.

| Plan | For | Per month |
|---|---|---|
| Free | Trying it out | $0 |
| Maker | One person | $14 |
| Studio | Teams of up to 10 | $49 |

## Add-ons

| Add-on | What it is | Price |
|---|---|---|
| Export credits, 50 | High-resolution and print-ready exports | $10 |
| Export credits, 200 | | $35 |
| Stock pack, 100 | Licensed photos and illustrations | $25 |

Add-ons are one-time purchases and can be bought on any paid plan.

Prices are shown in US dollars. You may see another currency depending on your location.

## Compare plans

Maker and Studio include unlimited projects, brand kits and background removal. Studio adds shared folders, comments and roles.
EOF

page pixelgrove-help-add-ons.md "https://help.pixelgrove.example/billing/add-on-prices" "Pixelgrove Help" "Help centre · Getting started · Editor · Billing · Teams" <<'EOF'
# Prices for add-ons

## Signed in

If you are signed in and on a paid plan, add-on prices are always shown in the currency of your plan. We take the currency from your account, not from your location, so the price you see is the price you are charged.

## Signed out

If you are not signed in, the pricing page shows prices for the country you are visiting from.

## I am on a paid plan but I see a different currency

You are probably signed out, or signed in to a second account. Sign in to the account that holds the plan and open **Billing > Add-ons**.

## Can I pay for an add-on in a different currency from my plan?

No. A plan and its add-ons are billed in one currency.

## Receipts

Each add-on purchase has its own receipt, sent by email and listed under **Billing > Receipts**.
EOF

page mapleframe-help-change-country.md "https://support.mapleframe.example/articles/change-country-or-currency" "Mapleframe Support" "Support · Editing · Publishing · Plans and billing · Contact" <<'EOF'
# Change your country or currency

Mapleframe bills each plan in one currency, chosen when the plan starts from the country you select at checkout.

## Can I change the currency of my plan?

Not while the plan is active. To change it:

1. Cancel your plan under **Plans and billing**.
2. Let the current period run out.
3. Start a new plan and select your new country at checkout.

Your projects and render minutes are kept.

## What about render packs?

Render packs follow your plan. They are shown and charged in your plan's currency. If you are abroad, you will still see your plan's currency.

## I do not have a plan

Render packs are for plan holders. Start a plan first.

## Why do you ask for my country?

To charge the right tax and to show the right currency.
EOF

page paystrand-docs-presentment-currencies.md "https://docs.paystrand.example/payments/presentment-currencies" "Paystrand Docs" "Payments · Billing · Connect · Reporting · API reference" <<'EOF'
# Presentment currencies

The presentment currency is the currency your customer sees and pays in. The settlement currency is the currency you are paid out in. They can differ; Paystrand converts between them at payout.

## Supported currencies

Paystrand supports 120 presentment currencies. A charge is created in exactly one of them. Amounts are given in the currency's minor unit, so 1000 is 10.00 in a two-decimal currency.

## Choosing a currency

Charge in the currency your customer expects. Customers who are charged in a currency other than their card's may pay a conversion fee to their bank, and card decline rates are higher.

## Subscriptions

All of a customer's subscriptions must share one currency. To start a subscription in a second currency for the same person, create a second customer.

The currency of a subscription cannot be changed after it is created. To move a customer to another currency, cancel the subscription and create a new one.

## Refunds

A refund is always made in the currency of the original charge.

## Minimum and maximum amounts

Each currency has a minimum charge amount, roughly the equivalent of 0.50 US dollars. See the table in the API reference.

## Zero-decimal currencies

Some currencies have no minor unit. For these, give the amount in whole units.
EOF

page paystrand-docs-multi-currency-prices.md "https://docs.paystrand.example/billing/multi-currency-prices" "Paystrand Docs" "Payments · Billing · Connect · Reporting · API reference" <<'EOF'
# Multi-currency prices

A price object can hold an amount in more than one currency. This lets you sell one product at 29 US dollars, 27 euros and 23 pounds without creating three products.

## Defining amounts

Add a `currency_options` map to the price. Each key is a currency and each value an amount. Currencies you do not list are not offered.

## Which currency does Hosted Checkout show?

When you send a customer to Hosted Checkout with a multi-currency price:

- If the checkout session is created for an existing customer who already has a currency, Hosted Checkout shows that currency.
- Otherwise it shows the currency for the customer's location, if you listed one, and your default currency if you did not.

You can override the choice by passing `currency` when you create the session.

## Your own checkout

If you build your own payment form and call the API directly, you choose the currency of each charge. Hosted Checkout's selection rules do not apply.

## Reporting

Revenue reports group by presentment currency and convert to your settlement currency at the payout rate.
EOF

page billhaven-docs-localized-pricing.md "https://billhaven.example/docs/guides/localized-pricing" "Billhaven Docs" "Guides · API · Integrations · Changelog · Support" <<'EOF'
# Guide: localised pricing

Billhaven is a subscription billing platform. This guide covers how to show prices in more than one currency.

## Two different moments

There are two moments at which you decide which currency to show, and they need different rules.

**A visitor who has never bought.** You know nothing about them except where the request comes from. Use the visitor's location to pick a currency, and let the checkout confirm it from the billing address.

**A customer who has already bought.** You know their currency: it is on the customer record. Use it. For returning customers, read the currency from the customer record on every price you show, including add-ons and one-time purchases, and use location only for people you have no record for.

Mixing the two is the most common mistake we see. A price page that goes by location for everyone will, sooner or later, show a customer on holiday a price they cannot be charged.

## One source for the shown price and the charged price

Whatever rule you choose, compute the shown price and the charged price from the same inputs, in the same place. If the page asks one function and the checkout asks another, they will drift.

## Should you offer a currency menu?

A menu helps visitors compare. On an account that already has a currency it creates work: tax, refunds and reporting all assume one currency per customer. Most of our customers show a menu only to signed-out visitors, or not at all.

## Rounding

Set prices per currency by hand. Converted prices look odd and change daily.
EOF

page billhaven-blog-add-on-failures.md "https://billhaven.example/blog/why-add-on-purchases-fail" "Billhaven Blog" "Blog · Guides · Customers · Pricing · Sign in" <<'EOF'
# Why add-on purchases fail, and what the fix usually is

By the Billhaven payments team · 14 October 2026 · 6 minute read

Add-ons, top-ups and credit packs are bought by your best customers: people who already pay you and want more. So a failed add-on purchase hurts more than a failed first checkout. We looked at failed add-on purchases across the merchants on Billhaven in the third quarter of 2026 to see what goes wrong.

## What we found

Most failures are the ones you would guess: an expired card, not enough money, a bank's fraud check. Together those are about three quarters of the failures we could put a reason on.

The rest are failures the merchant caused. The largest group of those is a mismatch between what the page showed and what the checkout tried to charge. Among customers buying from a country other than the one on their account, a currency mismatch was behind 8% of failed add-on purchases. For customers buying from their home country it was close to zero.

These numbers come from our own merchants and from failures that carried a reason code. They are a guide to where to look, not a market figure.

## The fix

In every case we followed up, the fix was the same: show a returning customer the currency on their record, and build the price on the page from the same code that builds the charge.

Two merchants went the other way first and let the customer pick a currency for the add-on. Both took it back out within a quarter. One currency per customer is what tax and refunds assume.

## A small thing that helps

Tell the customer why they see the currency they see. One line above the prices is enough.
EOF
