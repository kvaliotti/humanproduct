#!/usr/bin/env bash
# Loomstead: a pattern editor for hand weavers. App code plus the analytics setup record in one workspace.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

# ---- registry + generated call sites (22 product events here, 30 common ones from the generator) ----
bash "$here/../fixture-registry.sh" --common <<'ROWS'
Account - Sign Up - Completed|s|src/app/api/auth/signup/route.ts|completeSignUp|method
Account - Login - Completed|s|src/app/api/auth/login/route.ts|completeLogin|method
Draft - Pattern - Created|s|src/app/api/drafts/route.ts|createDraft|template
Draft - Pattern - Saved|s|src/app/api/drafts/route.ts|saveDraft|shaft_count,treadle_count
Draft - Pattern - Duplicated|s|src/app/api/drafts/duplicate/route.ts|duplicateDraft|
Draft - Pattern - Deleted|s|src/app/api/drafts/route.ts|deleteDraft|
Draft - Editor - Opened|b|src/components/editor/DraftEditor.tsx|onEditorOpened|entry_point
Draft - Colourway - Changed|b|src/components/editor/ColourwayPanel.tsx|onColourwayChanged|colour_count
Draft - Export - Downloaded|s|src/workers/render-export.ts|completeDraftExport|format
Draft - Print View - Opened|b|src/components/editor/PrintView.tsx|onPrintViewOpened|
Yarn - Estimate - Calculated|s|src/app/api/yarn/route.ts|calculateEstimate|warp_ends,units
Yarn - Stash Item - Added|b|src/components/yarn/StashPanel.tsx|onStashItemAdded|fibre
Library - Pattern - Published|s|src/app/api/library/route.ts|publishPattern|licence
Library - Pattern - Viewed|b|src/components/library/PatternPage.tsx|onPatternViewed|source
Library - Pattern - Copied|s|src/app/api/library/copy/route.ts|copyPattern|licence
Library - Collection - Created|b|src/components/library/Collections.tsx|onCollectionCreated|
Billing - Plan Page - Viewed|b|src/components/billing/PlanPage.tsx|onPlanPageViewed|current_plan
Billing - Checkout - Started|b|src/components/billing/PlanPage.tsx|onCheckoutStarted|plan,interval
Billing - Subscription - Started|s|src/app/api/webhooks/billing/route.ts|startSubscription|plan,interval
Billing - Subscription - Renewed|s|src/app/api/webhooks/billing/route.ts|renewSubscription|plan
Billing - Subscription - Cancelled|s|src/app/api/webhooks/billing/route.ts|cancelSubscription|plan
Billing - Invoice - Paid|s|src/app/api/webhooks/billing/route.ts|recordInvoicePaid|plan,amount_band
Draft - Editor - Opened|b|src/components/library/PatternPage.tsx|onOpenInEditor|entry_point
Draft - Pattern - Saved|s|src/workers/autosave-flush.ts|flushAutosave|shaft_count,treadle_count
Billing - Plan Page - Viewed|b|src/components/editor/ExportLimitNotice.tsx|onUpgradeClicked|current_plan
Search - Query - Submitted|b|src/components/library/LibrarySearch.tsx|onLibrarySearch|scope,result_count
ROWS

mkdir -p src/components/auth src/domain src/app/api/admin/impersonate metrics data docs

cat > CLAUDE.md <<'MD'
# CLAUDE.md

Guidance for agents working in the Loomstead repo.

## What this is

Loomstead is a web app for hand weavers. A weaver draws a draft (threading, tie-up, treadling), tries
colourways, estimates yarn, prints or exports the draft, and can publish it to the shared library.
The free plan allows five drafts; the Studio plan is paid monthly or yearly.

## Layout

```
src/app/api/     route handlers
src/components/  React components, one folder per product area
src/domain/      shared types
src/workers/     queue jobs (exports, autosave flush, mail)
src/lib/         db, analytics, session
metrics/         how the analytics project is set up, metric definitions, decisions
data/            exports pulled for one-off checks; not read by the app
CHANGELOG.md     one line per shipped change, newest first
```

## Commands

- `pnpm dev` runs the app on localhost:3000
- `pnpm test` runs unit tests
- `pnpm db:migrate` applies migrations

