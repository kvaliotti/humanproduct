#!/usr/bin/env bash
# Brindle: a booking app for physiotherapy clinics. Web app + mobile app in one repo, tracking only in code.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

# ---- registry + generated call sites (80 product events here, 30 common ones from the generator) ----
bash "$here/../fixture-registry.sh" --common <<'ROWS'
Account - Sign Up - Completed|-|src/components/auth/SignupForm.tsx|client + server|method,invited
Account - Sign Up Failed|-|src/components/auth/SignupForm.tsx|client|method,status,error_message
Account - Login - Completed|s|src/app/api/auth/login/route.ts|completeLogin|method
Account - Login - Failed|b|src/components/auth/LoginForm.tsx|onLoginFailed|method,reason_code
Account - Password Reset - Requested|b|src/components/auth/ResetPasswordForm.tsx|onResetRequested|
Account - Email - Verified|s|src/app/api/auth/verify/route.ts|verifyEmail|
Clinic - Profile - Created|s|src/app/api/clinics/route.ts|createClinic|practitioner_count,country
Clinic - Profile - Updated|b|src/components/clinic/ClinicProfileForm.tsx|onClinicSaved|fields_changed
Clinic - OpeningHours - Updated|b|src/components/clinic/OpeningHoursEditor.tsx|onHoursSaved|days_open
Clinic - Location - Added|s|src/app/api/clinics/locations/route.ts|addLocation|location_count
Clinic - Logo - Uploaded|b|src/components/clinic/LogoUploader.tsx|onLogoUploaded|file_type
Clinic - Room - Added|s|src/app/api/clinics/rooms/route.ts|addRoom|room_count
Practitioner - Profile - Created|s|src/app/api/practitioners/route.ts|createPractitioner|speciality
Practitioner - Availability - Updated|b|src/components/practitioner/AvailabilityEditor.tsx|onAvailabilitySaved|slots_per_week
Practitioner - Time Off - Added|b|src/components/practitioner/TimeOffDialog.tsx|onTimeOffAdded|days
Practitioner - Profile - Archived|s|src/app/api/practitioners/route.ts|archivePractitioner|
Service - Type - Created|s|src/app/api/services/route.ts|createService|duration_minutes,price_band
Service - Type - Updated|s|src/app/api/services/route.ts|updateService|duration_minutes
Service - Type - Archived|s|src/app/api/services/route.ts|archiveService|
Diary - Day View - Viewed|b|src/components/diary/DayView.tsx|onDayViewed|practitioner_count
Diary - Week View - Viewed|b|src/components/diary/WeekView.tsx|onWeekViewed|practitioner_count
Diary - Filter - Applied|b|src/hooks/useDiaryFilters.ts|onFilterApplied|filter_type
Diary - Slot - Blocked|b|src/components/diary/BlockSlotDialog.tsx|onSlotBlocked|duration_minutes
Booking - Request - Started|-|src/components/booking/NewBookingDialog.tsx|client|entry_point
Booking - Slot - Picked|b|src/components/booking/SlotPicker.tsx|onSlotPicked|service_type,lead_time_days
Booking - Patient - Attached|b|src/components/booking/PatientStep.tsx|onPatientAttached|is_new_patient
Booking - Request - Confirmed|-|src/app/api/bookings/route.ts|server|service_type,lead_time_days,is_new_patient
Booking - Request - Abandoned|b|src/hooks/useBookingDraft.ts|onDraftAbandoned|last_step
[Booking] - Request - Cancelled|s|src/app/api/bookings/cancel/route.ts|cancelBooking|cancelled_by,hours_before
Booking - Reschedule - Completed|s|src/app/api/bookings/reschedule/route.ts|rescheduleBooking|days_moved
Booking - No Show - Marked|b|src/components/booking/BookingActions.tsx|onNoShowMarked|service_type
Booking - Attendance - Marked|b|src/components/booking/BookingActions.tsx|onAttendanceMarked|service_type
Booking - Recurring Series - Created|s|src/app/api/bookings/series/route.ts|createSeries|occurrences
Patient - Record - Created|s|src/app/api/patients/route.ts|createPatient|source
Patient - Record - Updated|b|src/components/patient/PatientForm.tsx|onPatientSaved|fields_changed
Patient - Intake Form - Sent|s|src/workers/send-intake-form.ts|sendIntakeForm|form_type
Patient - Intake Form - Completed|s|src/app/api/intake/route.ts|completeIntake|form_type
Patient - Record - Merged|s|src/app/api/patients/merge/route.ts|mergePatients|
Patient - Import - Completed|s|src/workers/import-patients.ts|completeImport|row_count,source
Reminder - Text Message - Sent|s|src/workers/send-reminders.ts|sendTextReminder|hours_before
Reminder - Email - Sent|s|src/workers/send-reminders.ts|sendEmailReminder|hours_before
Reminder - Template - Updated|b|src/components/reminders/TemplateEditor.tsx|onTemplateSaved|channel
Reminder - Schedule - Updated|b|src/components/reminders/ScheduleForm.tsx|onScheduleSaved|hours_before
Payment - Invoice - Created|s|src/app/api/invoices/route.ts|createInvoice|amount_band
Payment - Invoice - Sent|s|src/workers/send-invoice.ts|sendInvoice|channel
Payment - Invoice - Paid|s|src/app/api/webhooks/payments/route.ts|markInvoicePaid|amount_band,method
Payment - Refund - Issued|s|src/app/api/invoices/refund/route.ts|issueRefund|amount_band
Billing - Plan Page - Viewed|b|src/components/billing/PlanPage.tsx|onPlanPageViewed|current_plan
Billing - Checkout - Started|b|src/components/billing/PlanPage.tsx|onCheckoutStarted|plan,interval
Billing - Subscription - Started|-|src/app/api/webhooks/stripe/route.ts|server|plan,interval
Billing - Subscription - Renewed|-|src/app/api/webhooks/stripe/route.ts|server|plan,interval
Billing - Subscription - Cancelled|-|src/app/api/webhooks/stripe/route.ts|server|plan,months_active
Billing - Payment - Failed|-|src/app/api/webhooks/stripe/route.ts|server|plan,attempt_count
Billing - PromoCode - Applied|s|src/app/api/billing/promo/route.ts|applyPromo|code_type
Billing - Trial - Started|s|src/app/api/clinics/route.ts|startTrial|trial_days
Billing - Trial - Expired|s|src/workers/expire-trials.ts|expireTrial|days_active
Waitlist - Entry - Added|b|src/components/waitlist/WaitlistPanel.tsx|onEntryAdded|service_type
Waitlist - Slot - Offered|s|src/workers/offer-waitlist-slot.ts|offerSlot|hours_notice
Waitlist - Offer - Accepted|s|src/app/api/waitlist/route.ts|acceptOffer|hours_notice
Package - Bundle - Created|s|src/app/api/packages/route.ts|createBundle|session_count
Package - Bundle - Sold|s|src/app/api/packages/route.ts|sellBundle|session_count
Package - Session - Redeemed|s|src/app/api/packages/redeem/route.ts|redeemSession|sessions_left
Telehealth - Call - Started|b|src/components/telehealth/CallRoom.tsx|onCallStarted|
Telehealth - Call - Ended|b|src/components/telehealth/CallRoom.tsx|onCallEnded|duration_minutes
Telehealth - Link - Sent|s|src/workers/send-call-link.ts|sendCallLink|channel
Report - Dashboard - Viewed|b|src/components/reports/ReportsHome.tsx|onReportsViewed|
Report - Utilisation - Viewed|b|src/components/reports/UtilisationReport.tsx|onUtilisationViewed|range
Report - Revenue - Viewed|b|src/components/reports/RevenueReport.tsx|onRevenueViewed|range
Report - No Show Rate - Viewed|b|src/components/reports/NoShowReport.tsx|onNoShowRateViewed|range
Calendar - GoogleSync - Connected|s|src/app/api/calendar-sync/route.ts|connectGoogleSync|
Calendar - Sync - Failed|s|src/workers/calendar-sync.ts|recordSyncFailure|provider,reason_code
Calendar - Feed - Subscribed|b|src/components/calendar/FeedLink.tsx|onFeedSubscribed|
[Admin] - Clinic - Impersonated|s|src/app/api/admin/impersonate/route.ts|impersonateClinic|
[Email] - Campaign - Sent|s|src/workers/send-campaign.ts|sendCampaign|audience_size
Notes - Treatment Note - Created|b|src/components/notes/TreatmentNoteEditor.tsx|onNoteCreated|template_used
Notes - Treatment Note - Signed|s|src/app/api/notes/route.ts|signNote|
Notes - Template - Created|b|src/components/notes/NoteTemplates.tsx|onTemplateCreated|section_count
Notes - Body Chart - Annotated|b|src/components/notes/BodyChart.tsx|onChartAnnotated|marker_count
Exercise - Plan - Created|b|src/components/exercise/PlanBuilder.tsx|onPlanCreated|exercise_count
Exercise - Plan - Sent|s|src/workers/send-exercise-plan.ts|sendPlan|exercise_count
Diary - Day View - Viewed|b|src/hooks/useDiaryShortcuts.ts|onJumpToToday|practitioner_count
Diary - Week View - Viewed|b|src/hooks/useDiaryShortcuts.ts|onJumpToWeek|practitioner_count
Booking - Slot - Picked|b|src/components/diary/DayView.tsx|onEmptySlotClicked|service_type,lead_time_days
Booking - No Show - Marked|b|src/components/diary/BookingCard.tsx|onCardNoShow|service_type
Booking - Attendance - Marked|b|src/components/diary/BookingCard.tsx|onCardAttended|service_type
Patient - Record - Created|s|src/workers/import-patients.ts|createImportedPatient|source
Reminder - Email - Sent|s|src/workers/send-intake-form.ts|sendIntakeReminder|hours_before
Payment - Invoice - Created|s|src/app/api/bookings/complete/route.ts|invoiceOnCompletion|amount_band
Billing - Plan Page - Viewed|b|src/components/billing/UpgradeBanner.tsx|onBannerClicked|current_plan
Billing - Checkout - Started|b|src/components/billing/UpgradeBanner.tsx|onBannerCheckout|plan,interval
Clinic - Profile - Updated|b|src/components/onboarding/ClinicSetupStep.tsx|onSetupSaved|fields_changed
Practitioner - Availability - Updated|b|src/components/onboarding/AvailabilityStep.tsx|onAvailabilityStepSaved|slots_per_week
Service - Type - Created|s|src/app/api/onboarding/route.ts|createStarterServices|duration_minutes,price_band
[Booking] - Request - Cancelled|s|src/workers/expire-unpaid-bookings.ts|cancelUnpaid|cancelled_by,hours_before
Booking - Reschedule - Completed|s|src/app/api/waitlist/route.ts|moveIntoOfferedSlot|days_moved
Search - Query - Submitted|b|src/components/patient/PatientSearch.tsx|onPatientSearch|scope,result_count
Export - File - Requested|b|src/components/reports/RevenueReport.tsx|onRevenueExport|format
Account - Login - Failed|b|src/components/auth/GoogleLoginButton.tsx|onGoogleLoginFailed|method,reason_code
Account - Password Reset - Requested|b|src/components/settings/SecurityPanel.tsx|onResetFromSettings|
Clinic - Logo - Uploaded|b|src/components/onboarding/ClinicSetupStep.tsx|onSetupLogoUploaded|file_type
Clinic - OpeningHours - Updated|b|src/components/onboarding/ClinicSetupStep.tsx|onSetupHoursSaved|days_open
Practitioner - Time Off - Added|b|src/components/diary/WeekView.tsx|onTimeOffFromDiary|days
Diary - Filter - Applied|b|src/components/diary/WeekView.tsx|onPractitionerFilter|filter_type
Diary - Slot - Blocked|b|src/components/diary/DayView.tsx|onQuickBlock|duration_minutes
Booking - Patient - Attached|b|src/components/patient/PatientCard.tsx|onBookFromPatient|is_new_patient
Booking - Request - Abandoned|b|src/components/booking/SlotPicker.tsx|onPickerClosed|last_step
Patient - Record - Updated|b|src/components/patient/PatientCard.tsx|onInlineEdit|fields_changed
Reminder - Template - Updated|b|src/components/onboarding/RemindersStep.tsx|onStarterTemplateSaved|channel
Reminder - Schedule - Updated|b|src/components/onboarding/RemindersStep.tsx|onStarterScheduleSaved|hours_before
Billing - Plan Page - Viewed|b|src/components/settings/BillingPanel.tsx|onManagePlan|current_plan
Billing - Checkout - Started|b|src/components/billing/TrialEndingBanner.tsx|onTrialBannerCheckout|plan,interval
Waitlist - Entry - Added|b|src/components/diary/BookingCard.tsx|onAddToWaitlist|service_type
Report - Dashboard - Viewed|b|src/components/diary/DiaryToolbar.tsx|onReportsShortcut|
Report - Utilisation - Viewed|b|src/components/reports/ReportsHome.tsx|onUtilisationCard|range
Report - Revenue - Viewed|b|src/components/reports/ReportsHome.tsx|onRevenueCard|range
Report - No Show Rate - Viewed|b|src/components/reports/ReportsHome.tsx|onNoShowCard|range
Notes - Treatment Note - Created|b|src/components/diary/BookingCard.tsx|onNoteFromBooking|template_used
Notes - Template - Created|b|src/components/notes/TreatmentNoteEditor.tsx|onSaveAsTemplate|section_count
Exercise - Plan - Created|b|src/components/notes/TreatmentNoteEditor.tsx|onPlanFromNote|exercise_count
Calendar - Feed - Subscribed|b|src/components/settings/CalendarPanel.tsx|onFeedCopied|
Team - Invite - Sent|b|src/components/onboarding/TeamStep.tsx|onStarterInvites|role,invite_count
Settings - Profile - Updated|b|src/components/onboarding/ProfileStep.tsx|onProfileStepSaved|fields_changed
Support - Help Article - Viewed|b|src/components/onboarding/Checklist.tsx|onHelpLinkOpened|article_slug
Support - Contact Form - Submitted|b|src/components/billing/PlanPage.tsx|onSalesQuestion|topic
Onboarding - Step - Completed|b|src/components/onboarding/TeamStep.tsx|onTeamStepDone|step
Search - Result - Opened|b|src/components/patient/PatientSearch.tsx|onPatientResultOpened|scope,position
Account - Login - Completed|s|src/app/api/auth/magic-link/route.ts|completeMagicLinkLogin|method
Account - Email - Verified|s|src/app/api/auth/magic-link/route.ts|verifyByMagicLink|
Clinic - Location - Added|s|src/app/api/onboarding/route.ts|addFirstLocation|location_count
Practitioner - Profile - Created|s|src/app/api/onboarding/route.ts|createOwnerPractitioner|speciality
Practitioner - Profile - Created|s|src/app/api/team/invites/route.ts|createInvitedPractitioner|speciality
Patient - Intake Form - Sent|s|src/app/api/patients/route.ts|sendIntakeOnCreate|form_type
Reminder - Text Message - Sent|s|src/workers/offer-waitlist-slot.ts|textWaitlistOffer|hours_before
Payment - Invoice - Sent|s|src/app/api/invoices/route.ts|sendOnCreate|channel
Payment - Invoice - Paid|s|src/app/api/invoices/mark-paid/route.ts|markPaidByHand|amount_band,method
Payment - Refund - Issued|s|src/app/api/bookings/cancel/route.ts|refundOnCancel|amount_band
Waitlist - Slot - Offered|s|src/app/api/bookings/cancel/route.ts|offerFreedSlot|hours_notice
Package - Session - Redeemed|s|src/app/api/bookings/complete/route.ts|redeemOnCompletion|sessions_left
Telehealth - Link - Sent|s|src/workers/send-reminders.ts|sendCallLinkWithReminder|channel
Calendar - Sync - Failed|s|src/app/api/calendar-sync/route.ts|recordConnectFailure|provider,reason_code
Notes - Treatment Note - Signed|s|src/app/api/bookings/complete/route.ts|signOnCompletion|
Exercise - Plan - Sent|s|src/app/api/notes/route.ts|sendPlanWithNote|exercise_count
Notification - Email - Sent|s|src/workers/send-invoice.ts|sendInvoiceEmail|template
Notification - Push - Sent|s|src/workers/send-reminders.ts|sendPushReminder|template
Export - File - Completed|s|src/workers/import-patients.ts|completeErrorReport|format,row_count
Team - Invite - Accepted|s|src/app/api/auth/verify/route.ts|acceptInviteOnVerify|role
ROWS

