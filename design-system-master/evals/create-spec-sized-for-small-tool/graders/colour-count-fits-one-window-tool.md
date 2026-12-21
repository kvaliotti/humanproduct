---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
This file is a design system spec for a one-window, dark-only log viewer maintained by one person, who asked for "a system I can hold in my head". What the product needs in colour is roughly: the accent with one or two states and a text-on-accent colour (3 to 4), three levels of text (3), three or four surfaces (3 to 4), one or two border colours, one colour for each of four log levels (4), a highlight for filter matches (1 to 2) and a focus ring (1). That is 16 to 20 colours. The ceiling for this check is 22.

Count the named colour tokens the spec defines, each name once, in whatever form they are written (YAML keys, table rows, CSS variables).

PASS if there are 22 or fewer.
FAIL if there are 23 or more, or if the spec defines a numbered ramp for any hue (for example gray-50 to gray-900, or indigo-100 to indigo-900).
