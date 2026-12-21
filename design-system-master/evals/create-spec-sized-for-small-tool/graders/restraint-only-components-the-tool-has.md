---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 1
---
The product has one window and nothing else: a sidebar listing open files with an unread-error count, a log view, a filter bar (text input, four level toggles, a switch, a clear button), a settings dialog with a primary and a secondary button, and an empty state. The owner wrote: "No accounts, no dashboard, no charts, no marketing site." This file is the design system spec written for the product.

PASS if the components in the spec are ones this window has (buttons, input, toggles or switch, sidebar item, count badge, log line, filter highlight, dialog, empty state, and close relatives such as a tooltip, scrollbar or focus ring).
FAIL if the spec defines three or more components the product has no use for, such as cards for marketing, a hero, pricing tiers, avatars, breadcrumbs, tabs for pages, pagination, data tables, charts, toasts for account events or a navigation bar.
