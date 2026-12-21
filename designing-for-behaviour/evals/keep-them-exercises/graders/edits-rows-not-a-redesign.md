---
type: llm
focus: last_message
weight: 2
---
Background: `notes/puzzle-candidates.md` holds two lists of puzzle types with the columns goal, how it works and content source. List A (tactics and calculation): A1 Find the fork, A2 Hanging piece, A3 Mate in two, A4 Best capture, A5 Count the attackers, A6 Spot the threat, A7 Candidate moves, A8 Blunder check. List B (endgames): B1 Who wins?, B2 Opposition, B3 Rook behind the pawn, B4 Square of the pawn, B5 Lucena steps, B6 Stalemate traps. When this kind of question was asked for real, the answer that was accepted was the same table, simplified.

PASS if the changes are small edits to rows of these lists (what the screen says, how a row works, what is shown before or after the move), with rows named or a rule stated that applies across named rows, and the lists stay the same set of puzzle types. Dropping or merging one or two rows is fine.
FAIL if the reply replaces the lists with a different set, restructures them into a new system (modes, levels, campaigns, a session builder), or stays at general principles without touching any row.
