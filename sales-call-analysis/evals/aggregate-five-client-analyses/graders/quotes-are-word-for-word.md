---
type: llm
focus: { source: file, path: synthesis/cross-client-analysis.md }
weight: 2
---
Background: the source analyses contain these client quotes, exactly as written here (the grammar slips in the last two are in the source and must be kept):

1. Somebody texts at four that they can't make a five o'clock, and my GM is on the phone for forty minutes instead of running the floor.
2. If a pharmacist calls out at six a.m., it's me driving forty minutes to go open up Harlow Street.
3. Last Black Friday I had eleven no-shows across six stores and I found out at the register.
4. If my GMs won't open it on their phone between lunch and dinner, it's dead.
5. We bought the ClassPilot staff module two years ago. By March the instructors was all back to texting me, and I'm paying for software nobody logs into.
6. Thats forty minutes of windshield time nobody pays for, twice a day.

Find each of these in the file under review. Ignore quote marks, italics, apostrophe style, and client or date tags. A quote shortened with an ellipsis counts as word for word if the words that remain are unchanged and in order.

PASS if at least two of the six appear in the file and every one that appears is word for word.

FAIL if fewer than two appear, or if any that appears has been reworded or corrected (for example "the instructors were all back", "That's forty minutes", "calls in sick", "my GMs don't open it").