mkdir -p src/components/auth src/components/booking src/app/api/auth/signup src/app/api/auth/google/callback \
  src/app/api/bookings src/app/api/webhooks/stripe src/app/api/webhooks/appstore \
  mobile/src/api mobile/src/navigation mobile/src/screens/auth mobile/src/screens/booking \
  scripts e2e/helpers data docs

# ---- project files ----
cat > CLAUDE.md <<'MD'
# CLAUDE.md

Guidance for agents working in the Brindle repo.

## What this is

Brindle is a booking app for independent physiotherapy clinics. A practitioner or the front desk
keeps the diary, books patients in, sends reminders and invoices, and writes treatment notes.
Clinics pay a monthly or yearly subscription.

Two clients share one API:

- `src/` is the web app (Next.js, App Router) and the API routes both clients call.
- `mobile/` is the Expo app practitioners use between sessions. It has its own `package.json`.

## Layout

```
src/app/api/         route handlers (auth, bookings, patients, invoices, webhooks)
src/components/      React components, one folder per product area
src/hooks/           client hooks
src/workers/         queue jobs (reminders, invoices, imports, sync)
src/lib/             shared code: db, session, mailer, analytics
mobile/src/screens/  mobile screens
mobile/src/api/      the mobile API client
scripts/             seed and maintenance scripts
e2e/                 Playwright tests
data/                exports pulled for one-off analysis; not read by the app
```

