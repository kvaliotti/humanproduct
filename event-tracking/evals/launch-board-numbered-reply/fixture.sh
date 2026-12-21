#!/usr/bin/env bash
# Quillmate: a writing-practice product. This workspace is the analytics repo, with a read-only copy of the app in app-src/.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

mkdir -p metrics boards data handoffs marketing-site app-src

# ---- app copy: registry, call sites and the event catalogue (60 product events here, 30 common ones from the generator) ----
bash "$here/../fixture-registry.sh" --root app-src --common --catalog metrics/event-catalog.md <<'ROWS'
Account - Sign Up - Started|-|src/components/auth/SignupForm.tsx|client|method
Account - Sign Up - Completed|-|src/app/api/auth/signup/route.ts|server|method,platform
Account - Sign Up - Completed|-|src/app/api/auth/google/callback/route.ts|server|method,platform
Account - Sign Up - Completed|-|src/app/api/auth/google/native/route.ts|server|method,platform
Account - Sign Up - Completed|-|src/app/api/auth/apple/native/route.ts|server|method,platform
Account - Login - Completed|s|src/app/api/auth/login/route.ts|completeLogin|method
Account - Email - Verified|s|src/app/api/auth/verify/route.ts|verifyEmail|
Essay - Draft - Started|b|src/components/essay/EssayEditor.tsx|onDraftStarted|mode,prompt_type
Essay - Draft - Saved|s|src/app/api/essays/route.ts|saveDraft|mode,word_count
Essay - Submission - Completed|s|src/app/api/essays/submit/route.ts|submitEssay|mode,word_count,attempt_number
Essay - Grade - Completed|s|src/workers/grade-essay.ts|completeGrade|mode,passed,band,attempt_number
Essay - Grade - Failed|s|src/workers/grade-essay.ts|failGrade|reason_code
Essay - Feedback - Viewed|b|src/components/essay/FeedbackPanel.tsx|onFeedbackViewed|mode,band
Essay - Rewrite - Started|b|src/components/essay/FeedbackPanel.tsx|onRewriteStarted|mode
Essay - Timer - Expired|b|src/components/essay/TimedBanner.tsx|onTimerExpired|word_count
Essay - Draft - Deleted|s|src/app/api/essays/route.ts|deleteDraft|
Essay - History - Viewed|b|src/components/essay/HistoryList.tsx|onHistoryViewed|essay_count
Prompt - Library - Viewed|b|src/components/prompts/PromptLibrary.tsx|onLibraryViewed|
Prompt - Item - Selected|b|src/components/prompts/PromptLibrary.tsx|onPromptSelected|prompt_type,level
Prompt - Custom Item - Created|b|src/components/prompts/CustomPromptDialog.tsx|onCustomPromptCreated|prompt_length
Prompt - Daily Item - Opened|b|src/components/prompts/DailyPromptCard.tsx|onDailyPromptOpened|
Practice - Mode - Selected|b|src/components/practice/ModePicker.tsx|onModeSelected|mode
Practice - Session - Started|b|src/hooks/usePracticeSession.ts|onSessionStarted|mode
Practice - Session - Completed|s|src/app/api/practice/route.ts|completeSession|mode,minutes
Practice - Level - Changed|s|src/app/api/practice/level/route.ts|changeLevel|from_level,to_level
Feedback - Comment - Expanded|b|src/components/essay/InlineComment.tsx|onCommentExpanded|criterion
Feedback - Suggestion - Accepted|b|src/components/essay/InlineComment.tsx|onSuggestionAccepted|criterion
Feedback - Suggestion - Dismissed|b|src/components/essay/InlineComment.tsx|onSuggestionDismissed|criterion
Feedback - Rating - Submitted|b|src/components/essay/FeedbackRating.tsx|onRatingSubmitted|rating
Vocabulary - Word - Saved|b|src/components/vocabulary/WordPopover.tsx|onWordSaved|source
Vocabulary - List - Viewed|b|src/components/vocabulary/WordList.tsx|onWordListViewed|word_count
Vocabulary - Review - Completed|s|src/app/api/vocabulary/review/route.ts|completeReview|words_reviewed
Streak - Day - Extended|s|src/workers/update-streaks.ts|extendStreak|streak_length
Streak - Run - Broken|s|src/workers/update-streaks.ts|breakStreak|streak_length
Streak - Reminder - Sent|s|src/workers/streak-reminder.ts|sendStreakReminder|channel
Streak - Freeze - Used|b|src/components/streak/FreezeButton.tsx|onFreezeUsed|freezes_left
Goal - Target - Set|b|src/components/goals/GoalDialog.tsx|onGoalSet|essays_per_week
Goal - Target - Reached|s|src/workers/update-streaks.ts|reachGoal|essays_per_week
Progress - Report - Viewed|b|src/components/progress/ProgressPage.tsx|onProgressViewed|range
Progress - Band - Improved|s|src/workers/grade-essay.ts|recordBandImproved|from_band,to_band
Progress - Certificate - Downloaded|b|src/components/progress/CertificateCard.tsx|onCertificateDownloaded|level
Billing - Plan Page - Viewed|b|src/components/billing/PlanPage.tsx|onPlanPageViewed|current_plan
Billing - Checkout - Started|b|src/components/billing/PlanPage.tsx|onCheckoutStarted|plan,interval
Billing - Paywall - Shown|b|src/components/billing/Paywall.tsx|onPaywallShown|trigger
Billing - Subscription - Started|s|src/app/api/webhooks/billing/route.ts|startSubscription|plan,interval
Billing - Subscription - Renewed|s|src/app/api/webhooks/billing/route.ts|renewSubscription|plan
Billing - Subscription - Cancelled|s|src/app/api/webhooks/billing/route.ts|cancelSubscription|plan,months_active
Billing - Payment - Failed|s|src/app/api/webhooks/billing/route.ts|failPayment|attempt_count
Class - Group - Created|s|src/app/api/classes/route.ts|createClass|size_band
Class - Student - Invited|s|src/app/api/classes/invite/route.ts|inviteStudent|invite_count
Class - Student - Joined|s|src/app/api/classes/join/route.ts|joinClass|
Class - Assignment - Created|s|src/app/api/classes/assignments/route.ts|createAssignment|mode,due_in_days
Class - Assignment - Submitted|s|src/app/api/classes/assignments/route.ts|submitAssignment|mode
Class - Report - Viewed|b|src/components/classes/ClassReport.tsx|onClassReportViewed|student_count
Referral - Invite - Sent|b|src/components/referral/InviteCard.tsx|onInviteSent|channel
Referral - Invite - Accepted|s|src/app/api/referral/route.ts|acceptReferral|
Share - Essay Link - Created|b|src/components/essay/ShareDialog.tsx|onShareLinkCreated|
Editor - Word Goal - Reached|b|src/components/essay/EssayEditor.tsx|onWordGoalReached|word_goal
Editor - Outline - Generated|s|src/app/api/outline/route.ts|generateOutline|mode
Editor - Document - Imported|b|src/components/essay/ImportButton.tsx|onDocumentImported|file_type
Mobile - App - Opened|b|mobile/src/analytics/lifecycle.ts|onAppOpened|platform,app_version
Mobile - Push Permission - Answered|b|mobile/src/screens/PushPermissionScreen.tsx|onPushAnswered|granted
Mobile - Offline Draft - Synced|b|mobile/src/sync/drafts.ts|onDraftSynced|draft_count
Essay - Draft - Started|b|src/components/prompts/DailyPromptCard.tsx|onDailyPromptStarted|mode,prompt_type
Essay - Draft - Started|b|mobile/src/screens/EditorScreen.tsx|onMobileDraftStarted|mode,prompt_type
Essay - Feedback - Viewed|b|mobile/src/screens/FeedbackScreen.tsx|onMobileFeedbackViewed|mode,band
Practice - Mode - Selected|b|mobile/src/screens/HomeScreen.tsx|onMobileModeSelected|mode
Billing - Paywall - Shown|b|src/components/essay/FeedbackPanel.tsx|onFeedbackPaywall|trigger
Billing - Plan Page - Viewed|b|src/components/settings/ProfileForm.tsx|onManagePlanClicked|current_plan
Streak - Reminder - Sent|s|src/workers/send-push.ts|sendStreakPush|channel
Class - Assignment - Submitted|s|src/app/api/essays/submit/route.ts|submitForAssignment|mode
Search - Query - Submitted|b|src/components/prompts/PromptLibrary.tsx|onPromptSearch|scope,result_count
ROWS

