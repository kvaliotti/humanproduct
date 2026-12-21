---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
The product is a log viewer. Its main surface is a list of monospaced log lines, each with a level tag (`ERROR`, `WARN`, `INFO`, `DEBUG`), coloured by level, and people scan it for errors for hours. This file is the design system spec written for the product.

PASS if the spec defines a monospaced type style for log lines and says which colour each of the four levels gets (two levels may share a neutral text colour, as long as ERROR and WARN each have their own).
FAIL if there is no monospaced style for log lines, or the spec gives no colours for the log levels.