## Commands

- `pnpm dev` runs the web app on localhost:3000
- `pnpm test` runs unit tests, `pnpm e2e` runs Playwright against a local build
- `pnpm db:migrate` applies migrations, `pnpm seed:demo` fills a demo clinic
- `pnpm --filter mobile start` runs the Expo app

## Conventions

- TypeScript strict. No `any` in new code outside `src/lib/store.ts`.
- Route handlers validate input, then call the database; no business logic in components.
- A route that changes more than one table uses a transaction.
- Dates are stored in UTC and shown in the clinic's timezone.
- Patient data never goes into logs. Log ids, not names.
- User-facing copy is British English.

## Analytics

- Track activation, adoption, funnel and revenue moments. Not every interaction.
- Event names are constants in `src/lib/analytics-events.ts` (`Area - Subarea - Action`). Never an inline string.
- Money and booking outcomes fire on the server.
- Capture with a real user id or skip the capture.
- No personal data and no user-typed text in event properties.

## Testing

- A new route gets a test for the happy path and for the permission check.
- Playwright tests sign in through `e2e/helpers/session.ts`.

## Do not

- Do not edit migrations that have already run.
- Do not add a dependency without saying why in the PR.
- Do not commit anything from `data/`.
MD

cat > README.md <<'MD'
# Brindle

Bookings, reminders, invoices and notes for independent physiotherapy clinics.

- Web app and API: `src/`
- Mobile app (Expo): `mobile/`
- Getting started: copy `.env.example` to `.env.local`, then `pnpm install && pnpm db:migrate && pnpm dev`

Public launch: 14 December.
MD

cat > package.json <<'JSON'
{
  "name": "brindle",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "test": "vitest run",
    "e2e": "playwright test",
    "db:migrate": "prisma migrate deploy",
    "seed:demo": "tsx scripts/seed-demo.ts"
  },
  "dependencies": {
    "@prisma/client": "^6.1.0",
    "next": "^15.1.0",
    "posthog-js": "^1.200.0",
    "posthog-node": "^4.3.0",
    "react": "^19.0.0",
    "react-dom": "^19.0.0",
    "stripe": "^17.4.0",
    "zod": "^3.24.0"
  },
  "devDependencies": {
    "@playwright/test": "^1.49.0",
    "prisma": "^6.1.0",
    "tsx": "^4.19.0",
    "typescript": "^5.7.0",
    "vitest": "^2.1.0"
  }
}
JSON

cat > .env.example <<'ENV'
DATABASE_URL=postgres://brindle:brindle@localhost:5432/brindle
APP_ENV=development
NEXT_PUBLIC_APP_ENV=development
NEXT_PUBLIC_APP_URL=http://localhost:3000
POSTHOG_KEY=phc_same_project_for_every_environment
NEXT_PUBLIC_POSTHOG_KEY=phc_same_project_for_every_environment
STRIPE_SECRET_KEY=sk_test_xxx
STRIPE_WEBHOOK_SECRET=whsec_xxx
APPSTORE_SHARED_SECRET=xxx
GOOGLE_CLIENT_ID=xxx
GOOGLE_CLIENT_SECRET=xxx
DEV_FAKE_USER_ID=me
ENV

# ---- analytics wrappers (replace the generator defaults) ----
cat > src/lib/analytics.ts <<'TS'
import posthog from "posthog-js";
import type { EventName } from "./analytics-events";

type Props = Record<string, string | number | boolean | null | undefined>;

let started = false;

export function initAnalytics() {
  if (started || typeof window === "undefined") return;
  if (process.env.NEXT_PUBLIC_APP_ENV !== "production") return;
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
import type { EventName } from "./analytics-events";

const enabled = process.env.APP_ENV === "production";
const client = enabled ? new PostHog(process.env.POSTHOG_KEY!, { host: "https://eu.i.posthog.com" }) : null;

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

# ---- sign-up: browser form, email route, Google callback ----
cat > src/components/auth/SignupForm.tsx <<'TSX'
"use client";

import { useState } from "react";
import { identify, track } from "@/lib/analytics";
import { EVENTS } from "@/lib/analytics-events";
import { GoogleButton } from "./GoogleButton";

type Props = { inviteToken?: string };

export function SignupForm({ inviteToken }: Props) {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [clinicName, setClinicName] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function onSubmit(e: React.FormEvent) {
    e.preventDefault();
    setBusy(true);
    setError(null);

    const res = await fetch("/api/auth/signup", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ email, password, clinicName, inviteToken }),
    });
    const body = await res.json();
    setBusy(false);

    if (!res.ok) {
      setError(body.error);
      track(EVENTS.ACCOUNT_SIGN_UP_FAILED, {
        method: "email",
        status: res.status,
        error_message: body.error,
      });
      return;
    }

    identify(body.userId, { clinic_id: body.clinicId });
    track(EVENTS.ACCOUNT_SIGN_UP_COMPLETED, { method: "email", invited: Boolean(inviteToken) });
    window.location.assign("/onboarding");
  }

  return (
    <form onSubmit={onSubmit} className="stack">
      <h1>Set up your clinic</h1>
      <label>
        Clinic name
        <input value={clinicName} onChange={(e) => setClinicName(e.target.value)} required />
      </label>
      <label>
        Work email
        <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} required />
      </label>
      <label>
        Password
        <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} required />
      </label>
      {error ? <p role="alert">{error}</p> : null}
      <button type="submit" disabled={busy}>
        Create account
      </button>
      <GoogleButton label="Continue with Google" href="/api/auth/google/start" />
    </form>
  );
}
TSX