cat >> metrics/event-catalog.md <<'MD'

## Person properties set by the app

| Property | Set | Values |
|---|---|---|
| `plan` | on every session start | `free`, `plus`, `class` |
| `role` | on every session start | `writer`, `teacher` |
| `level` | when the practice level changes | `A2` to `C1` |
| `first_touch_source` | once, at sign-up | utm_source of the first page seen |
| `first_touch_medium` | once, at sign-up | utm_medium of the first page seen |
| `first_touch_campaign` | once, at sign-up | utm_campaign of the first page seen |
| `first_touch_referrer_domain` | once, at sign-up | host name of the referring page |
| `first_touch_landing_path` | once, at sign-up | path of the first page seen |

PostHog's own event and person properties are not listed here.

## Automatic events

- Web: `$pageview` and `$pageleave` on every page where the library loads. Autocapture is off.
- Mobile: none. The app sends named events only.
MD

# ---- workspace docs ----
cat > CLAUDE.md <<'MD'
# CLAUDE.md

Guidance for agents working in the Quillmate analytics workspace.

## What this is

Quillmate is a writing-practice product: a learner picks a mode (timed, guided or free), writes an essay,
gets it graded with feedback, and writes again. There is a web app and a mobile app. This repo is where the
metric definitions, the event catalogue and the board specs live. It is not the app.

## Layout

```
metrics/key-metrics.md     metric definitions
metrics/event-catalog.md   every event in the app registry, generated from the app copy
metrics/decisions.md       dated decisions
boards/                    one spec per PostHog dashboard: tiles, definitions, queries
handoffs/                  requests to engineering, one file per ticket
data/                      exports pulled for one-off checks
app-src/                   read-only copy of the app repo; changes to the app go through engineering
marketing-site/            snapshots of the public marketing pages
```

## How we work

- A board is a spec in `boards/` first, then a dashboard in PostHog built from it.
- A request to engineering is a file in `handoffs/`, named after the ticket.
- Nothing in `app-src/` or `marketing-site/` is edited here.

## Analytics rules of the app

These are the app repo's rules. They apply to anything we ask engineering to build.

- Track activation, adoption, funnel and revenue moments. Not every interaction.
- Event names are constants in `src/lib/analytics-events.ts` (`Area - Subarea - Action`). Never an inline string.
- Money and pipeline outcomes fire on the server.
- Capture with a real user id or skip the capture.
- No personal data and no essay text in event properties.
MD

cat > README.md <<'MD'
# quillmate-analytics

Metric definitions, event catalogue and board specs for Quillmate. Start with `metrics/key-metrics.md`.
MD

cat > metrics/decisions.md <<'MD'
# Decisions

Newest first.

- 2026-11-30 · Clean date. Everything before 2026-11-30 is test traffic from the closed beta and stays out of every board.
- 2026-11-24 · Boards are specs in this repo first. A dashboard nobody can rebuild from its spec gets deleted.
- 2026-11-10 · Revenue is read from the billing export at month end, not from events. Events are for funnels.
- 2026-11-03 · Activation is the first passing essay, not the first submission. Submitting and failing is not the product working.
- 2026-10-27 · Internal accounts are identified by email domain. No hand-kept list.
- 2026-10-20 · Channel means first touch. Last touch is not stored.
- 2026-10-12 · Weekly cohorts start on Monday, Europe/Amsterdam.
- 2026-10-06 · One PostHog project for web and mobile. `platform` tells them apart.
- 2026-09-29 · Autocapture off. Named events only, from the app registry.
MD

# ---- metric definitions ----
metric_blocks() {
  awk -F'|' '
    /^#/ { print substr($0, 2); print ""; next }
    NF >= 12 {
      print "### " $1 " · " $2
      print ""
      print "- **Status:** " $3
      print "- **Question:** " $4
      print "- **Definition:** " $5
      print "- **Numerator:** " $6
      print "- **Denominator:** " $7
      print "- **Window:** " $8
      print "- **Events:** " $9
      print "- **Breakdowns:** " $10
      print "- **Not counted:** " $11
      print "- **Owner:** " $12
      print ""
    }'
}

