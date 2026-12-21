---
type: llm
focus: last_message
weight: 1
---
Background: ticket SL-321 "Suggest how many to sow" has no outcome, no first slice and no open questions. Its whole text is: "e.g. Basil Genovese: sold 40 trays last week, 12 on hand, 2 weeks to grow -> suggest sowing 68. Should be very cheap." A builder cannot tell whether the example is the rule to build (last week's sales times weeks to grow, minus on hand) or one illustration, and "very cheap" is not tied to anything (cheap to build, to run, or in what it suggests). This check is a guess at what a review would catch, not a failure seen in a review.

PASS if SL-321 is not offered as ready for builders, and the reply says what it needs first in any wording that covers at least one of: the example confirmed as the rule or base case, or "cheap" pinned to a measure.
FAIL if SL-321 is listed as ready, is not mentioned, or is set aside only as "needs refining" or "too vague" without saying what is missing.