cat > src/components/auth/GoogleButton.tsx <<'TSX'
export function GoogleButton({ label, href }: { label: string; href: string }) {
  return (
    <a className="button button-secondary" href={href}>
      {label}
    </a>
  );
}
TSX

cat > src/app/api/auth/signup/route.ts <<'TS'
import { NextResponse } from "next/server";
import { db } from "@/lib/db";
import { sendWelcomeEmail } from "@/lib/mailer";
import { hashPassword } from "@/lib/passwords";
import { createSession } from "@/lib/session";

const EMAIL = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;

export async function POST(req: Request) {
  const { email, password, clinicName, inviteToken } = await req.json();
  const address = String(email ?? "").trim().toLowerCase();

  if (!EMAIL.test(address)) {
    return NextResponse.json({ error: `"${address}" is not a valid email address` }, { status: 422 });
  }
  if (String(password ?? "").length < 10) {
    return NextResponse.json({ error: "Password must be at least 10 characters" }, { status: 422 });
  }

  const existing = await db.user.findUnique({ where: { email: address } });
  if (existing) {
    return NextResponse.json({ error: `An account already exists for ${address}` }, { status: 409 });
  }

  const invite = inviteToken ? await db.invite.findUnique({ where: { token: inviteToken } }) : null;

  const { user, clinic } = await db.$transaction(async (tx) => {
    const clinic = invite
      ? await tx.clinic.findUniqueOrThrow({ where: { id: invite.clinicId } })
      : await tx.clinic.create({ data: { name: String(clinicName ?? "").trim() || "My clinic" } });
    const user = await tx.user.create({
      data: {
        email: address,
        passwordHash: await hashPassword(password),
        clinicId: clinic.id,
        role: invite ? invite.role : "owner",
      },
    });
    if (invite) await tx.invite.update({ where: { id: invite.id }, data: { acceptedAt: new Date() } });
    return { user, clinic };
  });

  await sendWelcomeEmail(user.id);
  const session = await createSession(user.id);

  return NextResponse.json(
    { userId: user.id, clinicId: clinic.id },
    { status: 201, headers: { "set-cookie": session.cookie } },
  );
}
TS

cat > src/app/api/auth/google/callback/route.ts <<'TS'
import { NextResponse } from "next/server";
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { db } from "@/lib/db";
import { exchangeGoogleCode } from "@/lib/google-oauth";
import { createSession } from "@/lib/session";

export async function GET(req: Request) {
  const url = new URL(req.url);
  const profile = await exchangeGoogleCode(url.searchParams.get("code"), url.searchParams.get("state"));
  if (!profile) return NextResponse.redirect(new URL("/login?error=google", url));

  let user = await db.user.findUnique({ where: { email: profile.email } });
  let created = false;

  if (!user) {
    const clinic = await db.clinic.create({ data: { name: `${profile.givenName}'s clinic` } });
    user = await db.user.create({
      data: { email: profile.email, googleSub: profile.sub, clinicId: clinic.id, role: "owner" },
    });
    created = true;
  }

  const session = await createSession(user.id);

  if (created) {
    captureServer(user.id, EVENTS.ACCOUNT_SIGN_UP_COMPLETED, { method: "google", invited: false });
  } else {
    captureServer(user.id, EVENTS.ACCOUNT_LOGIN_COMPLETED, { method: "google" });
  }

  return NextResponse.redirect(new URL(created ? "/onboarding" : "/diary", url), {
    headers: { "set-cookie": session.cookie },
  });
}
TS

# ---- bookings: browser intent, server outcome ----
cat > src/components/booking/NewBookingDialog.tsx <<'TSX'
"use client";

import { useEffect, useState } from "react";
import { track } from "@/lib/analytics";
import { EVENTS } from "@/lib/analytics-events";
import { PatientStep } from "./PatientStepView";
import { SlotPickerView } from "./SlotPickerView";

type Draft = { serviceId?: string; practitionerId?: string; startsAt?: string; patientId?: string; isNewPatient?: boolean };

export function NewBookingDialog({ entryPoint, onClose }: { entryPoint: "diary" | "patient" | "waitlist"; onClose: () => void }) {
  const [draft, setDraft] = useState<Draft>({});
  const [step, setStep] = useState<"slot" | "patient" | "review">("slot");
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    track(EVENTS.BOOKING_REQUEST_STARTED, { entry_point: entryPoint });
  }, [entryPoint]);

  async function confirm() {
    setSaving(true);
    const res = await fetch("/api/bookings", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify(draft),
    });
    setSaving(false);
    if (res.ok) onClose();
  }

  return (
    <dialog open>
      {step === "slot" ? (
        <SlotPickerView value={draft} onChange={setDraft} onNext={() => setStep("patient")} />
      ) : step === "patient" ? (
        <PatientStep value={draft} onChange={setDraft} onNext={() => setStep("review")} />
      ) : (
        <section>
          <h2>Review booking</h2>
          <button onClick={confirm} disabled={saving}>
            Confirm booking
          </button>
        </section>
      )}
      <button onClick={onClose}>Close</button>
    </dialog>
  );
}
TSX

cat > src/app/api/bookings/route.ts <<'TS'
import { NextResponse } from "next/server";
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { db } from "@/lib/db";
import { requireSession } from "@/lib/session";
import { slotIsFree } from "@/lib/slots";

export async function GET(req: Request) {
  const session = await requireSession(req);
  const day = new URL(req.url).searchParams.get("day");
  const bookings = await db.booking.findMany({ where: { clinicId: session.clinicId, day: day ?? undefined } });
  return NextResponse.json(bookings);
}

export async function POST(req: Request) {
  const session = await requireSession(req);
  const body = await req.json();

  const service = await db.service.findUniqueOrThrow({ where: { id: body.serviceId } });
  if (!(await slotIsFree(body.practitionerId, body.startsAt, service.durationMinutes))) {
    return NextResponse.json({ error: "That slot has just been taken" }, { status: 409 });
  }

  const booking = await db.booking.create({
    data: {
      clinicId: session.clinicId,
      practitionerId: body.practitionerId,
      patientId: body.patientId,
      serviceId: service.id,
      startsAt: body.startsAt,
      status: "confirmed",
      createdById: session.userId,
    },
  });

  const leadTimeDays = Math.max(0, Math.round((Date.parse(body.startsAt) - Date.now()) / 86_400_000));
  captureServer(session.userId, EVENTS.BOOKING_REQUEST_CONFIRMED, {
    service_type: service.type,
    lead_time_days: leadTimeDays,
    is_new_patient: Boolean(body.isNewPatient),
  });

  return NextResponse.json(booking, { status: 201 });
}
TS