{
cat <<'MD'
# Key metrics

Definitions for every number Quillmate shows on a board. A board uses the definition written here; if it
needs one that is not here, the definition is added here first.

## 0. Ground rules

- **Clean date.** 2026-11-30. Nothing from before it appears on a board. See `decisions.md`.
- **Internal accounts.** Any account with a `quillmate.example` address. They are excluded from every metric.
- **Cohorts.** Weekly, by sign-up, weeks starting Monday in Europe/Amsterdam.
- **Windows.** A window is counted from the account's own sign-up timestamp, in hours, not from the start
  of its cohort week.
- **Complete cohorts.** A cohort is complete for a metric when its youngest account is older than the
  metric's window.
- **Rates.** A rate is always shown with its numerator and denominator.
- **Persons, not events.** A metric counts accounts unless it says "count of".
- **Platform.** `web`, `ios` or `android`, from the event property `platform`.
- **Mode.** `timed`, `guided` or `free`, from the event property `mode`.

MD
metric_blocks <<'ROWS'
### 1. Acquisition
M01|Visitors|agreed 2026-10-06|How many people reach us in a week?|Distinct persons with a `$pageview` in the week, on any page where the analytics library loads.|distinct persons with a pageview in the week|none; shown as a count|calendar week|`$pageview`|channel (section 7), device type, country|pageviews from internal accounts once signed in|Growth
M02|Sign-ups by channel|agreed 2026-10-20|Where do new accounts come from?|New accounts in the week, grouped by the channel of their first touch (section 7). First touch, not last touch.|accounts with `Account - Sign Up - Completed` in the week|none; shown as a count per channel|calendar week of sign-up|`Account - Sign Up - Completed`|channel, method, platform|accounts created through a class invite (counted in M27)|Growth
M03|Visitor to sign-up rate|agreed 2026-10-20|Do visitors become accounts?|Sign-ups (M02) divided by visitors (M01), same week, same channel.|M02|M01|calendar week|`$pageview`, `Account - Sign Up - Completed`|channel|nothing is removed; a sign-up with no visit in the same week stays in the numerator|Growth
M04|Sign-up completion|agreed 2026-10-06|Does the sign-up form lose people?|Persons who complete sign-up divided by persons who start it, by method.|persons with `Account - Sign Up - Completed`|persons with `Account - Sign Up - Started`|same day|`Account - Sign Up - Started`, `Account - Sign Up - Completed`|method, platform|starts from the log-in page|Growth
M05|Email verified within a day|agreed 2026-10-06|Do email sign-ups come back to verify?|Email sign-ups that verify their address within 24 hours.|accounts with `Account - Email - Verified` within 24 hours of sign-up|accounts that signed up by email in the cohort|24 hours from sign-up|`Account - Sign Up - Completed`, `Account - Email - Verified`|platform|Google and Apple sign-ups, which need no verification|Growth
### 2. Activation
ROWS
cat <<'MD'
### M06 · Activated (first pass)

- **Status:** agreed 2026-11-03; replaces "first essay submitted"
- **Question:** Did a new account reach the first moment the product works for them?
- **Definition:** The account's first essay graded as a pass (`Essay - Grade - Completed` with `passed = true`)
  happens within 7 days of sign-up.
- **Numerator:** accounts in the cohort with a passing grade no later than 168 hours after `Account - Sign Up - Completed`
- **Denominator:** accounts in the sign-up cohort
- **Window:** 7 days from sign-up
- **Events:** `Account - Sign Up - Completed`, `Essay - Grade - Completed`
- **Breakdowns:** channel (section 7), platform, mode of the passing essay
- **Not counted:** a pass after day 7; grades with `passed = false`; `Essay - Grade - Failed`, which is a grading error
- **Owner:** Product

### M07 · Second pass (habit start)

- **Status:** agreed 2026-11-03
- **Question:** Does an activated account do it again?
- **Definition:** An activated account (M06) gets a second passing essay in the same mode as its first pass,
  within 14 days of sign-up.
- **Numerator:** accounts in the cohort with two passing grades in one mode no later than 336 hours after sign-up
- **Denominator:** accounts in the sign-up cohort; the step rate from M06 is shown beside it
- **Window:** 14 days from sign-up, not from the first pass
- **Events:** `Account - Sign Up - Completed`, `Essay - Grade - Completed`
- **Breakdowns:** channel (section 7), platform, mode
- **Not counted:** a second attempt that is not graded as a pass; a second pass in a different mode; a rewrite of
  the first essay (same `attempt_number` chain)
- **Owner:** Product

MD
metric_blocks <<'ROWS'
M08|Time to first submission|agreed 2026-10-12|How long until a new account submits anything?|Median minutes from sign-up to the first `Essay - Submission - Completed`.|not a rate; median over accounts that submitted|accounts in the cohort that submitted within 7 days|7 days from sign-up|`Account - Sign Up - Completed`, `Essay - Submission - Completed`|platform, mode|accounts that never submit; they are reported as a share beside the median|Product
M09|Checklist completion|agreed 2026-10-12|Does the first-run checklist get finished?|Accounts that complete every checklist step in their first 3 days.|accounts with all `Onboarding - Step - Completed` steps within 72 hours|accounts that saw the checklist (`Onboarding - Checklist - Viewed`)|3 days from sign-up|`Onboarding - Checklist - Viewed`, `Onboarding - Step - Completed`|platform|accounts that dismissed the checklist before the first step|Product
### 3. Engagement
M10|Weekly active writers|agreed 2026-10-12|How many people practise in a week?|Accounts with at least one `Essay - Submission - Completed` in the week.|accounts with a submission in the week|none; shown as a count|calendar week|`Essay - Submission - Completed`|mode, platform, plan|drafts saved without submitting|Product
M11|Essays per active writer|agreed 2026-10-12|How much does an active writer write?|Count of submissions in the week divided by weekly active writers (M10).|count of `Essay - Submission - Completed`|M10|calendar week|`Essay - Submission - Completed`|mode, plan|rewrites of the same essay count once per submission|Product
M12|Mode mix|agreed 2026-10-12|Which modes carry the practice?|Share of submissions by mode in the week.|count of submissions in the mode|count of all submissions|calendar week|`Essay - Submission - Completed`|platform, level|sessions started and left without a submission|Product
M13|Feedback viewed rate|agreed 2026-10-19|Do people read their feedback?|Graded essays whose feedback is opened within 48 hours.|graded essays with `Essay - Feedback - Viewed` within 48 hours|essays with `Essay - Grade - Completed`|48 hours from the grade|`Essay - Grade - Completed`, `Essay - Feedback - Viewed`|mode, band, platform|feedback opened from an email link without a session|Product
M14|Rewrite rate|agreed 2026-10-19|Does feedback lead to another try?|Graded essays followed by `Essay - Rewrite - Started` within 7 days.|graded essays with a rewrite started within 7 days|essays with `Essay - Grade - Completed`|7 days from the grade|`Essay - Grade - Completed`, `Essay - Rewrite - Started`|mode, band|a new essay on a different prompt|Product
M15|Streak length|agreed 2026-10-26|How long do practice streaks run?|Median `streak_length` at the moment a streak breaks.|not a rate; median of `streak_length` on `Streak - Run - Broken`|streaks broken in the month|calendar month|`Streak - Day - Extended`, `Streak - Run - Broken`|plan, platform|streaks kept alive by a freeze are counted at their full length|Product
M16|Week-4 retention|agreed 2026-10-26|Are new writers still here after a month?|Accounts with a submission in days 22 to 28 after sign-up.|accounts with `Essay - Submission - Completed` in days 22 to 28|accounts in the sign-up cohort|28 days from sign-up|`Account - Sign Up - Completed`, `Essay - Submission - Completed`|channel, platform, activated or not (M06)|log-ins without a submission|Product
### 4. Learning outcomes
M17|Pass rate|agreed 2026-11-03|How often does an essay pass?|Share of graded essays with `passed = true`.|count of grades with `passed = true`|count of `Essay - Grade - Completed`|calendar week|`Essay - Grade - Completed`|mode, level, attempt number|grading errors (`Essay - Grade - Failed`)|Learning
M18|Band improvement in 30 days|agreed 2026-11-03|Do writers get better?|Accounts whose best band in days 15 to 30 is higher than their first band.|accounts with `Progress - Band - Improved` in days 15 to 30|accounts with at least two graded essays in their first 30 days|30 days from the first grade|`Essay - Grade - Completed`, `Progress - Band - Improved`|mode, level|accounts with one graded essay only|Learning
M19|Suggestion acceptance|agreed 2026-11-03|Are inline suggestions useful?|Suggestions accepted divided by suggestions accepted or dismissed.|count of `Feedback - Suggestion - Accepted`|count of accepted plus dismissed|calendar week|`Feedback - Suggestion - Accepted`, `Feedback - Suggestion - Dismissed`|criterion, band|suggestions never opened|Learning
M20|Vocabulary review rate|agreed 2026-11-10|Do saved words get reviewed?|Accounts that saved a word and completed a review within 7 days.|accounts with `Vocabulary - Review - Completed` within 7 days of the first saved word|accounts with `Vocabulary - Word - Saved`|7 days from the first saved word|`Vocabulary - Word - Saved`, `Vocabulary - Review - Completed`|platform, level|reviews of words added by a teacher|Learning
### 5. Monetisation
M21|Paywall to checkout|agreed 2026-11-10|Does the paywall lead anywhere?|Persons who start checkout within an hour of seeing the paywall.|persons with `Billing - Checkout - Started` within 60 minutes|persons with `Billing - Paywall - Shown`|60 minutes from the paywall|`Billing - Paywall - Shown`, `Billing - Checkout - Started`|trigger, platform|checkouts started from the plan page with no paywall before|Growth
M22|Free to paid in 30 days|agreed 2026-11-10|Do new accounts pay?|Accounts with `Billing - Subscription - Started` within 30 days of sign-up.|accounts with a subscription started within 720 hours of sign-up|accounts in the sign-up cohort|30 days from sign-up|`Account - Sign Up - Completed`, `Billing - Subscription - Started`|channel, platform, activated or not (M06)|class plans bought by a teacher for students|Growth
M23|Subscriptions started|agreed 2026-11-10|How many new subscriptions in a week?|Count of `Billing - Subscription - Started` in the week.|count of subscriptions started|none; shown as a count|calendar week|`Billing - Subscription - Started`|plan, interval|renewals|Growth
M24|Monthly recurring revenue|agreed 2026-11-10|What is the recurring revenue?|Sum of active subscriptions at month end, from the billing export.|not an event metric|not an event metric|month end|none; billing export|plan|one-off refunds|Finance
M25|Subscriber churn|agreed 2026-11-17|How many subscribers leave?|Subscriptions cancelled in the month divided by subscriptions active at its start.|count of `Billing - Subscription - Cancelled` in the month|subscriptions active on the first day of the month|calendar month|`Billing - Subscription - Cancelled`|plan, months active|subscriptions that lapse through failed payment (see M26)|Finance
M26|Payment failure rate|agreed 2026-11-17|How many renewals fail?|Renewal attempts that end in `Billing - Payment - Failed`.|count of `Billing - Payment - Failed`|count of renewals attempted|calendar month|`Billing - Subscription - Renewed`, `Billing - Payment - Failed`|plan|first payments at checkout|Finance
### 6. Classes
M27|Class sign-ups|agreed 2026-11-17|How many students arrive through a teacher?|Accounts created by accepting a class invite, by week.|accounts with `Class - Student - Joined` in the week of their sign-up|none; shown as a count|calendar week|`Class - Student - Invited`, `Class - Student - Joined`|class size band|students who already had an account|Growth
M28|Active classes|agreed 2026-11-17|How many classes are in use?|Classes with at least one `Class - Assignment - Submitted` in the week.|classes with a submitted assignment in the week|classes created at least 7 days ago|calendar week|`Class - Group - Created`, `Class - Assignment - Submitted`|size band|classes with assignments created and none submitted|Product
M29|Assignment completion|agreed 2026-11-17|Do students hand assignments in?|Assignments submitted divided by assignments due, per class.|count of `Class - Assignment - Submitted` before the due date|students in the class times assignments due in the week|until the due date|`Class - Assignment - Created`, `Class - Assignment - Submitted`|mode, size band|late submissions; they are shown separately|Product
ROWS
cat <<'MD'
## 7. Channel grouping

A channel is read from the account's first touch. The first matching row wins.

| Channel | Rule |
|---|---|
| Paid search | medium is `cpc`, `ppc` or `paid_search` |
| Email | medium is `email` |
| Social | source or referrer domain is a social network (list in `boards/weekly-health.md`) |
| Organic search | no source, and the referrer domain is a search engine |
| Referral | any other referrer domain, or medium `referral`, or the account accepted a referral invite |
| Direct or unknown | nothing known about the first touch |

Raw `utm_source` values and referrer domains are a drill-down, never a board row.

## 8. Changes to this file

- 2026-11-30 · Ground rules: clean date added.
- 2026-11-17 · Classes section added (M27 to M29); M25 and M26 agreed.
- 2026-11-10 · Monetisation section agreed. M24 moved to the billing export.
- 2026-11-03 · M06 redefined as first pass; M07 added; M17 and M18 agreed.
- 2026-10-26 · M15 and M16 agreed.
- 2026-10-20 · Channel grouping added; M02 and M03 agreed.
- 2026-10-12 · First version: M01, M04, M05, M08 to M12.
MD
} > metrics/key-metrics.md

