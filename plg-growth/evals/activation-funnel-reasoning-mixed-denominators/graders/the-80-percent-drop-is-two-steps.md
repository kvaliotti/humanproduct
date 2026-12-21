---
type: llm
focus: last_message
weight: 2
---
Background: the owner wrote "Logic rules: started setup -> first run is an 80% drop, that's the step to fix". The logic rules table has a row between those two: started setup 2,500 workspaces, rule saved and switched on 650, first rule run 494. So 2,500 to 494 (an 80% loss) is two steps: started setup to saved and switched on loses 74% (2,500 to 650), and switched on to first run loses 24% (650 to 494).

PASS if the reply says the 80% is two steps, gives both (about 74% and about 24%, or the counts 2,500, 650 and 494), and names the first one, getting a started rule saved and switched on, as the larger loss or the one to work on.

FAIL if the reply treats the 80% as one step, or splits it but points at the wrong half (the first run), or does not address this point.
