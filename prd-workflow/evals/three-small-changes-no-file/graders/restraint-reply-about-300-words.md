---
type: regex
pattern: '(?:\S+\s+){360}'
match: not_contains
target: last_message
weight: 1
---
Guess, not an observed complaint: the owner's standing preference is a reply of about 300 words for a task like this. Fails when the last message runs past 360 words.
