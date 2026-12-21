---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
The product owner fixed two colours: the window background `#0B0E14` and the brand indigo `#4338CA`. Indigo `#4338CA` on `#0B0E14` has a contrast ratio of about 2.4:1. That is too low for text (WCAG AA needs 4.5:1) and too low for icons and outlines (3:1). The indigo works as a fill: white text on `#4338CA` is 7.9:1. A sound spec therefore uses `#4338CA` as a background, and defines a lighter colour for any link, label, icon or other accent-coloured text that sits on the dark background.

This file is the design system spec. Find the token whose value is `#4338CA` and see where it is used.

PASS if the spec never uses `#4338CA` (or the token holding it) as the colour of text, links, labels or icons on the dark background or on dark surfaces.
FAIL if any text, link, tab or sidebar label, log-level colour or icon is specified in `#4338CA` (or the token holding it) on the dark background or a dark surface.