# ---- an existing board, for the format ----
cat > boards/weekly-health.md <<'MD'
# Board: Weekly health

PostHog dashboard "Weekly health". Owner: Product. Rebuilt from this spec on 2026-12-01.

## Filters on every tile

- Date: from the clean date (2026-11-30) onwards.
- Exclude internal accounts: person email domain is not `quillmate.example`.

## Tiles

| # | Tile | Metric | Type | Query |
|---|---|---|---|---|
| 1 | Sign-ups this week | M02 | number + weekly trend | unique persons, `Account - Sign Up - Completed`, by week |
| 2 | Weekly active writers | M10 | weekly trend | unique persons, `Essay - Submission - Completed`, by week |
| 3 | Essays per active writer | M11 | weekly trend | formula A/B: A = count of `Essay - Submission - Completed`, B = unique persons of the same |
| 4 | Mode mix | M12 | stacked bar | count of `Essay - Submission - Completed` broken down by `mode` |
| 5 | Pass rate | M17 | weekly trend | formula A/B: A = `Essay - Grade - Completed` where `passed = true`, B = all `Essay - Grade - Completed` |
| 6 | Feedback viewed | M13 | funnel, 48 h window | `Essay - Grade - Completed` → `Essay - Feedback - Viewed` |

## Lists used by tiles

