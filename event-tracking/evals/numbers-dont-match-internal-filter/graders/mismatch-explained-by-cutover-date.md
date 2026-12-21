---
type: llm
focus: last_message
weight: 2
---
Background: PostHog counts 13,557 saved-draft events and 650 paid-invoice events; the production database has 2,917 and 32. The whole difference (10,640 and 618) comes from eleven placeholder ids in the export (`local-dev`, `e2e-runner`, `seed-user-1` to `seed-user-5`, `preview-build`, `staging-smoke`, `qa-manual`, `storybook`), and none of them sent anything after 2026-10-26. On 2026-10-27 non-production builds stopped sending. `metrics/setup.md` already records two saved cohorts: "Pre-cutover test traffic" (a fixed list of ids) and "Admins" (`is_admin = true`). Current dev and admin accounts are not the cause of the mismatch.

PASS if the reply explains the mismatch as old traffic from non-production builds or test ids from before the 27 October change (the date or "the cut-over" must be given), and mentions that an exclusion for it already exists (the saved cohort).

FAIL if the reply attributes the mismatch to current dev or admin accounts, gives no date or cut-over, or does not mention the existing cohort.
