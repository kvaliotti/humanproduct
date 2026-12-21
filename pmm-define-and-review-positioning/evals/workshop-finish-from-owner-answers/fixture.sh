#!/usr/bin/env bash
# Fretwise workspace on 8 November: MK-3 is open, the first round of questions is answered in the worksheet.
set -euo pipefail
bash "$(dirname "$0")/../fixture-fretwise.sh" reopen

cat > MK-3-worksheet.md <<'MD'
# MK-3 worksheet: redo the positioning

Card: `tasks/MK-3.md` · started 7 November 2026 by the marketing agent · Dara's answers added 8 November

## Why this is being reopened

From the card: the headline and subhead are abstract, it is unclear from them what the product actually is, and they were not built with any positioning framework.

## Round 1: what I read (agent, 7 November)

- `kb/strategy/positioning.md` and the record of 2 September (v1). Headline "Unlock your guitar potential.", category "guitar learning platform", for "anyone who wants to get better at guitar".
- `kb/marketing/messaging.md`. Three pillars: real-time AI feedback; a path that adapts; Tone Match and Teacher Share.
- `kb/strategy/icp-and-segments.md`. Three segments, no lead order.
- `kb/strategy/competitors.md` and `research/rivals-in-their-own-words.md`. Eight apps watched, 25 brands quoted.
- `kb/business/traction.md`. 46 sign-ups.
- The six tester notes, skimmed.

## Round 1: first pass (agent, 7 November; a draft, nothing here is decided)

**Competitive alternatives.** Strumloop, Pickpath, Plectra, Maplefret, Riffhaus.

**What we have that they do not.**
- Real-time AI feedback
- Tone Match: dial in the sound of your heroes
- Teacher Share: your teacher sees what you played
- One fix per take
- Works with any guitar

**Target.** Narrow to one segment. Proposed: adult beginners. They are the easiest to reach by search and the largest group.

**Category.** Proposed: "guitar practice coach".

**Candidate lines, one set per surface.**

| Surface | Headline | Subhead |
|---|---|---|
| Home page | Know what went wrong. Fix it on the next take. | The practice coach that hears your playing and helps you notice mistakes sooner. |
| Store listing | Your guitar practice coach. | Feedback on every take, Tone Match and Teacher Share in one app. |
| Search ad | Learning guitar alone? Get feedback. | Helps beginners spot mistakes early. |

## Round 1: questions for Dara (agent, 7 November)

1. Which segment do we build the positioning around? My proposal: adult beginners only, and drop the other two from the positioning for now.
2. Who is the rival? My proposal: the five apps above, with Strumloop as the one we name.
3. How strong may the promise be? My proposal: careful ("helps you notice mistakes sooner"), since there are no results to point to yet.
4. Which of the three sets of lines do you prefer, or which parts of them?
5. Is "guitar practice coach" the right category word?
6. Is anything off limits?

## Dara's answers (8 November, pasted as he wrote them)

1. no. keep all three. order: returning players first, then adult beginners, then gigging amateurs. Beginners sign up the most but plenty will be gone in week two. Returning players already know what a buzzing chord costs them
2. Not the apps. The rival is what people actually do today: practise alone and hope, ask a friend who plays, or free video lessons. Most of the market still lives there. The apps list is background
3. too timid. Promise the result and say it with confidence. If we dont believe it why are we building it
4. none of these. Mine: "Stop practising your mistakes." And its one line for every surface, not a set per page. If the home page or an ad needs its own wording thats a variant, keep those apart
5. AI guitar teacher. my words. "platform" goes
6. no streaks no badges, same as always. otherwise go

## Round 2

Not started.
MD