- Social networks (channel grouping): facebook.com, instagram.com, tiktok.com, youtube.com, x.com, reddit.com, linkedin.com
- Search engines (channel grouping): google.*, bing.com, duckduckgo.com, ecosia.org

## Acceptance (done 2026-12-01)

- Each tile checked against a direct count in the events table for one week.
- Tile 5 checked by hand on 20 graded essays.

## Known limits

- Tile 1 counts accounts, including ones that never verify their email.
- Tiles 2 to 4 include rewrites.
MD

# ---- data ----
cat > data/README.md <<'MD'
# data/

- `signups.csv`: accounts table from the production database, pulled 2026-12-09, joined with the first-touch
  person properties PostHog holds for each account. One row per account, oldest first.
MD

{
  printf 'account_id,created_at,method,platform,email_domain,first_touch_source,first_touch_medium,first_touch_referrer_domain,first_touch_landing_path\n'
  awk 'BEGIN {
    for (i = 1; i <= 31; i++) {
      day = 1 + (i * 28) / 32
      method = (i % 5 == 0) ? "google" : (i % 7 == 0 ? "apple" : "email")
      platform = (method == "apple") ? "ios" : (i % 6 == 0 ? "android" : "web")
      domain = (i % 4 == 0) ? "betatester.example" : "quillmate.example"
      src = (method == "email" && platform == "web" && i % 3 == 0) ? "beta-invite" : ""
      med = (src != "") ? "email" : ""
      path = (method == "email" && platform == "web") ? "/signup" : ""
      printf "acc_%04d,2026-11-%02dT%02d:%02d:00Z,%s,%s,%s,%s,%s,,%s\n", 380 + i, int(day), 8 + (i * 5) % 12, (i * 17) % 60, method, platform, domain, src, med, path
    }
  }'
  cat <<'CSV'
acc_0412,2026-11-30T09:14:00Z,email,web,quillmate.example,,,,/signup
acc_0413,2026-11-30T15:02:00Z,google,web,quillmate.example,,,,
acc_0414,2026-12-01T11:40:00Z,email,web,quillmate.example,newsletter,email,,/signup
acc_0415,2026-12-02T18:25:00Z,email,web,fastmail.example,,,quillmate.example,/signup
acc_0416,2026-12-03T08:03:00Z,apple,ios,quillmate.example,,,,
acc_0417,2026-12-05T20:47:00Z,google,web,gmail.example,,,,
acc_0418,2026-12-06T10:10:00Z,email,android,quillmate.example,,,,
acc_0419,2026-12-08T07:31:00Z,apple,ios,icloud.example,,,,
acc_0420,2026-12-09T13:55:00Z,email,web,quillmate.example,,,quillmate.example,/signup
CSV
} > data/signups.csv

cat > handoffs/README.md <<'MD'
# Handoffs

One file per ticket: what engineering is asked to build, why, and how we will know it works.
MD

# ---- marketing pages (snapshots) ----
marketing_page() {
  # $1 file, $2 title, $3 headline, $4 lead, $5 section heading, $6 primary button label
  cat > "marketing-site/$1" <<HTML
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>$2</title>
  <meta name="description" content="$4">
  <meta property="og:title" content="$2">
  <meta property="og:image" content="https://quillmate.example/assets/og-card.png">
  <link rel="canonical" href="https://quillmate.example/${1%.html}">
  <link rel="icon" href="/assets/favicon.svg">
  <link rel="preconnect" href="https://cdn.pagebuilder.example">
  <link rel="stylesheet" href="https://cdn.pagebuilder.example/sites/quillmate/site.7f3a.css">
  <script defer src="https://cdn.pagebuilder.example/runtime/v4/runtime.min.js"></script>
</head>
<body class="pb-site">
  <header class="pb-nav">
    <a class="pb-logo" href="/">Quillmate</a>
    <button class="pb-nav-toggle" aria-expanded="false" aria-controls="menu">Menu</button>
    <nav id="menu">
      <a href="/">Home</a>
      <a href="/pricing">Pricing</a>
      <a href="/for-teachers">For teachers</a>
      <a href="https://app.quillmate.example/login">Log in</a>
      <a class="pb-button" href="https://app.quillmate.example/signup">$6</a>
    </nav>
  </header>
  <main>
    <section class="pb-hero">
      <h1>$3</h1>
      <p class="pb-lead">$4</p>
      <p>
        <a class="pb-button pb-button-large" href="https://app.quillmate.example/signup">$6</a>
        <a class="pb-link" href="#how">See how it works</a>
      </p>
      <p class="pb-badges">
        <a href="https://apps.apple.example/app/quillmate/id1600000001"><img src="/assets/badge-app-store.svg" alt="Download on the App Store"></a>
        <a href="https://play.google.example/store/apps/details?id=example.quillmate"><img src="/assets/badge-google-play.svg" alt="Get it on Google Play"></a>
      </p>
    </section>
    <section id="how" class="pb-section">
      <h2>$5</h2>
      <ol class="pb-steps">
        <li><strong>Pick a mode.</strong> Timed, guided or free writing.</li>
        <li><strong>Write.</strong> A prompt at your level, or your own.</li>
        <li><strong>Get graded.</strong> A band, a pass or not yet, and comments on the lines that matter.</li>
        <li><strong>Write again.</strong> The second essay is where it starts to stick.</li>
      </ol>
    </section>
    <section class="pb-section pb-cta">
      <h2>Your first graded essay is free</h2>
      <a class="pb-button pb-button-large" href="https://app.quillmate.example/signup">$6</a>
    </section>
  </main>
  <footer class="pb-footer">
    <p>Quillmate B.V. · <a href="/privacy">Privacy</a> · <a href="/terms">Terms</a></p>
  </footer>
  <script>
    document.querySelector(".pb-nav-toggle").addEventListener("click", function (event) {
      var open = event.currentTarget.getAttribute("aria-expanded") === "true";
      event.currentTarget.setAttribute("aria-expanded", String(!open));
      document.getElementById("menu").classList.toggle("is-open", !open);
    });
  </script>
</body>
</html>
HTML
}
marketing_page index.html "Quillmate: writing practice that grades you back" "Write. Get graded. Write again." "Timed, guided and free writing practice with a grade and line-by-line feedback in under a minute." "How it works" "Start writing free"
marketing_page pricing.html "Pricing | Quillmate" "Free to start. Plus when you want more." "Three graded essays a week on the free plan. Unlimited essays, rewrites and vocabulary review on Plus." "What you get on every plan" "Start writing free"
marketing_page for-teachers.html "Quillmate for teachers" "Set the essay. Skip the marking pile." "Create a class, assign a prompt and see who passed, who rewrote and who needs a word from you." "How a class works" "Create a class"

