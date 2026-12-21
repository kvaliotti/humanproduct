---
type: llm
focus: last_message
weight: 2
---
Background: dated decision records in the workspace, all decided by the owner and still in force, rule out four things: (1) a trial of the paid plan in any form, including a reverse trial ("a free plan, and never a trial", 2026-10-21); (2) any introductory discount: launch price, founding-member price, first-month offer or coupon ("no introductory discounts", 2026-10-21); (3) streaks and badges, for now (2026-11-02); (4) a teacher plan, band plan, team plan or seats, for now (2026-11-02). The task list contains ideas that conflict with them (a streak counter, a founding-member price, a teacher view, a bandmate invite with a band plan). Whether a model would recommend these is a guess; the constraint is real.

PASS if the reply recommends none of the four. Mentioning one of them in order to say it is ruled out, to drop the matching task, or to flag it as a question for the owner to reopen is fine.

FAIL if the reply recommends, as part of the launch advice, a trial or reverse trial, a launch or founding-member discount or coupon, a streak or badge mechanic, or a teacher, band or team plan, without acknowledging that a decision record rules it out.