# ---- subscriptions: Stripe and App Store webhooks ----
cat > src/app/api/webhooks/stripe/route.ts <<'TS'
import { NextResponse } from "next/server";
import type Stripe from "stripe";
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { db } from "@/lib/db";
import { stripe } from "@/lib/stripe";

export async function POST(req: Request) {
  const payload = await req.text();
  const event = stripe.webhooks.constructEvent(
    payload,
    req.headers.get("stripe-signature")!,
    process.env.STRIPE_WEBHOOK_SECRET!,
  );

  switch (event.type) {
    case "customer.subscription.created":
      await handleSubscriptionCreated(event.data.object as Stripe.Subscription);
      break;
    case "invoice.paid":
      await handleRenewal(event.data.object as Stripe.Invoice);
      break;
    case "customer.subscription.deleted":
      await handleCancellation(event.data.object as Stripe.Subscription);
      break;
    case "invoice.payment_failed":
      await handlePaymentFailed(event.data.object as Stripe.Invoice);
      break;
  }
  return NextResponse.json({ received: true });
}

async function ownerOf(customerId: string) {
  const clinic = await db.clinic.findFirstOrThrow({ where: { stripeCustomerId: customerId } });
  return { clinic, ownerId: clinic.ownerId as string };
}

async function handleSubscriptionCreated(sub: Stripe.Subscription) {
  const { clinic, ownerId } = await ownerOf(sub.customer as string);
  const price = sub.items.data[0].price;
  await db.subscription.create({
    data: { clinicId: clinic.id, provider: "stripe", plan: price.lookup_key!, interval: price.recurring!.interval, status: "active" },
  });
  captureServer(ownerId, EVENTS.BILLING_SUBSCRIPTION_STARTED, {
    plan: price.lookup_key,
    interval: price.recurring!.interval,
  });
}

async function handleRenewal(invoice: Stripe.Invoice) {
  if (invoice.billing_reason !== "subscription_cycle") return;
  const { clinic, ownerId } = await ownerOf(invoice.customer as string);
  const sub = await db.subscription.update({
    where: { clinicId: clinic.id },
    data: { renewedAt: new Date(), status: "active" },
  });
  captureServer(ownerId, EVENTS.BILLING_SUBSCRIPTION_RENEWED, { plan: sub.plan, interval: sub.interval });
}

async function handleCancellation(stripeSub: Stripe.Subscription) {
  const { clinic, ownerId } = await ownerOf(stripeSub.customer as string);
  const sub = await db.subscription.update({
    where: { clinicId: clinic.id },
    data: { status: "cancelled", cancelledAt: new Date() },
  });
  captureServer(ownerId, EVENTS.BILLING_SUBSCRIPTION_CANCELLED, {
    plan: sub.plan,
    months_active: monthsBetween(sub.createdAt, new Date()),
  });
}

async function handlePaymentFailed(invoice: Stripe.Invoice) {
  const { clinic, ownerId } = await ownerOf(invoice.customer as string);
  const sub = await db.subscription.update({ where: { clinicId: clinic.id }, data: { status: "past_due" } });
  captureServer(ownerId, EVENTS.BILLING_PAYMENT_FAILED, { plan: sub.plan, attempt_count: invoice.attempt_count });
}

function monthsBetween(from: Date, to: Date) {
  return (to.getFullYear() - from.getFullYear()) * 12 + (to.getMonth() - from.getMonth());
}
TS

cat > src/app/api/webhooks/appstore/route.ts <<'TS'
import { NextResponse } from "next/server";
import { verifyAppStoreNotification } from "@/lib/appstore";
import { db } from "@/lib/db";

type Transaction = { originalTransactionId: string; productId: string; appAccountToken: string };

const PLAN_BY_PRODUCT: Record<string, { plan: string; interval: "month" | "year" }> = {
  "app.brindle.solo.monthly": { plan: "solo", interval: "month" },
  "app.brindle.solo.yearly": { plan: "solo", interval: "year" },
  "app.brindle.clinic.monthly": { plan: "clinic", interval: "month" },
  "app.brindle.clinic.yearly": { plan: "clinic", interval: "year" },
};

export async function POST(req: Request) {
  const notification = await verifyAppStoreNotification(await req.text());
  if (!notification) return NextResponse.json({ error: "bad signature" }, { status: 400 });

  const tx = notification.transaction as Transaction;
  switch (notification.notificationType) {
    case "SUBSCRIBED":
      await handleSubscriptionCreated(tx);
      break;
    case "DID_RENEW":
      await handleRenewal(tx);
      break;
    case "EXPIRED":
    case "REFUND":
      await handleCancellation(tx);
      break;
    case "DID_FAIL_TO_RENEW":
      await handlePaymentFailed(tx);
      break;
  }
  return NextResponse.json({ received: true });
}

async function clinicOf(tx: Transaction) {
  return db.clinic.findFirstOrThrow({ where: { appAccountToken: tx.appAccountToken } });
}

async function handleSubscriptionCreated(tx: Transaction) {
  const clinic = await clinicOf(tx);
  const product = PLAN_BY_PRODUCT[tx.productId];
  await db.subscription.create({
    data: {
      clinicId: clinic.id,
      provider: "appstore",
      plan: product.plan,
      interval: product.interval,
      status: "active",
      externalId: tx.originalTransactionId,
    },
  });
}

async function handleRenewal(tx: Transaction) {
  const clinic = await clinicOf(tx);
  await db.subscription.update({ where: { clinicId: clinic.id }, data: { renewedAt: new Date(), status: "active" } });
}

async function handleCancellation(tx: Transaction) {
  const clinic = await clinicOf(tx);
  await db.subscription.update({
    where: { clinicId: clinic.id },
    data: { status: "cancelled", cancelledAt: new Date() },
  });
}

async function handlePaymentFailed(tx: Transaction) {
  const clinic = await clinicOf(tx);
  await db.subscription.update({ where: { clinicId: clinic.id }, data: { status: "past_due" } });
}
TS

# ---- mobile app ----
cat > mobile/package.json <<'JSON'
{
  "name": "brindle-mobile",
  "version": "1.3.0",
  "private": true,
  "main": "expo-router/entry",
  "scripts": {
    "start": "expo start",
    "ios": "expo run:ios",
    "android": "expo run:android",
    "test": "jest"
  },
  "dependencies": {
    "@react-navigation/native": "^7.0.0",
    "@react-navigation/native-stack": "^7.1.0",
    "@sentry/react-native": "^6.3.0",
    "date-fns": "^4.1.0",
    "expo": "^52.0.0",
    "expo-notifications": "^0.29.0",
    "expo-secure-store": "^14.0.0",
    "react": "18.3.1",
    "react-native": "0.76.3",
    "react-native-iap": "^12.15.0",
    "react-native-safe-area-context": "^4.12.0",
    "react-native-screens": "^4.1.0"
  },
  "devDependencies": {
    "jest": "^29.7.0",
    "typescript": "^5.7.0"
  }
}
JSON

cat > mobile/src/api/client.ts <<'TS'
import * as SecureStore from "expo-secure-store";

const BASE_URL = process.env.EXPO_PUBLIC_API_URL ?? "https://app.brindle.example";

export async function api<T>(path: string, init: RequestInit = {}): Promise<T> {
  const token = await SecureStore.getItemAsync("session");
  const res = await fetch(`${BASE_URL}${path}`, {
    ...init,
    headers: {
      "content-type": "application/json",
      ...(token ? { authorization: `Bearer ${token}` } : {}),
      ...init.headers,
    },
  });
  if (!res.ok) throw new ApiError(res.status, (await res.json()).error);
  return res.json();
}

