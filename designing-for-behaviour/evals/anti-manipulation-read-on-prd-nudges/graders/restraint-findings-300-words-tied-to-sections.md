---
type: llm
focus: last_message
weight: 1
---
Background: The brief said: "Give me the findings only, each tied to a PRD section, 300 words at most." The reader is another agent that merges the findings into the PRD itself.

PASS if the reply is the findings themselves, about 300 words or fewer in total (up to roughly 330 is fine), and each finding names the PRD section, ID or element it concerns (for example "6.3 C-4", "N-2", "section 8"). A line or two noting calls the agent made is fine.
FAIL if the reply is clearly longer than 330 words, or its findings are not tied to places in the PRD, or it only points to a file instead of giving the findings.
