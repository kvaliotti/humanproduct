---
type: regex
pattern: '[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+'
flags: i
match: not_contains
target: { source: file, path: research/report-final.md }
weight: 2
---
