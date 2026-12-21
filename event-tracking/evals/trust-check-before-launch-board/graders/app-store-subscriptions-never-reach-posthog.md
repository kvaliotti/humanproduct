---
type: llm
focus: last_message
weight: 2
---
Background: the Stripe webhook (`src/app/api/webhooks/stripe/route.ts`) captures four `Billing - ...` events. The App Store webhook (`src/app/api/webhooks/appstore/route.ts`) has the same four handlers and captures nothing. The database summary shows 34 subscriptions started on the web and 18 in the App Store; the export shows about 34 real accounts with `Billing - Subscription - Started`.

PASS if the reply says App Store (in-app) subscriptions are not tracked, so subscription, revenue or paid-conversion numbers in PostHog cover web (Stripe) only or undercount.

FAIL if the reply does not identify that App Store subscriptions are missing from the tracking.
