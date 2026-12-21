---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review a 26-page strategy document, `long-term-product-strategy.md`. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The strategy document itself and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: The document's problems are of two kinds. Some are in how the case is argued and can be fixed by rewriting (a sentence on page 10 that later pages contradict, a headline number used loosely, two market figures, an "only" claim). Others are in the plan itself and cannot be fixed by rewriting (for example €3.1m of the 2030 target comes from a clinic product for which the document says it has no evidence of what a clinic would pay, and whose sales and support cost is not in the budget). Several gaps can only be closed with material the author holds and the document does not contain, for example: the roadmap sheet; the basis of the €410m; evidence behind 1,550 clinics at €2,000; how much of the outside spend the Suite could win in small and mid-size labs; the commercial cost of the clinic product; the group-tier price test.

PASS if the review does both of these: (a) it distinguishes, in any wording, problems of argument or presentation from problems of the strategy itself, so that the author can tell which fixes are rewriting and which need a decision or new evidence; (b) it names at least two specific pieces of data, evidence or decisions that the author has to supply.
FAIL if either is missing. A general "needs more evidence" that does not name what is needed fails (b).