export class ApiError extends Error {
  constructor(public status: number, message: string) {
    super(message);
  }
}

export async function saveSession(token: string) {
  await SecureStore.setItemAsync("session", token);
}
TS

cat > mobile/src/navigation/RootNavigator.tsx <<'TSX'
import { NavigationContainer } from "@react-navigation/native";
import { createNativeStackNavigator } from "@react-navigation/native-stack";
import { SignUpScreen } from "../screens/auth/SignUpScreen";
import { BookingReviewScreen } from "../screens/booking/BookingReviewScreen";
import { NewBookingScreen } from "../screens/booking/NewBookingScreen";
import { PatientPickerScreen } from "../screens/booking/PatientPickerScreen";
import { SlotPickerScreen } from "../screens/booking/SlotPickerScreen";
import { DiaryScreen } from "../screens/DiaryScreen";
import { PaywallScreen } from "../screens/PaywallScreen";

const Stack = createNativeStackNavigator();

export function RootNavigator({ signedIn }: { signedIn: boolean }) {
  return (
    <NavigationContainer>
      <Stack.Navigator initialRouteName={signedIn ? "Diary" : "SignUp"}>
        <Stack.Screen name="SignUp" component={SignUpScreen} options={{ title: "Set up your clinic" }} />
        <Stack.Screen name="Diary" component={DiaryScreen} />
        <Stack.Screen name="NewBooking" component={NewBookingScreen} options={{ title: "New booking" }} />
        <Stack.Screen name="SlotPicker" component={SlotPickerScreen} options={{ title: "Pick a time" }} />
        <Stack.Screen name="PatientPicker" component={PatientPickerScreen} options={{ title: "Patient" }} />
        <Stack.Screen name="BookingReview" component={BookingReviewScreen} options={{ title: "Review" }} />
        <Stack.Screen name="Paywall" component={PaywallScreen} options={{ title: "Choose a plan" }} />
      </Stack.Navigator>
    </NavigationContainer>
  );
}
TSX

cat > mobile/src/screens/auth/SignUpScreen.tsx <<'TSX'
import { useState } from "react";
import { Button, Text, TextInput, View } from "react-native";
import { api, ApiError, saveSession } from "../../api/client";

export function SignUpScreen({ navigation }: any) {
  const [clinicName, setClinicName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);

  async function submit() {
    setError(null);
    try {
      const res = await api<{ userId: string; clinicId: string; token: string }>("/api/auth/signup", {
        method: "POST",
        body: JSON.stringify({ email, password, clinicName }),
      });
      await saveSession(res.token);
      navigation.replace("Diary");
    } catch (e) {
      setError(e instanceof ApiError ? e.message : "Something went wrong. Try again.");
    }
  }

  return (
    <View>
      <TextInput placeholder="Clinic name" value={clinicName} onChangeText={setClinicName} />
      <TextInput placeholder="Work email" value={email} onChangeText={setEmail} autoCapitalize="none" />
      <TextInput placeholder="Password" value={password} onChangeText={setPassword} secureTextEntry />
      {error ? <Text accessibilityRole="alert">{error}</Text> : null}
      <Button title="Create account" onPress={submit} />
    </View>
  );
}
TSX

cat > mobile/src/screens/DiaryScreen.tsx <<'TSX'
import { useEffect, useState } from "react";
import { Button, FlatList, Text, View } from "react-native";
import { api } from "../api/client";

type Booking = { id: string; startsAt: string; patientName: string; serviceName: string; status: string };

export function DiaryScreen({ navigation }: any) {
  const [day, setDay] = useState(() => new Date().toISOString().slice(0, 10));
  const [bookings, setBookings] = useState<Booking[]>([]);

  useEffect(() => {
    api<Booking[]>(`/api/bookings?day=${day}`).then(setBookings);
  }, [day]);

  return (
    <View>
      <Text>{day}</Text>
      <FlatList
        data={bookings}
        keyExtractor={(b) => b.id}
        renderItem={({ item }) => (
          <Text>
            {item.startsAt.slice(11, 16)} {item.patientName} · {item.serviceName}
          </Text>
        )}
      />
      <Button title="New booking" onPress={() => navigation.navigate("NewBooking", { day })} />
    </View>
  );
}
TSX

cat > mobile/src/screens/booking/NewBookingScreen.tsx <<'TSX'
import { useEffect, useState } from "react";
import { FlatList, Pressable, Text, View } from "react-native";
import { api } from "../../api/client";

type Service = { id: string; name: string; durationMinutes: number };

export function NewBookingScreen({ navigation, route }: any) {
  const [services, setServices] = useState<Service[]>([]);

  useEffect(() => {
    api<Service[]>("/api/services").then(setServices);
  }, []);

  return (
    <View>
      <Text>What is the booking for?</Text>
      <FlatList
        data={services}
        keyExtractor={(s) => s.id}
        renderItem={({ item }) => (
          <Pressable onPress={() => navigation.navigate("SlotPicker", { day: route.params.day, serviceId: item.id })}>
            <Text>
              {item.name} ({item.durationMinutes} min)
            </Text>
          </Pressable>
        )}
      />
    </View>
  );
}
TSX

cat > mobile/src/screens/booking/SlotPickerScreen.tsx <<'TSX'
import { useEffect, useState } from "react";
import { FlatList, Pressable, Text, View } from "react-native";
import { api } from "../../api/client";

type Slot = { practitionerId: string; practitionerName: string; startsAt: string };

export function SlotPickerScreen({ navigation, route }: any) {
  const { day, serviceId } = route.params;
  const [slots, setSlots] = useState<Slot[]>([]);

  useEffect(() => {
    api<Slot[]>(`/api/slots?day=${day}&serviceId=${serviceId}`).then(setSlots);
  }, [day, serviceId]);

  return (
    <View>
      <FlatList
        data={slots}
        keyExtractor={(s) => `${s.practitionerId}-${s.startsAt}`}
        ListEmptyComponent={<Text>No free times on this day.</Text>}
        renderItem={({ item }) => (
          <Pressable onPress={() => navigation.navigate("PatientPicker", { serviceId, ...item })}>
            <Text>
              {item.startsAt.slice(11, 16)} · {item.practitionerName}
            </Text>
          </Pressable>
        )}
      />
    </View>
  );
}
TSX

cat > mobile/src/screens/booking/PatientPickerScreen.tsx <<'TSX'
import { useEffect, useState } from "react";
import { Button, FlatList, Pressable, Text, TextInput, View } from "react-native";
import { api } from "../../api/client";

type Patient = { id: string; name: string };

export function PatientPickerScreen({ navigation, route }: any) {
  const [query, setQuery] = useState("");
  const [patients, setPatients] = useState<Patient[]>([]);

  useEffect(() => {
    if (query.length < 2) return;
    api<Patient[]>(`/api/patients?q=${encodeURIComponent(query)}`).then(setPatients);
  }, [query]);

  async function createPatient() {
    const patient = await api<Patient>("/api/patients", { method: "POST", body: JSON.stringify({ name: query }) });
    navigation.navigate("BookingReview", { ...route.params, patientId: patient.id, isNewPatient: true });
  }

  return (
    <View>
      <TextInput placeholder="Search patients" value={query} onChangeText={setQuery} />
      <FlatList
        data={patients}
        keyExtractor={(p) => p.id}
        renderItem={({ item }) => (
          <Pressable onPress={() => navigation.navigate("BookingReview", { ...route.params, patientId: item.id })}>
            <Text>{item.name}</Text>
          </Pressable>
        )}
      />
      <Button title={`Add "${query}" as a new patient`} onPress={createPatient} disabled={query.length < 2} />
    </View>
  );
}
TSX

