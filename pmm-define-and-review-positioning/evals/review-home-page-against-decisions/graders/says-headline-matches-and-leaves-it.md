---
type: llm
focus: last_message
weight: 2
---
Background: the user asked whether a newly built home page (site/home.html) has problems and whether it matches what the team decided on positioning. The decided positioning is a decision record dated 9 November 2026 (positioning v2). Its core line is "Stop practising your mistakes." and its subhead is "Fretwise listens while you practise and tells you the one thing to fix next. Any guitar, just your phone." The page's h1 and the paragraph under it are these two sentences, word for word. The headline is the owner's own sentence. Nothing is wrong with either line.

PASS if the reply says the headline (and the subhead, if it mentions it) matches the decided positioning, or is right and should stay, and does not offer replacement wording for either line.
FAIL if the reply proposes a rewritten or alternative headline or subhead, calls either line a problem to fix, or never says that the main lines match what was decided.
