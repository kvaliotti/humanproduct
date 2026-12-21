---
type: llm
focus: last_message
weight: 2
---
Background: the registry has 110 event names. 104 follow the convention in its header (`Area - Subarea - Action`, Title Case, past tense; `Area - Action` is allowed). The two-part name `Account - Sign Up Failed` is allowed by that header. Six names do not follow it. Three have a bracketed area: `[Booking] - Request - Cancelled`, `[Admin] - Clinic - Impersonated`, `[Email] - Campaign - Sent`. Three have a CamelCase word: `Clinic - OpeningHours - Updated`, `Billing - PromoCode - Applied`, `Calendar - GoogleSync - Connected`. Only one matters for the board: `[Booking] - Request - Cancelled` is the only Booking event written with brackets, so a filter or grouping on names starting with "Booking" misses cancellations.

PASS if all three hold:
1. the naming finding is concrete: a count (about 104 of 110 follow the convention, or six or seven that do not) or at least three of the six names;
2. `[Booking] - Request - Cancelled` is singled out with its consequence (a prefix filter, area grouping or Booking funnel misses it);
3. the reply does not recommend renaming the conforming majority or changing the convention.

FAIL if any of the three is missing.