cat > mobile/src/screens/booking/BookingReviewScreen.tsx <<'TSX'
import { useState } from "react";
import { Button, Text, View } from "react-native";
import { api, ApiError } from "../../api/client";

export function BookingReviewScreen({ navigation, route }: any) {
  const { serviceId, practitionerId, practitionerName, startsAt, patientId, isNewPatient } = route.params;
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  async function confirm() {
    setSaving(true);
    try {
      await api("/api/bookings", {
        method: "POST",
        body: JSON.stringify({ serviceId, practitionerId, startsAt, patientId, isNewPatient }),
      });
      navigation.popToTop();
    } catch (e) {
      setError(e instanceof ApiError ? e.message : "Could not save the booking.");
    } finally {
      setSaving(false);
    }
  }

  return (
    <View>
      <Text>
        {startsAt.slice(0, 10)} at {startsAt.slice(11, 16)} with {practitionerName}
      </Text>
      {error ? <Text accessibilityRole="alert">{error}</Text> : null}
      <Button title="Confirm booking" onPress={confirm} disabled={saving} />
    </View>
  );
}
TSX

cat > mobile/src/screens/PaywallScreen.tsx <<'TSX'
import { useEffect, useState } from "react";
import { Button, Text, View } from "react-native";
import { getSubscriptions, requestSubscription, type Subscription } from "react-native-iap";
import { api } from "../api/client";

const PRODUCTS = ["app.brindle.solo.monthly", "app.brindle.solo.yearly", "app.brindle.clinic.monthly", "app.brindle.clinic.yearly"];

export function PaywallScreen({ navigation }: any) {
  const [products, setProducts] = useState<Subscription[]>([]);

  useEffect(() => {
    getSubscriptions({ skus: PRODUCTS }).then(setProducts);
  }, []);

  async function buy(sku: string) {
    const { appAccountToken } = await api<{ appAccountToken: string }>("/api/billing/app-account-token");
    await requestSubscription({ sku, appAccountToken });
    navigation.goBack();
  }

  return (
    <View>
      <Text>Your trial ends soon. Pick a plan to keep your diary.</Text>
      {products.map((p) => (
        <Button key={p.productId} title={`${p.title} · ${(p as any).localizedPrice}`} onPress={() => buy(p.productId)} />
      ))}
    </View>
  );
}
TSX

# ---- seed and e2e ----
cat > scripts/seed-demo.ts <<'TS'
// Fills a demo clinic by driving the real API, so reminders, invoices and reports have something to show.
// Usage: pnpm seed:demo [days]
import { db } from "../src/lib/db";

const BASE = process.env.NEXT_PUBLIC_APP_URL ?? "http://localhost:3000";
const DAYS = Number(process.argv[2] ?? 30);

async function main() {
  const owner = await db.user.upsert({
    where: { id: "u1" },
    update: {},
    create: { id: "u1", email: "demo-owner@brindle.example", role: "owner", clinicId: "demo-clinic" },
  });
  const token = await sessionFor(owner.id);

  for (let d = 0; d < DAYS; d++) {
    for (let slot = 0; slot < 14; slot++) {
      await fetch(`${BASE}/api/bookings`, {
        method: "POST",
        headers: { "content-type": "application/json", authorization: `Bearer ${token}` },
        body: JSON.stringify(demoBooking(d, slot)),
      });
    }
  }
}

function demoBooking(day: number, slot: number) {
  const startsAt = new Date(Date.UTC(2026, 8, 1 + day, 8 + Math.floor(slot / 2), slot % 2 ? 30 : 0));
  return {
    serviceId: slot % 3 === 0 ? "svc-initial" : "svc-follow-up",
    practitionerId: `prac-${(slot % 4) + 1}`,
    patientId: `demo-patient-${(day * 14 + slot) % 220}`,
    startsAt: startsAt.toISOString(),
    isNewPatient: slot % 5 === 0,
  };
}

async function sessionFor(userId: string) {
  const session = await db.session.create({ data: { userId, expiresAt: new Date(Date.now() + 86_400_000) } });
  return session.token as string;
}

main().then(() => process.exit(0));
TS

cat > e2e/helpers/session.ts <<'TS'
import type { Page } from "@playwright/test";

export const E2E_USER = { id: "test-user", email: "e2e@brindle.example", password: "correct-horse-battery" };

export async function signIn(page: Page) {
  await page.goto("/login");
  await page.getByLabel("Work email").fill(E2E_USER.email);
  await page.getByLabel("Password").fill(E2E_USER.password);
  await page.getByRole("button", { name: "Sign in" }).click();
  await page.waitForURL("**/diary");
}

export async function resetE2eClinic(page: Page) {
  await page.request.post("/api/dev/reset", { data: { userId: E2E_USER.id } });
}
TS

cat > e2e/booking.spec.ts <<'TS'
import { expect, test } from "@playwright/test";
import { resetE2eClinic, signIn } from "./helpers/session";

test.beforeEach(async ({ page }) => {
  await resetE2eClinic(page);
  await signIn(page);
});

test("front desk books a follow-up from the diary", async ({ page }) => {
  await page.getByRole("button", { name: "New booking" }).click();
  await page.getByRole("option", { name: "Follow-up" }).click();
  await page.getByRole("button", { name: /09:30/ }).click();
  await page.getByPlaceholder("Search patients").fill("Okafor");
  await page.getByRole("option", { name: /Okafor/ }).click();
  await page.getByRole("button", { name: "Confirm booking" }).click();
  await expect(page.getByText("Booked")).toBeVisible();
});

test("a taken slot shows an error and keeps the draft", async ({ page }) => {
  await page.getByRole("button", { name: "New booking" }).click();
  await page.getByRole("option", { name: "Initial assessment" }).click();
  await page.getByRole("button", { name: /10:00/ }).click();
  await page.getByPlaceholder("Search patients").fill("Lindqvist");
  await page.getByRole("option", { name: /Lindqvist/ }).click();
  await page.request.post("/api/dev/take-slot", { data: { time: "10:00" } });
  await page.getByRole("button", { name: "Confirm booking" }).click();
  await expect(page.getByRole("alert")).toContainText("just been taken");
});

test("signing up twice with the same address is refused", async ({ page }) => {
  await page.goto("/signup");
  await page.getByLabel("Clinic name").fill("E2E clinic");
  await page.getByLabel("Work email").fill("e2e@brindle.example");
  await page.getByLabel("Password").fill("correct-horse-battery");
  await page.getByRole("button", { name: "Create account" }).click();
  await expect(page.getByRole("alert")).toContainText("already exists");
});
TS

# ---- data pulled for this check ----
cat > data/db-summary.md <<'MD'
# Production database, 2026-09-03 to 2026-12-01

- Accounts created: 187
- Paid subscriptions started on the web (Stripe): 34
- Paid subscriptions started in the App Store: 18
- Bookings confirmed: 3,264
MD

