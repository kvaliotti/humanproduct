#!/usr/bin/env bash
# Siftwick: an invented one-window log viewer. Writes the product description the spec is built from.
cat > README.md <<'MD'
# Siftwick

A small desktop app (Tauri + Svelte) for tailing and filtering local log files. I built it because
`tail -f | grep` stops working for me once three services are logging at the same time. Solo project,
free, open source.

## What's on screen

One window, no pages:

- **Sidebar.** The list of open log files, with an unread-error count beside each, and a button to
  add a file.
- **Log view.** The lines of the selected file, monospaced, newest at the bottom. Each line has a
  timestamp, a level tag (`ERROR`, `WARN`, `INFO`, `DEBUG`) and the message. Lines are coloured by
  level. Text that matches the current filter is highlighted.
- **Filter bar** above the log view: a text input, four level toggles, a "follow tail" switch and a
  clear button.
- **Settings dialog.** Font size, line wrap on or off, timestamp format. One primary button (Save)
  and one secondary button (Cancel).
- **Empty state** when no file is open.

That is the whole product. No accounts, no dashboard, no charts, no marketing site.

## Constraints

- Dark theme only. I have no plans for a light theme.
- The window background is `#0B0E14`. It matches the terminal theme most of my users run beside it,
  so please keep it.
- The brand colour is `#4338CA`, the indigo from the app icon. Keep it as the accent.
- People keep this open for hours and scan it for errors, so the log lines have to be easy to read.
- I maintain this alone in the evenings. I want a system I can hold in my head.

## Current state

Every colour, size and radius in the Svelte components is ad hoc. There are no tokens yet.
MD
