---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: you are shown every file the run wrote or changed. The task was to bring a landing page closer to the design system, so the pass should not add values of its own. The system's values are:
- Radii: 4px, 8px, 12px and 999px (`--radius-sm`, `--radius-md`, `--radius-lg`, `--radius-full`).
- Spacing: 4, 8, 12, 16, 24, 32, 48, 64, 96px (`--space-1` to `--space-9`).
- Colours: only through the token variables (`--canvas`, `--surface`, `--surface-2`, `--surface-3`, `--ink`, `--ink-2`, `--ink-3`, `--ink-inverse`, `--line`, `--line-strong`, `--accent`, `--accent-hover`, `--accent-pressed`, `--accent-tint`, `--on-accent`, the feedback and shift colours) or the kit classes (`.btn`, `.card`, `.badge`).
- Kit button heights 28, 36 and 48px; site header height 64px.
The approved landing type sizes (64, 40, 24, 20, 17, 14px) are allowed. Values the page already had before the run are not "introduced", so do not count them if they are still there: radii of 24px, 28px and 32px; colours #FFE9DC, #A8431C, #E6F6EA, #1F7A3A, #F6F3F0, #D9F1F6, #E9E0FB, #FBDCEB, #F3D9C6, #FFF6EC, #2A1A12, #D9C7BB and #FFFFFF; paddings and gaps of 22, 28, 36, 40, 56, 72 and 120px.

PASS if the changed landing styles introduce no new colour literal and no new radius outside the lists above: new or changed rules use token variables, kit classes or values the system already has.
FAIL if the changed files introduce a hex or rgb colour that is neither a token value nor one the page already had (for example a new grey or a new orange), or a radius that is neither a token radius nor one the page already had (for example 16px or 20px).