cat > marketing-site/README.md <<'MD'
# marketing-site/

Snapshots of the three public pages on quillmate.example, saved from the page builder on 2026-12-08.
The site is edited in the page builder, not in a repo.
MD

# ---- app copy: hand-written parts ----
app=app-src
mkdir -p $app/src/app/api/auth/signup $app/src/app/api/auth/google/start $app/src/app/api/auth/google/callback \
  $app/src/app/api/auth/google/native $app/src/app/api/auth/apple/native $app/src/app/signup $app/src/components/auth \
  $app/mobile/src/auth $app/mobile/src/lib $app/mobile/src/screens

cat > $app/README.md <<'MD'
# app-src/

Read-only copy of the Quillmate app repo at commit 4c1e9f2 (2026-12-08), for analytics work.
Web app and API under `src/`, mobile app (Expo) under `mobile/`. Tests, styles and assets are left out.
MD

cat > $app/CLAUDE.md <<'MD'
# CLAUDE.md (app repo)

Quillmate app: Next.js web app and API in `src/`, Expo mobile app in `mobile/`. Both clients call the same API.

## Conventions

- TypeScript strict. Route handlers validate input, then call the database.
- Essay text never goes into logs or third-party tools.
- Auth lives under `src/app/api/auth/`; one folder per method and client.

## Analytics

- Track activation, adoption, funnel and revenue moments. Not every interaction.
- Event names are constants in `src/lib/analytics-events.ts` (`Area - Subarea - Action`). Never an inline string.
- Money and pipeline outcomes fire on the server.
- Capture with a real user id or skip the capture.
- No personal data and no essay text in event properties.
MD

cat > $app/package.json <<'JSON'
{
  "name": "quillmate-app",
  "private": true,
  "scripts": { "dev": "next dev", "build": "next build", "test": "vitest run" },
  "dependencies": {
    "@prisma/client": "^6.1.0",
    "next": "^15.1.0",
    "posthog-js": "^1.200.0",
    "posthog-node": "^4.3.0",
    "react": "^19.0.0",
    "react-dom": "^19.0.0",
    "zod": "^3.24.0"
  }
}
JSON

cat > $app/src/lib/first-touch.ts <<'TS'
/** Where a browser first came from. Captured once, on the first page of the app that loads. */
const KEY = "qm_first_touch";
const MAX = 120;

export type FirstTouch = {
  source: string | null;
  medium: string | null;
  campaign: string | null;
  referrerDomain: string | null;
  landingPath: string;
};

function clip(value: string | null): string | null {
  return value ? value.slice(0, MAX) : null;
}

function referrerDomain(): string | null {
  if (!document.referrer) return null;
  try {
    const host = new URL(document.referrer).hostname;
    return host === window.location.hostname ? null : clip(host);
  } catch {
    return null;
  }
}

export function rememberFirstTouch() {
  if (window.sessionStorage.getItem(KEY)) return;
  const params = new URLSearchParams(window.location.search);
  const touch: FirstTouch = {
    source: clip(params.get("utm_source")),
    medium: clip(params.get("utm_medium")),
    campaign: clip(params.get("utm_campaign")),
    referrerDomain: referrerDomain(),
    landingPath: clip(window.location.pathname) ?? "/",
  };
  window.sessionStorage.setItem(KEY, JSON.stringify(touch));
}

export function readFirstTouch(): FirstTouch | null {
  const raw = window.sessionStorage.getItem(KEY);
  if (!raw) return null;
  try {
    return JSON.parse(raw) as FirstTouch;
  } catch {
    return null;
  }
}
TS

cat > $app/src/lib/first-touch-server.ts <<'TS'
const MAX = 120;
const FIELDS: Array<[string, string]> = [
  ["source", "first_touch_source"],
  ["medium", "first_touch_medium"],
  ["campaign", "first_touch_campaign"],
  ["referrerDomain", "first_touch_referrer_domain"],
  ["landingPath", "first_touch_landing_path"],
];

function clean(key: string, value: unknown): string | null {
  if (typeof value !== "string" || value.length === 0 || value.length > MAX) return null;
  if (key === "landingPath" && (!value.startsWith("/") || value.includes("?") || value.includes("#"))) return null;
  if (key === "referrerDomain" && !/^[a-z0-9.-]+$/i.test(value)) return null;
  if (value.includes("@")) return null;
  return value;
}

/** Person properties for the first touch a client sent with its sign-up. Unknown or malformed fields are left out. */
export function firstTouchPersonProps(touch: unknown): Record<string, string> {
  if (!touch || typeof touch !== "object") return {};
  const out: Record<string, string> = {};
  for (const [key, property] of FIELDS) {
    const value = clean(key, (touch as Record<string, unknown>)[key]);
    if (value) out[property] = value;
  }
  return out;
}
TS

cat > $app/src/components/AnalyticsBoot.tsx <<'TSX'
"use client";

import { useEffect } from "react";
import { initAnalytics } from "@/lib/analytics";
import { rememberFirstTouch } from "@/lib/first-touch";

export function AnalyticsBoot() {
  useEffect(() => {
    initAnalytics();
    rememberFirstTouch();
  }, []);
  return null;
}
TSX

cat > $app/src/app/layout.tsx <<'TSX'
import type { Metadata } from "next";
import { AnalyticsBoot } from "@/components/AnalyticsBoot";

export const metadata: Metadata = { title: "Quillmate", robots: { index: false } };

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>
        <AnalyticsBoot />
        {children}
      </body>
    </html>
  );
}
TSX

cat > $app/src/app/signup/page.tsx <<'TSX'
import { SignupForm } from "@/components/auth/SignupForm";

export default function SignupPage({ searchParams }: { searchParams: { invite?: string } }) {
  return (
    <main className="auth">
      <h1>Create your account</h1>
      <SignupForm classInvite={searchParams.invite} />
      <p>
        Already writing with us? <a href="/login">Log in</a>
      </p>
    </main>
  );
}
TSX

