#!/usr/bin/env bash
# Fretwise twelve weeks after a soft launch (shared generator, "live" stage), plus the weekly
# numbers, the note on the new first-session flow, and the test plan written in the seeded turn 1.
set -euo pipefail
bash "$(dirname "$0")/../fixture-fretwise.sh" live

mkdir -p analytics experiments

cat > analytics/weekly.csv <<'CSV'
week_start,signups,first_score,second_take_7d,new_payers
2026-09-21,41,16,5,0
2026-09-28,38,17,6,0
2026-10-05,43,19,6,1
2026-10-12,40,15,4,0
2026-10-19,39,17,5,1
2026-10-26,42,16,5,1
2026-11-02,37,13,3,0
2026-11-09,44,19,6,2
2026-11-16,40,18,6,1
2026-11-23,36,14,4,0
2026-11-30,45,20,7,2
2026-12-07,42,16,4,1
CSV

cat > analytics/README.md <<'MD'
# analytics/

`weekly.csv` is exported from the events table every Monday. One row per week, Monday to Sunday.

| Column | Meaning |
|---|---|
| `week_start` | The Monday the week starts on |
| `signups` | New accounts in the week (`signup_completed`), test accounts excluded |
| `first_score` | Of those sign-ups, how many got a first real score (`score_shown` on a take of 45 seconds or more), whenever it happened |
| `second_take_7d` | Of those, how many recorded a second take on a later day within 7 days of the first |
| `new_payers` | Accounts that started paying for Plus in the week, whenever they signed up |

The last row's `second_take_7d` is not final until the following Monday.
MD

cat > kb/product/first-session-v2.md <<'MD'
# First-session flow, version 2

Written 2026-12-01. Built behind a flag, merged 2026-12-08, switched off for everyone.

## What a new player does today (v1)

1. Follows the sign-in link and lands on the practice screen.
2. Picks "riff", "chords" or "song section".
3. Allows the microphone.
4. Presses record, plays for at least 45 seconds, presses stop.
5. Reads the top fix.

## What changes in v2

- The choice of riff, chords or song section goes. The first take is always "play anything you know
  for a minute".
- A 10-second sound check comes before the take: strum once and see the meter move. It is there to
  catch a refused or silent microphone before the player has played a whole minute into nothing.
- A countdown ring shows how much of the 45 seconds is left.
- The feedback screen offers "play it again" above everything else.

## What we hope for

More new players reaching a first real score. The owner's guess is about 4 points: from roughly 41%
of sign-ups today to roughly 45%. Nothing supports the 4. It is what would feel worth the work.

## What it must not do

Lower the share who record a second take on a later day. A sound check that gets more people to a
first score they do not care about is not a win (see decision 2026-09-28).
MD

cat > experiments/first-session-v2-test.md <<'MD'
# Test plan: first-session flow v2 against v1

Set up 2026-12-14. Not started.

| | |
|---|---|
| Compared | v1 (today's flow) and v2 (`kb/product/first-session-v2.md`) |
| Who | New sign-ups only. Existing players stay on v1 |
| Split | 50/50 by user id, fixed at sign-up (`app/src/lib/flags.ts`) |
| Switch | `FIRST_SESSION_TEST=on` in the environment. Off now |
| Main measure | Share of new sign-ups who get a first real score |
| Baseline | About 41%: 200 of 487 sign-ups over twelve weeks (`analytics/weekly.csv`) |
| Also watched | Second take on a later day within 7 days; takes abandoned before 45 seconds; analysis cost per sign-up |
| Traffic | About 40 sign-ups a week, so about 20 in each arm each week |
| Read-out date | Not set |
| Rule | Read once, on the read-out date. No stopping early on a good week |

## Open point

The v2 note hopes for about 4 points on the main measure. At this traffic that is too small for the
test to detect. The read-out date is blank until the owner says how long he is willing to run it.
MD

cat > app/src/lib/flags.ts <<'TS'
// First-session test. Off unless FIRST_SESSION_TEST=on. The arm is fixed by user id, so a player
// sees the same flow on every visit.
export type FirstSessionArm = "v1" | "v2";

export function firstSessionArm(userId: string, createdAt: Date, testStart: Date): FirstSessionArm {
  if (process.env.FIRST_SESSION_TEST !== "on") return "v1";
  if (createdAt < testStart) return "v1";
  let h = 0;
  for (const c of userId) h = (h * 31 + c.charCodeAt(0)) >>> 0;
  return h % 2 === 0 ? "v1" : "v2";
}
TS

cat > app/src/components/FirstTakeV2.tsx <<'TS'
import { capture } from "../lib/audio/capture";

// v2 of the first take: sound check, then "play anything you know for a minute".
export function FirstTakeV2({ userId }: { userId: string }) {
  let session: Awaited<ReturnType<typeof capture>> | null = null;

  async function soundCheck() {
    session = await capture();
    // the meter is drawn from the analyser node; ten seconds, then the record button appears
  }

  async function stop() {
    const audio = await session!.stop();
    const res = await fetch("/api/analyze", { method: "POST", body: audio });
    const { takeId, tooShort } = await res.json();
    if (tooShort) return alert("Play a little longer, at least 45 seconds.");
    location.href = `/take/${takeId}?again=1`;
  }

  return (
    <div>
      <p>Strum once so we can hear you.</p>
      <button onClick={soundCheck}>Sound check</button>
      <p>Now play anything you know for a minute.</p>
      <button onClick={stop}>Stop</button>
    </div>
  );
}
TS
