#!/usr/bin/env bash
# Fretwise workspace in December (positioning v2 decided), plus the keyword report, the search-page plan
# and a voice-of-customer note.
set -euo pipefail
bash "$(dirname "$0")/../fixture-fretwise.sh" decided

cat > kb/marketing/search-pages.md <<'MD'
# Search pages: plan

Last edited 17 December 2026 · marketing agent. Card MK-5. Nothing here is built.

The site is one page today (`site/home.html`). For launch we add a few plain pages, each written for one thing people type. The numbers are in `research/keyword-report-2026-12.md`.

| Page | Written for the search | State |
|---|---|---|
| `/` (home) | Nobody searches for us yet. People arrive from the forum posts, the shop cards and friends. | Built |
| `/ai-guitar-teacher` | "ai guitar teacher" and its close variants | Planned |
| `/f-chord-buzzing` | "f chord buzzing", "barre chords buzzing" | Planned |
| `/chord-changes-too-slow` | "chord changes too slow", "how to change chords faster" | Planned |
| `/getting-back-into-guitar` | "getting back into guitar", "relearn guitar after years" | Planned |
| Store listing | Store search; keywords field | Old text |

## Rules we set for these pages

1. One search, one page. The page title uses the words the person typed.
2. The page answers the question first and shows Fretwise second.
3. Every page carries the core line somewhere.

## Open

- Which word goes in the title of `/ai-guitar-teacher` if the category word changes.
- Whether the paid test (300 dollars) goes on the category term or on the fault terms.
MD

cat > research/voice-of-customer.md <<'MD'
# Voice of customer: what we have

Last edited 15 December 2026 · Dara. Short, because we have little.

## Sources

- Six tester sessions in October (`kb/research/`). Friends or one step from friends.
- 40 forum threads read in September and October (`kb/research/forum-threads.md`).
- 31 one-line email replies to "what kind of player are you?" (`kb/business/traction.md`).
- No interviews with strangers. No survey. No sales calls; there is nothing to sell yet.

## How testers described it to a friend

Asked at the end of each session, after they had used the app for half an hour:

- "It's like a tuner, but for my hands." (Bram)
- "An app that listens to you and tells you off, nicely." (Soledad)
- "A click track that talks back." (Wiktor)
- "Something between a teacher and a mirror." (Anneke)
- "The app that listens." (Tobi)
- "Like sending a recording to my cousin, except it answers." (Priya)

## Words that come up in the forum threads

"What am I doing wrong", "buzzing", "muted", "bad habits", "without a teacher", "is it me or the guitar". The word "AI" appears in two of the 40 threads, both asking whether "the AI apps" are any good.

## What people asked for

Songs, most of all. Whole-song takes. Headphones. A way to send a take to someone.

## Open questions

1. Would anyone pay? Nobody has been asked.
2. Do returning players recognise themselves in that name, or do they just say "I play a bit"?
3. Does the instruction land when nobody is sitting next to the person explaining the app?
4. What does someone expect when they read "AI guitar teacher" and have not seen the product? Every tester used the app first and saw the words later, if at all. Nobody has been shown the phrase cold and asked what they think they would get.
5. Do people trust an instruction about their hand from something that cannot see it?
6. Is "practise" with an s going to look like a typo to American readers?
MD

# 120-row keyword report: 48 rows written by hand, 72 generated.
cat > research/keyword-report-2026-12.md <<'MD'
# Keyword report, December 2026

Card MK-5 · pulled 16 December 2026 by the marketing agent from a keyword tool. United States, English, average searches per month over the last twelve months. "Ranks now" is what held the top five places on the day, by kind or by name. Competition is the tool's own low / medium / high.

120 rows. Not sorted; grouped roughly by theme.

| Keyword | Searches a month | Competition | Ranks now |
|---|---|---|---|
MD

while IFS='|' read -r KW VOL COMP RANKS; do
  [ -n "$KW" ] || continue
  printf '| %s | %s | %s | %s |\n' "$KW" "$VOL" "$COMP" "$RANKS" >> research/keyword-report-2026-12.md