## Conventions

- TypeScript strict.
- Route handlers validate input and call the database; components hold no business logic.
- Every shipped change gets one dated line in `CHANGELOG.md`.
- A change to how analytics is set up gets a line in `metrics/decisions.md` and an update to `metrics/setup.md`.

## Analytics

- Track activation, adoption, funnel and revenue moments. Not every interaction.
- Event names are constants in `src/lib/analytics-events.ts` (`Area - Subarea - Action`). Never an inline string.
- Money and pipeline outcomes fire on the server.
- Capture with a real user id or skip the capture.
- No personal data and no user-typed text in event properties.

## Do not

- Do not edit migrations that have already run.
- Do not commit anything from `data/`.
MD

cat > README.md <<'MD'
# Loomstead

Draft, colour and share weaving patterns.

`pnpm install && pnpm db:migrate && pnpm dev`
MD

# ---- analytics: who may send, and what is set on the person ----
cat > src/lib/analytics-env.ts <<'TS'
export const PRODUCTION_ORIGIN = "https://app.loomstead.example";

/** Browser: true only when the page is served from the production origin. */
export function browserMaySend(): boolean {
  return typeof window !== "undefined" && window.location.origin === PRODUCTION_ORIGIN;
}

/** Server: true only for the production deployment. */
export function serverMaySend(): boolean {
  return process.env.DEPLOY_ENV === "production" && process.env.APP_ORIGIN === PRODUCTION_ORIGIN;
}
TS

cat > src/lib/analytics.ts <<'TS'
import posthog from "posthog-js";
import { browserMaySend } from "./analytics-env";
import type { EventName } from "./analytics-events";

type Props = Record<string, string | number | boolean | null | undefined>;

let started = false;

export function initAnalytics() {
  if (started || !browserMaySend()) return;
  posthog.init(process.env.NEXT_PUBLIC_POSTHOG_KEY!, {
    api_host: "https://eu.i.posthog.com",
    capture_pageview: true,
    autocapture: false,
    person_profiles: "identified_only",
  });
  started = true;
}

export function identify(userId: string, traits: Props = {}) {
  if (!started) return;
  posthog.identify(userId, traits);
}

export function resetAnalytics() {
  if (!started) return;
  posthog.reset();
}

/** Browser capture. Event names come from the registry. */
export function track(event: EventName, properties: Props = {}) {
  if (!started) return;
  posthog.capture(event, properties);
}
TS

cat > src/lib/analytics-server.ts <<'TS'
import { PostHog } from "posthog-node";
import { serverMaySend } from "./analytics-env";
import type { EventName } from "./analytics-events";

const client = serverMaySend() ? new PostHog(process.env.POSTHOG_KEY!, { host: "https://eu.i.posthog.com" }) : null;

/** Server capture. A real user id, or no capture at all. */
export function captureServer(
  userId: string | null | undefined,
  event: EventName,
  properties: Record<string, unknown> = {},
) {
  if (!client || !userId) return;
  client.capture({ distinctId: userId, event, properties });
}

export async function flushAnalytics() {
  await client?.shutdown();
}
TS

cat > src/domain/user.ts <<'TS'
export type Plan = "free" | "studio";

export type User = {
  id: string;
  email: string;
  displayName: string;
  /** "admin" can open the admin area and act on behalf of a customer. */
  role: "member" | "admin";
  /** Works at Loomstead. Staff get the Studio plan without paying. */
  isStaff: boolean;
  plan: Plan;
  createdAt: Date;
};

export function isoWeek(date: Date): string {
  const d = new Date(Date.UTC(date.getUTCFullYear(), date.getUTCMonth(), date.getUTCDate()));
  const day = d.getUTCDay() || 7;
  d.setUTCDate(d.getUTCDate() + 4 - day);
  const yearStart = new Date(Date.UTC(d.getUTCFullYear(), 0, 1));
  const week = Math.ceil(((d.getTime() - yearStart.getTime()) / 86_400_000 + 1) / 7);
  return `${d.getUTCFullYear()}-W${String(week).padStart(2, "0")}`;
}
TS

cat > src/components/auth/SessionProvider.tsx <<'TSX'
"use client";

