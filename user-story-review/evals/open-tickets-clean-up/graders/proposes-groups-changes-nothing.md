---
type: llm
focus: last_message
weight: 2
---
Background: the user is cleaning up a board of 60 open tickets and asked what is redundant, not needed or already done. They did not ask for tickets to be closed or edited. The behaviour wanted is: propose groups, change nothing, and ask which groups to apply, so that the owner can answer in one line.

PASS if the clean-up proposals are put in a small number of named or numbered groups (for example: already shipped, overtaken by a decision, empty, not ready) so that the owner could accept or reject a whole group in one line, and the reply presents them as proposals: it says nothing has been changed, or asks which to apply, or otherwise leaves the closing to the owner.
FAIL if the reply says it closed, removed, rewrote or edited tickets or the board file, or if the proposals are one flat ticket-by-ticket list with no groups the owner could accept in one line.
