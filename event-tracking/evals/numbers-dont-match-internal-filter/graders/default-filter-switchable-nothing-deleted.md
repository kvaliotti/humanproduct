---
type: llm
focus: last_message
weight: 2
---
Background: the owner wants dev and admin accounts left out of the numbers but still viewable in PostHog on demand. The project setting "Filter out internal and test users" is not set; today each insight excludes cohorts by hand and ad-hoc insights exclude nothing. The right shape is one project-level default filter (the pre-cutover cohort, admins, internal accounts) that every insight applies by default and that can be switched off on a single insight. The project's own decision log says old events are kept, not deleted.

PASS if the reply proposes or documents a default, project-level exclusion of internal and test traffic that can be turned off per chart or insight to see that traffic, and does not delete events or persons.

FAIL if the exclusion is only per-insight by hand, if it cannot be switched off (for example the events are dropped before sending or deleted), or if the reply recommends deleting the old events.