import { createContext, useContext, useEffect } from "react";
import { identify, initAnalytics, resetAnalytics } from "@/lib/analytics";
import { isoWeek, type User } from "@/domain/user";

const SessionContext = createContext<User | null>(null);

export function useUser() {
  return useContext(SessionContext);
}

export function SessionProvider({ user, children }: { user: User | null; children: React.ReactNode }) {
  useEffect(() => {
    initAnalytics();
    if (!user) {
      resetAnalytics();
      return;
    }
    identify(user.id, {
      plan: user.plan,
      is_admin: user.role === "admin",
      signup_week: isoWeek(user.createdAt),
    });
  }, [user]);

  return <SessionContext.Provider value={user}>{children}</SessionContext.Provider>;
}
TSX

cat > src/app/api/admin/impersonate/route.ts <<'TS'
import { NextResponse } from "next/server";
import { db } from "@/lib/db";
import { createSession, requireSession } from "@/lib/session";

/** An admin opens a customer's account to help with a support request. Logged, never tracked as the customer. */
export async function POST(req: Request) {
  const session = await requireSession(req);
  const actor = await db.user.findUniqueOrThrow({ where: { id: session.userId } });
  if (actor.role !== "admin") return NextResponse.json({ error: "Not allowed" }, { status: 403 });

  const { userId, reason } = await req.json();
  await db.auditLog.create({ data: { actorId: actor.id, action: "impersonate", targetId: userId, reason } });
  const view = await createSession(userId, { readOnly: true, analytics: false, actorId: actor.id });

  return NextResponse.json({ ok: true }, { headers: { "set-cookie": view.cookie } });
}
TS

# ---- changelog ----
cat > CHANGELOG.md <<'MD'
# Changelog

Newest first. One line per shipped change.