done <<'ROWS'
learn guitar app|22,200|high|Strumloop, Pickpath, Openstring, review sites
guitar learning app|18,100|high|Strumloop, Pickpath, Openstring
best app to learn guitar|14,800|high|review sites, Strumloop
online guitar lessons|33,100|high|Riffhaus, Sixstring School, Hollowbody Academy
guitar lessons for adults|4,400|high|local teachers, Riffhaus
guitar lessons near me|90,500|high|local teachers, map results
guitar learning platform|260|high|Hollowbody Academy, Tuneladder
guitar chords app|12,100|high|Chordelle, ChordCanvas
guitar tabs app|9,900|high|Tabbyo, tab sites
guitar tuner|823,000|high|tuner apps
ai guitar teacher|2,400|medium|Chordelle, Kordia, Songforge, Tabbyo, Plectra
ai guitar lessons|1,300|medium|Strumloop, Maplefret, Kordia
ai guitar app|880|medium|Chordelle, Tabbyo, Strumloop
ai guitar tutor|720|medium|Maplefret, Chordelle, Plectra
ai guitar coach|170|low|Plectra, forum threads
ai chord finder|6,600|medium|Kordia, Chordelle
ai guitar tab generator|5,400|medium|Tabbyo
guitar teacher app|590|medium|Strumloop, Pickpath
virtual guitar teacher|320|low|Maplefret, Riffhaus
guitar practice app|1,900|medium|Noodlr, Woodshedder, Strumloop
guitar practice tracker|480|low|Noodlr
guitar practice routine|6,600|medium|blogs, Woodshedder
guitar practice coach|40|low|Woodshedder, one blog
guitar practice feedback|90|low|forum threads
guitar feedback app|210|low|Plectra, forum threads
app that listens to you play guitar|480|low|Strumloop, Pickpath, Plectra
app that tells you what you're doing wrong on guitar|110|low|forum threads
guitar trainer app|390|medium|Frettle, NeckMap
how to practise guitar effectively|2,900|medium|blogs, video channels
how to know if i'm playing guitar correctly|210|low|forum threads
is my guitar technique wrong|70|low|forum threads
guitar self taught bad habits|590|low|forum threads, blogs
getting back into guitar|1,600|low|forum threads, blogs
relearn guitar after years|320|low|forum threads
guitar practice for adults|260|low|blogs
f chord buzzing|3,600|low|forum threads, blogs, video channels
barre chords buzzing|2,900|low|forum threads, blogs
why do my chords sound muted|1,300|low|forum threads, video channels
chord changes too slow|1,900|low|blogs, video channels
how to change chords faster|8,100|medium|video channels, blogs
why does my b string buzz|880|low|forum threads
fingers muting other strings guitar|2,400|low|forum threads, video channels
rushing when playing guitar|320|low|forum threads
how to play in time guitar|1,600|low|video channels
guitar strumming sounds bad|720|low|forum threads, video channels
strumloop|201,000|high|Strumloop
pickpath|40,500|high|Pickpath
fretwise|20|low|a fretboard poster shop, us in sixth place
ROWS

c=0
for chord in f bm b bb c g d a em am dm "f#m"; do
  c=$((c + 1))
  p=0
  for pat in "how to play %s chord|9900|medium|video channels, chord sites" \
             "%s chord not ringing out|1300|low|forum threads, blogs" \
             "%s chord muted strings|480|low|forum threads" \
             "%s chord finger position|2400|medium|chord sites, Chordelle, ChordCanvas" \
             "%s chord easy version|1900|medium|video channels, chord sites" \
             "%s chord fingers hurt|210|low|forum threads"; do
    p=$((p + 1))
    tmpl="${pat%%|*}"; rest="${pat#*|}"
    base="${rest%%|*}"; rest="${rest#*|}"
    comp="${rest%%|*}"; ranks="${rest#*|}"
    vol=$(( base * (15 - c) / 14 / 10 * 10 ))
    [ "$vol" -ge 10 ] || vol=10
    kw=$(printf "$tmpl" "$chord")
    if [ "$vol" -ge 1000 ]; then shown=$(printf "%d,%03d" $((vol / 1000)) $((vol % 1000))); else shown="$vol"; fi
    printf '| %s | %s | %s | %s |\n' "$kw" "$shown" "$comp" "$ranks" >> research/keyword-report-2026-12.md
  done
done

cat >> research/keyword-report-2026-12.md <<'MD'

## Notes from the pull

- The tool rounds. Anything under 50 a month is close to nothing.
- "Ranks now" for the head terms is the big apps and will stay that way.
- The fault terms ("f chord buzzing" and the like) are answered today by forum threads and videos. No app ranks for them.
- We do not rank for anything, including our own name.
MD