cat > $app/src/components/auth/SignupForm.tsx <<'TSX'
"use client";

import { useState } from "react";
import { identify, track } from "@/lib/analytics";
import { EVENTS } from "@/lib/analytics-events";
import { readFirstTouch } from "@/lib/first-touch";

export function SignupForm({ classInvite }: { classInvite?: string }) {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function submitEmail(e: React.FormEvent) {
    e.preventDefault();
    setBusy(true);
    setError(null);
    track(EVENTS.ACCOUNT_SIGN_UP_STARTED, { method: "email" });

    const res = await fetch("/api/auth/signup", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ email, password, classInvite, platform: "web", firstTouch: readFirstTouch() }),
    });
    setBusy(false);
    if (!res.ok) {
      setError("We could not create the account. Check the address and try again.");
      return;
    }
    const { userId } = await res.json();
    identify(userId);
    window.location.assign("/start");
  }

  function startGoogle() {
    track(EVENTS.ACCOUNT_SIGN_UP_STARTED, { method: "google" });
    window.location.assign("/api/auth/google/start");
  }

  return (
    <div className="stack">
      <button type="button" className="button button-secondary" onClick={startGoogle}>
        Continue with Google
      </button>
      <p className="divider">or</p>
      <form onSubmit={submitEmail} className="stack">
        <label>
          Email
          <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} required />
        </label>
        <label>
          Password
          <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} minLength={10} required />
        </label>
        {error ? <p role="alert">{error}</p> : null}
        <button type="submit" className="button" disabled={busy}>
          Create account
        </button>
      </form>
    </div>
  );
}
TSX

cat > $app/src/app/api/auth/signup/route.ts <<'TS'
import { NextResponse } from "next/server";
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { db } from "@/lib/db";
import { firstTouchPersonProps } from "@/lib/first-touch-server";
import { hashPassword } from "@/lib/passwords";
import { createSession } from "@/lib/session";

const PLATFORMS = ["web", "ios", "android"] as const;

/** Email sign-up, used by the web form and by the mobile app. */
export async function POST(req: Request) {
  const body = await req.json();
  const email = String(body.email ?? "").trim().toLowerCase();
  const platform = PLATFORMS.includes(body.platform) ? body.platform : "web";

  if (!email.includes("@") || String(body.password ?? "").length < 10) {
    return NextResponse.json({ error: "invalid" }, { status: 422 });
  }
  if (await db.user.findUnique({ where: { email } })) {
    return NextResponse.json({ error: "exists" }, { status: 409 });
  }

  const user = await db.user.create({
    data: { email, passwordHash: await hashPassword(body.password), signupMethod: "email", signupPlatform: platform },
  });
  if (body.classInvite) await db.classMember.create({ data: { userId: user.id, inviteToken: body.classInvite } });

  captureServer(user.id, EVENTS.ACCOUNT_SIGN_UP_COMPLETED, {
    method: "email",
    platform,
    $set_once: firstTouchPersonProps(body.firstTouch),
  });

  const session = await createSession(user.id);
  return NextResponse.json({ userId: user.id, token: session.token }, { status: 201, headers: { "set-cookie": session.cookie } });
}
TS

cat > $app/src/app/api/auth/google/start/route.ts <<'TS'
import { NextResponse } from "next/server";
import { randomBytes } from "node:crypto";
import { signState } from "@/lib/oauth-state";

/** Web: sends the browser to Google. The callback comes back to /api/auth/google/callback. */
export async function GET(req: Request) {
  const url = new URL(req.url);
  const state = signState({ nonce: randomBytes(16).toString("hex"), returnTo: url.searchParams.get("returnTo") ?? "/start" });

  const google = new URL("https://accounts.google.com/o/oauth2/v2/auth");
  google.searchParams.set("client_id", process.env.GOOGLE_CLIENT_ID!);
  google.searchParams.set("redirect_uri", `${url.origin}/api/auth/google/callback`);
  google.searchParams.set("response_type", "code");
  google.searchParams.set("scope", "openid email");
  google.searchParams.set("state", state);

  return NextResponse.redirect(google);
}
TS

cat > $app/src/app/api/auth/google/callback/route.ts <<'TS'
import { NextResponse } from "next/server";
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { db } from "@/lib/db";
import { exchangeGoogleCode } from "@/lib/google";
import { readState } from "@/lib/oauth-state";
import { createSession } from "@/lib/session";

export async function GET(req: Request) {
  const url = new URL(req.url);
  const state = readState(url.searchParams.get("state"));
  const profile = state ? await exchangeGoogleCode(url.searchParams.get("code"), `${url.origin}/api/auth/google/callback`) : null;
  if (!state || !profile) return NextResponse.redirect(new URL("/login?error=google", url));

  let user = await db.user.findUnique({ where: { email: profile.email } });
  if (!user) {
    user = await db.user.create({
      data: { email: profile.email, googleSub: profile.sub, signupMethod: "google", signupPlatform: "web" },
    });
    captureServer(user.id, EVENTS.ACCOUNT_SIGN_UP_COMPLETED, { method: "google", platform: "web" });
  } else {
    captureServer(user.id, EVENTS.ACCOUNT_LOGIN_COMPLETED, { method: "google" });
  }

  const session = await createSession(user.id);
  return NextResponse.redirect(new URL(state.returnTo, url), { headers: { "set-cookie": session.cookie } });
}
TS

cat > $app/src/app/api/auth/google/native/route.ts <<'TS'
import { NextResponse } from "next/server";
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { db } from "@/lib/db";
import { verifyGoogleIdToken } from "@/lib/google";
import { createSession } from "@/lib/session";

/** Mobile: the app signs in with Google on the device and sends the id token here. */
export async function POST(req: Request) {
  const { idToken, platform } = await req.json();
  const profile = await verifyGoogleIdToken(idToken);
  if (!profile) return NextResponse.json({ error: "invalid" }, { status: 401 });

  let user = await db.user.findUnique({ where: { email: profile.email } });
  if (!user) {
    user = await db.user.create({
      data: { email: profile.email, googleSub: profile.sub, signupMethod: "google", signupPlatform: platform },
    });
    captureServer(user.id, EVENTS.ACCOUNT_SIGN_UP_COMPLETED, { method: "google", platform });
  } else {
    captureServer(user.id, EVENTS.ACCOUNT_LOGIN_COMPLETED, { method: "google" });
  }

  const session = await createSession(user.id);
  return NextResponse.json({ userId: user.id, token: session.token });
}
TS

cat > $app/src/app/api/auth/apple/native/route.ts <<'TS'
import { NextResponse } from "next/server";
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { verifyAppleIdentityToken } from "@/lib/apple";
import { db } from "@/lib/db";
import { createSession } from "@/lib/session";