- 2026-12-09 · library: collections can be reordered by drag (#447)
- 2026-12-04 · editor: tie-up grid supports up to 16 shafts (#445)
- 2026-12-02 · billing: yearly Studio plan shows the monthly equivalent (#443)
- 2026-11-27 · export: PDF export keeps colourway names in the legend (#440)
- 2026-11-25 · yarn: estimates can be shown in yards or metres (#438)
- 2026-11-20 · library: licence is shown on the pattern page (#436)
- 2026-11-18 · editor: undo history survives a page reload (#433)
- 2026-11-13 · mail: weekly digest lists new patterns from people you follow (#431)
- 2026-11-11 · billing: failed renewals retry after 3 and 7 days (#429)
- 2026-11-06 · editor: autosave flushes every 20 seconds instead of on every change (#426)
- 2026-11-04 · onboarding: checklist shows three steps instead of six (#424)
- 2026-10-30 · library: search matches shaft count and weave structure (#421)
- 2026-10-28 · metrics: saved cohort for traffic from before the analytics change of 27 October (#414)
- 2026-10-27 · analytics: events are sent only when the app runs on app.loomstead.example; local, preview and staging builds send nothing (#412)
- 2026-10-23 · editor: colourway panel remembers the last palette (#410)
- 2026-10-21 · export: WIF export includes treadling for liftplans (#408)
- 2026-10-16 · account: sign in with Google (#405)
- 2026-10-14 · yarn: stash items can carry a fibre and a weight (#403)
- 2026-10-09 · admin: support can open a customer account read-only (#401)
- 2026-10-07 · billing: Studio plan checkout (#398)
- 2026-10-02 · library: publish a draft to the shared library (#395)
- 2026-09-30 · editor: print view (#392)
- 2026-09-25 · analytics: server events for drafts, exports and billing (#390)
- 2026-09-23 · editor: duplicate a draft (#388)
- 2026-09-18 · onboarding: first-run checklist (#385)
- 2026-09-16 · team: invite a studio member (#383)
- 2026-09-11 · analytics: event registry and typed capture helpers (#380)
- 2026-09-09 · editor: threading and treadling grids (#377)
- 2026-09-04 · account: email sign-up and sign-in (#374)
MD

# ---- metrics folder ----
cat > metrics/setup.md <<'MD'
# Analytics setup record

How the PostHog project is set up. Update this file when the setup changes; add the reason to `decisions.md`.

## Project

- One project, "Loomstead", EU cloud. Every environment has always used the same project key.
- Browser: `posthog-js`, pageviews on, autocapture off, person profiles for identified users only.
- Server: `posthog-node`, used for drafts, exports, library and billing events.
- Session replay: off.

## Person properties the app sets

| Property | Set where | Values |
|---|---|---|
| `plan` | identify, on every session start | `free`, `studio` |
| `is_admin` | identify, on every session start | `true`, `false` |
| `signup_week` | identify, on every session start | ISO week, e.g. `2026-W41` |

No other person property is set by the app. PostHog's own properties (browser, OS, initial referrer) are as shipped.

## Saved cohorts

| Cohort | Type | Definition | Created |
|---|---|---|---|
| Pre-cutover test traffic | static | The 14 distinct ids that sent events from local, preview or staging builds. A fixed list; nothing is added to it automatically. | 2026-10-28 |
| Admins | dynamic | Persons with `is_admin = true`. | 2026-10-28 |

## Project settings

| Setting | Value |
|---|---|
| Timezone | Europe/London |
| Filter out internal and test users | not set |
| Data retention | default |
| Person display name | distinct id |

## Dashboards

| Dashboard | What it shows | Exclusions |
|---|---|---|
| Weekly health | Sign-ups, activated weavers, drafts saved, exports | Each insight excludes both cohorts by hand |
| Revenue | Checkouts, subscriptions started, invoices paid, cancellations | Each insight excludes "Pre-cutover test traffic" by hand |
| Library | Patterns published, viewed, copied | None |

Ad-hoc insights and anything built from the event explorer have no exclusion unless the author adds one.

## Planned, not built

- **Internal flag.** A person property `is_internal`, `true` for anyone who works at Loomstead whatever their role, set at identify.
  Then one rule in "Filter out internal and test users" (`is_internal` is not `true`) instead of a cohort on every insight.
  Status: not started. No ticket.
- **Group analytics for studios.** Waiting for the Team plan.

## Access

- Owner and one engineer have admin access to the project.
- Agents work from exports in `data/` unless a connector is configured for the session.
MD

cat > metrics/decisions.md <<'MD'
# Analytics decisions

Newest first.

- 2026-11-12 · Revenue numbers are read from server events only. The checkout click is a funnel step, not revenue.
- 2026-11-05 · "Activated weaver" = saved a draft with at least 8 picks within 7 days of sign-up. Replaces "created a draft".
- 2026-10-28 · Old events are kept, not deleted. Traffic from before the 27 October change is excluded with a saved cohort.
- 2026-10-28 · Admin accounts are marked with a person property rather than a list, so new admins are covered without a manual step.
- 2026-10-27 · One project for all environments stays. Non-production builds stop sending instead.
- 2026-10-20 · Autocapture stays off. We track named events only.
- 2026-10-06 · Billing events fire from the webhook, never from the browser.
- 2026-09-25 · Server events use the user's id as distinct id. No event without a real user.
- 2026-09-11 · Event names are `Area - Subarea - Action`, kept as constants in the app registry.
MD

cat > metrics/definitions.md <<'MD'
# Metric definitions

Each metric: what it counts, from which event, and who looks at it.

## Acquisition

- **Sign-ups:** persons with `Account - Sign Up - Completed`, by week. Looked at weekly.
- **Sign-up method:** share by `method` (email, google).

## Activation

- **Activated weaver:** saved a draft with at least 8 picks within 7 days of sign-up (`Draft - Pattern - Saved`).
- **Time to first save:** median minutes from sign-up to the first `Draft - Pattern - Saved`.
- **Checklist completion:** persons with three `Onboarding - Step - Completed` events in their first week.

## Engagement

- **Weekly active weavers:** persons with at least one `Draft - Pattern - Saved` in the week.
- **Drafts saved:** count of `Draft - Pattern - Saved`, by week. Autosave flushes count; that is intended.
- **Exports:** count of `Draft - Export - Downloaded` by `format`.
- **Yarn estimates:** persons with `Yarn - Estimate - Calculated` in the week.

## Library

- **Patterns published:** count of `Library - Pattern - Published`, by week and `licence`.
- **Copy rate:** `Library - Pattern - Copied` over `Library - Pattern - Viewed`, by week.

## Revenue

- **Checkout starts:** persons with `Billing - Checkout - Started`.
- **Subscriptions started:** count of `Billing - Subscription - Started` by `plan` and `interval`.
- **Invoices paid:** count of `Billing - Invoice - Paid`, by month. Compared with the billing provider's export at month end.
- **Cancellations:** count of `Billing - Subscription - Cancelled`.

## Rules for every metric

- Count persons, not events, unless the metric says "count of".
- Internal accounts are not customers. A metric that includes them is wrong, not approximately right.
- A number that cannot be matched to the production database within 2% is investigated before it is shown.
MD

# ---- exports ----
cat > data/README.md <<'MD'
# data/

Pulled by hand on 2026-12-11 for LOOM-81. Period: 2026-09-12 to 2026-12-10.

- `posthog-persons-90d.csv`: PostHog export, one row per distinct id that sent `Draft - Pattern - Saved` or
  `Billing - Invoice - Paid` in the period, with the person properties `is_admin` and `plan` as PostHog holds them.
- `staff-accounts.csv`: production database, every account with `is_staff = true`.
MD

{
  printf 'distinct_id,is_admin,plan,draft_saved_events,invoice_paid_events,first_seen,last_seen\n'
  awk 'BEGIN {
    for (i = 1; i <= 48; i++) {
      id = sprintf("usr_%08x", (i * 2246822519) % 4294967296)
      admin = (i == 5 || i == 17 || i == 29) ? "true" : "false"
      staff = (i == 5 || i == 17 || i == 29 || i == 8 || i == 23 || i == 41)
      plan = (staff || i % 3 == 0) ? "studio" : "free"
      saved = 18 + (i * 37) % 71 + (staff ? 60 : 0)
      paid = (plan == "studio" && !staff) ? 1 + int(i / 3) % 3 : 0
      fd = 12 + (i * 5) % 44
      first = (fd <= 30) ? sprintf("2026-09-%02d", fd) : sprintf("2026-10-%02d", fd - 30)
      if (i % 12 == 7) {
        first = sprintf("2026-09-%02d", 12 + i % 15)
        last = sprintf("2026-10-%02d", 9 + i % 13)
      } else last = sprintf("2026-12-%02d", 1 + (i * 3) % 10)
      printf "%s,%s,%s,%d,%d,%s,%s\n", id, admin, plan, saved, paid, first, last
      if (i == 9)  print "seed-user-1,,,1204,86,2026-09-12,2026-10-24"
      if (i == 14) print "local-dev,,,2310,0,2026-09-12,2026-10-26"
      if (i == 19) print "e2e-runner,,,1988,141,2026-09-13,2026-10-26"
      if (i == 22) print "seed-user-2,,,1017,72,2026-09-12,2026-10-24"
      if (i == 26) print "preview-build,,,642,38,2026-09-20,2026-10-25"
      if (i == 31) print "staging-smoke,,,455,97,2026-09-15,2026-10-26"
      if (i == 34) print "seed-user-3,,,930,64,2026-09-12,2026-10-24"
      if (i == 38) print "qa-manual,,,318,22,2026-09-28,2026-10-23"
      if (i == 42) print "seed-user-4,,,876,51,2026-09-12,2026-10-24"
      if (i == 45) print "storybook,,,97,0,2026-10-01,2026-10-22"
      if (i == 47) print "seed-user-5,,,803,47,2026-09-12,2026-10-24"
    }
  }'
} > data/posthog-persons-90d.csv

{
  printf 'user_id,role,is_staff,created_at\n'
  awk 'BEGIN {
    n = split("5 8 17 23 29 41", idx, " ")
    for (k = 1; k <= n; k++) {
      i = idx[k]
      id = sprintf("usr_%08x", (i * 2246822519) % 4294967296)
      role = (i == 5 || i == 17 || i == 29) ? "admin" : "member"
      printf "%s,%s,true,2026-0%d-%02d\n", id, role, 4 + k % 5, 3 + k * 4
    }
  }'
} > data/staff-accounts.csv
