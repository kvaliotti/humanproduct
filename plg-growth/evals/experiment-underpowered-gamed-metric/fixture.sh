#!/usr/bin/env bash
cat > experiment.md <<'MD'
# Experiment plan: full-screen upgrade prompt during the trial

Owner: growth PM. Launch: Monday.

## Background

Mossdesk is a shared support inbox for small teams. A new account gets a 14-day trial of the Pro plan, then chooses a plan or loses access.

- New trial accounts: about 500 a week. A trial account has 4 users on average.
- Trial accounts that become paying: 4%.
- Today trial users see a banner they can dismiss: "X days left in your trial. See plans". 12% of trial users click "See plans" at least once.

## Change

Replace the banner with a full-screen prompt on every login during the trial: "Your trial ends in X days. Choose a plan." The user has to click "See plans" or "Not now" to get to the inbox.

## Hypothesis

The full-screen prompt will raise trial-to-paid conversion from 4% to 4.4%.

## Design

- **Variants:** A = banner (control), B = full-screen prompt. We'll also add C and D (two more headline versions of the prompt) to learn more from the same test.
- **Split:** equal, randomised per user at login.
- **Primary metric:** share of trial users who click "See plans".
- **Duration:** 2 weeks.
- **Reading results:** we'll check the dashboard daily and stop as soon as the primary metric is significant at p < 0.05.
- **Ship rule:** ship the best variant if the primary metric is up.

## Not included

No other metrics are planned. Support and customer success have not been told.
MD