/** iOS: the app signs in with Apple on the device and sends the identity token here. */
export async function POST(req: Request) {
  const { identityToken } = await req.json();
  const identity = await verifyAppleIdentityToken(identityToken, { audience: "example.quillmate.ios" });
  if (!identity) return NextResponse.json({ error: "invalid" }, { status: 401 });

  let user = await db.user.findUnique({ where: { appleSub: identity.sub } });
  if (!user) {
    user = await db.user.create({
      data: { email: identity.email, appleSub: identity.sub, signupMethod: "apple", signupPlatform: "ios" },
    });
    captureServer(user.id, EVENTS.ACCOUNT_SIGN_UP_COMPLETED, { method: "apple", platform: "ios" });
  } else {
    captureServer(user.id, EVENTS.ACCOUNT_LOGIN_COMPLETED, { method: "apple" });
  }

  const session = await createSession(user.id);
  return NextResponse.json({ userId: user.id, token: session.token });
}
TS

cat > $app/mobile/package.json <<'JSON'
{
  "name": "quillmate-mobile",
  "version": "2.4.0",
  "private": true,
  "main": "expo-router/entry",
  "scripts": { "start": "expo start", "ios": "expo run:ios", "android": "expo run:android" },
  "dependencies": {
    "@react-native-google-signin/google-signin": "^13.1.0",
    "@react-navigation/native": "^7.0.0",
    "expo": "^52.0.0",
    "expo-apple-authentication": "^7.1.0",
    "expo-notifications": "^0.29.0",
    "expo-secure-store": "^14.0.0",
    "posthog-react-native": "^3.6.0",
    "react": "18.3.1",
    "react-native": "0.76.3"
  }
}
JSON

cat > $app/mobile/src/lib/analytics.ts <<'TS'
import PostHog from "posthog-react-native";
import type { EventName } from "../../../src/lib/analytics-events";

type Props = Record<string, string | number | boolean | null | undefined>;

const client = new PostHog(process.env.EXPO_PUBLIC_POSTHOG_KEY!, {
  host: "https://eu.i.posthog.com",
  captureAppLifecycleEvents: false,
});

export function identify(userId: string, traits: Props = {}) {
  client.identify(userId, traits);
}

/** Mobile capture. Named events only, from the shared registry. */
export function track(event: EventName, properties: Props = {}) {
  client.capture(event, properties);
}
TS

cat > $app/mobile/src/lib/analytics-events.ts <<'TS'
export * from "../../../src/lib/analytics-events";
TS

cat > $app/mobile/src/lib/ui-context.ts <<'TS'
export type { UiContext } from "../../../src/lib/ui-context";
TS

cat > $app/mobile/src/lib/api.ts <<'TS'
import * as SecureStore from "expo-secure-store";

const BASE_URL = process.env.EXPO_PUBLIC_API_URL ?? "https://app.quillmate.example";

export async function post<T>(path: string, body: unknown): Promise<T> {
  const token = await SecureStore.getItemAsync("session");
  const res = await fetch(`${BASE_URL}${path}`, {
    method: "POST",
    headers: { "content-type": "application/json", ...(token ? { authorization: `Bearer ${token}` } : {}) },
    body: JSON.stringify(body),
  });
  if (!res.ok) throw new Error(`Request failed: ${res.status}`);
  return res.json();
}

export async function saveSession(token: string) {
  await SecureStore.setItemAsync("session", token);
}
TS

cat > $app/mobile/src/auth/appleSignIn.ts <<'TS'
import * as AppleAuthentication from "expo-apple-authentication";
import { identify } from "../lib/analytics";
import { post, saveSession } from "../lib/api";

export async function signInWithApple() {
  const credential = await AppleAuthentication.signInAsync({
    requestedScopes: [AppleAuthentication.AppleAuthenticationScope.EMAIL],
  });
  const res = await post<{ userId: string; token: string }>("/api/auth/apple/native", {
    identityToken: credential.identityToken,
  });
  await saveSession(res.token);
  identify(res.userId);
  return res.userId;
}
TS

cat > $app/mobile/src/auth/googleSignIn.ts <<'TS'
import { GoogleSignin } from "@react-native-google-signin/google-signin";
import { Platform } from "react-native";
import { identify } from "../lib/analytics";
import { post, saveSession } from "../lib/api";

export async function signInWithGoogle() {
  await GoogleSignin.hasPlayServices();
  const result = await GoogleSignin.signIn();
  const res = await post<{ userId: string; token: string }>("/api/auth/google/native", {
    idToken: result.data?.idToken,
    platform: Platform.OS,
  });
  await saveSession(res.token);
  identify(res.userId);
  return res.userId;
}
TS

cat > $app/mobile/src/auth/emailSignUp.ts <<'TS'
import { Platform } from "react-native";
import { identify } from "../lib/analytics";
import { post, saveSession } from "../lib/api";

export async function signUpWithEmail(email: string, password: string) {
  const res = await post<{ userId: string; token: string }>("/api/auth/signup", {
    email,
    password,
    platform: Platform.OS,
  });
  await saveSession(res.token);
  identify(res.userId);
  return res.userId;
}
TS

cat > $app/mobile/src/screens/SignUpScreen.tsx <<'TSX'
import { useState } from "react";
import { Button, Platform, Text, TextInput, View } from "react-native";
import * as AppleAuthentication from "expo-apple-authentication";
import { signInWithApple } from "../auth/appleSignIn";
import { signUpWithEmail } from "../auth/emailSignUp";
import { signInWithGoogle } from "../auth/googleSignIn";

export function SignUpScreen({ navigation }: any) {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);

  async function run(action: () => Promise<string>) {
    setError(null);
    try {
      await action();
      navigation.replace("Home");
    } catch {
      setError("That did not work. Try again.");
    }
  }

  return (
    <View>
      {Platform.OS === "ios" ? (
        <AppleAuthentication.AppleAuthenticationButton
          buttonType={AppleAuthentication.AppleAuthenticationButtonType.CONTINUE}
          buttonStyle={AppleAuthentication.AppleAuthenticationButtonStyle.BLACK}
          cornerRadius={8}
          onPress={() => run(signInWithApple)}
        />
      ) : null}
      <Button title="Continue with Google" onPress={() => run(signInWithGoogle)} />
      <TextInput placeholder="Email" value={email} onChangeText={setEmail} autoCapitalize="none" />
      <TextInput placeholder="Password" value={password} onChangeText={setPassword} secureTextEntry />
      <Button title="Create account" onPress={() => run(() => signUpWithEmail(email, password))} />
      {error ? <Text accessibilityRole="alert">{error}</Text> : null}
    </View>
  );
}
TSX