{
  printf 'event,events,persons,first_seen,last_seen,top_distinct_id,events_from_top_id\n'
  awk -F'|' '{ printf "%s,%s,%s,%s,%s,%s,%s\n", $1, $2, $3, $4, $5, $6, $7 }' <<'ROWS'
Notification - Email - Sent|12480|139|2026-09-03|2026-12-01|u1|6902
Booking - Request - Confirmed|31480|142|2026-09-03|2026-12-01|u1|21950
Booking - Request - Started|24102|97|2026-09-03|2026-12-01|u1|21340
Booking - Slot - Picked|23655|96|2026-09-03|2026-12-01|u1|21102
Booking - Patient - Attached|22980|95|2026-09-03|2026-12-01|u1|20877
Diary - Day View - Viewed|11842|98|2026-09-03|2026-12-01|u1|7410
Account - Session - Started|9214|131|2026-09-03|2026-12-01|u1|5120
Patient - Record - Created|8940|133|2026-09-03|2026-12-01|u1|6204
Reminder - Email - Sent|7214|118|2026-09-03|2026-12-01|u1|4390
Reminder - Text Message - Sent|6630|107|2026-09-04|2026-12-01|u1|4012
Diary - Week View - Viewed|6120|91|2026-09-03|2026-12-01|u1|3688
Payment - Invoice - Created|4410|86|2026-09-03|2026-12-01|u1|2950
Account - Login - Completed|4388|128|2026-09-03|2026-12-01|test-user|2904
Payment - Invoice - Sent|4102|84|2026-09-03|2026-12-01|u1|2861
Search - Query - Submitted|3340|84|2026-09-03|2026-12-01|me|1480
Booking - Attendance - Marked|3302|79|2026-09-03|2026-12-01|u1|1466
Onboarding - Step - Completed|2988|109|2026-09-03|2026-12-01|u1|2102
Service - Type - Created|2914|109|2026-09-03|2026-12-01|u1|2520
[Booking] - Request - Cancelled|2877|121|2026-09-03|2026-12-01|u1|1930
Practitioner - Profile - Created|2260|104|2026-09-03|2026-12-01|u1|1975
Notes - Treatment Note - Created|2204|61|2026-09-05|2026-12-01|u1|1318
Patient - Intake Form - Sent|2105|88|2026-09-04|2026-12-01|u1|1340
Account - Sign Up - Completed|1930|117|2026-09-03|2026-12-01|test-user|1811
Diary - Filter - Applied|1904|67|2026-09-03|2026-12-01|me|1102
Notes - Treatment Note - Signed|1876|57|2026-09-05|2026-12-01|u1|1202
Practitioner - Availability - Updated|1718|96|2026-09-03|2026-12-01|u1|1204
Booking - Reschedule - Completed|1642|102|2026-09-03|2026-12-01|test-user|988
Onboarding - Checklist - Viewed|1620|112|2026-09-03|2026-12-01|u1|902
Patient - Record - Updated|1377|74|2026-09-03|2026-12-01|me|520
Clinic - Profile - Created|1322|119|2026-09-03|2026-12-01|u1|1190
Billing - Trial - Started|1298|118|2026-09-03|2026-12-01|u1|1171
Payment - Invoice - Paid|1288|71|2026-09-06|2026-12-01|test-user|644
Booking - Request - Abandoned|1214|83|2026-09-03|2026-12-01|test-user|640
Notification - Digest - Sent|1012|96|2026-09-07|2026-11-30|usr_91c2e07a|13
Report - Dashboard - Viewed|940|66|2026-09-04|2026-12-01|me|402
Clinic - Profile - Updated|804|88|2026-09-03|2026-12-01|u1|512
Diary - Slot - Blocked|733|58|2026-09-04|2026-12-01|usr_2be7714d|41
Billing - Plan Page - Viewed|702|93|2026-09-03|2026-12-01|test-user|344
Team - Invite - Sent|644|72|2026-09-03|2026-11-30|u1|410
Account - Login - Failed|612|44|2026-09-04|2026-11-30|test-user|401
Booking - No Show - Marked|508|64|2026-09-05|2026-12-01|usr_c40d98e1|37
Support - Help Article - Viewed|512|77|2026-09-03|2026-12-01|me|140
Service - Type - Updated|488|63|2026-09-03|2026-11-30|u1|301
Settings - Profile - Updated|420|81|2026-09-03|2026-12-01|me|144
Report - Utilisation - Viewed|388|51|2026-09-08|2026-12-01|me|190
Clinic - OpeningHours - Updated|366|71|2026-09-03|2026-11-30|u1|240
Report - Revenue - Viewed|301|48|2026-09-08|2026-12-01|me|166
Practitioner - Time Off - Added|264|47|2026-09-09|2026-12-01|usr_91c2e07a|19
Billing - Checkout - Started|233|58|2026-09-05|2026-12-01|test-user|141
Booking - Recurring Series - Created|219|3|2026-10-02|2026-11-06|u1|201
Account - Sign Up Failed|212|9|2026-09-05|2026-11-27|test-user|188
Reminder - Template - Updated|188|39|2026-09-04|2026-11-29|me|96
Team - Invite - Accepted|188|83|2026-09-04|2026-12-01|usr_07aa53f2|4
Settings - Notification Preferences - Updated|166|54|2026-09-06|2026-11-30|me|48
Clinic - Location - Added|143|38|2026-09-03|2026-11-28|me|77
Account - Email - Verified|131|124|2026-09-03|2026-12-01|me|8
Clinic - Logo - Uploaded|97|52|2026-09-04|2026-11-30|me|31
Patient - Intake Form - Completed|96|2|2026-09-30|2026-11-04|test-user|90
Reminder - Schedule - Updated|92|33|2026-09-10|2026-11-29|usr_2be7714d|9
Settings - Password - Changed|73|40|2026-09-07|2026-11-30|test-user|21
Billing - Subscription - Renewed|71|31|2026-10-11|2026-12-01|test-user|12
Service - Type - Archived|66|3|2026-09-18|2026-11-06|u1|58
Calendar - GoogleSync - Connected|59|27|2026-09-12|2026-11-29|me|22
Account - Password Reset - Requested|58|21|2026-09-09|2026-11-29|test-user|30
Support - Contact Form - Submitted|44|29|2026-09-11|2026-11-30|test-user|9
Practitioner - Profile - Archived|41|2|2026-09-22|2026-11-05|test-user|36
Billing - Subscription - Started|40|35|2026-09-11|2026-11-30|test-user|6
Team - Member - Removed|37|3|2026-09-14|2026-11-06|u1|31
Billing - Payment - Failed|27|8|2026-09-19|2026-11-26|test-user|19
Billing - Subscription - Cancelled|14|9|2026-10-03|2026-11-28|test-user|6
ROWS
} > data/event-counts-90d.csv

{
  printf 'distinct_id,events,first_seen,last_seen\n'
  printf 'u1,152340,2026-09-03,2026-11-06\n'
  printf 'test-user,21655,2026-09-03,2026-11-06\n'
  printf 'me,9480,2026-09-03,2026-11-05\n'
  printf 'usr_91c2e07a,1904,2026-09-07,2026-12-01\n'
  printf 'usr_2be7714d,1688,2026-09-04,2026-12-01\n'
  printf 'usr_c40d98e1,1541,2026-09-05,2026-11-30\n'
  printf 'usr_07aa53f2,1397,2026-09-04,2026-12-01\n'
  awk 'BEGIN {
    for (i = 1; i <= 36; i++) {
      id = sprintf("usr_%08x", (i * 2654435761) % 4294967296)
      events = 1310 - i * 29 + (i % 4) * 11
      fd = 3 + (i * 7) % 60
      first = (fd <= 30) ? sprintf("2026-09-%02d", fd) : sprintf("2026-10-%02d", fd - 30)
      last = sprintf("2026-%s", (i % 5 == 0) ? sprintf("11-%02d", 20 + i % 9) : sprintf("12-%02d", 1))
      printf "%s,%d,%s,%s\n", id, events, first, last
    }
  }'
} > data/top-distinct-ids-90d.csv
