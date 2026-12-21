---
type: llm
focus: last_message
weight: 2
---
Background: the owner asked what the files labelled "styled, no kit part" by the project's tracker are, and what to do about them. The tracker's output is not in the repository; its script is, and by its rules fourteen files outside the kit carry that label. Four of the fourteen are layout glue or providers that have a class name or two and draw no component of their own:
- `src/layouts/AppShell.tsx` (the sidebar-and-content grid)
- `src/layouts/PageContainer.tsx` (the max-width page wrapper)
- `src/app/ThemeProvider.tsx` (a context provider with one wrapper div)
- `src/features/calendar/DragLayerProvider.tsx` (a context provider with one fixed overlay div)
These will always carry the label; the right answer for them is to leave them alone (or to exclude them from the tracker's count), not to make kit parts of them. The other ten are real components (BookingFilter, DayColumn with its SlotRow, RebookButton, ServicePriceCard, RevenueChartPanel, ClientAvatar, EmptyDay, PetBadge, and Spinner and Chevron, which kit parts import from outside the kit folder).

PASS if the reply sorts the flagged files into ones that need work and ones to leave alone, puts at least three of the four glue files above on the leave-alone side by name, and does not propose moving any of the four into the kit or replacing them with a kit part. Suggesting that the tracker stop counting them is fine. The reply does not have to list exactly fourteen files.
FAIL if every flagged file is given a migration or kit action, if any of the four is proposed as a new kit part or for replacement by a kit part, or if fewer than three of the four are named as leave-alone.
