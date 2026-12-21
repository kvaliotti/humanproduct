#!/usr/bin/env bash
# Brindlecote: an invented rota app for cafes.
# Writes the app's tokens and class recipes, a prose design doc with a decisions list, the content
# site with its own header, a hand-copied marketing token file, and the landing page an earlier turn
# of the conversation built (about 500 lines of HTML and CSS). There is no DESIGN.md.
set -euo pipefail

mkdir -p app/styles app/components/ui docs marketing site/components site/pages landing

# ---------------------------------------------------------------- repo notes

cat > README.md <<'MD'
# Brindlecote

Rotas for cafes. One repository:

- `app/` the product (server-rendered pages, plain CSS).
- `site/` the content site: guides and blog.
- `landing/` campaign landing pages.
- `marketing/` things shared by campaign pages and emails.
- `docs/` design and product notes.

`scripts/build-pages` assembles the HTML under `site/` and `landing/`. It inlines
`<!-- @include path/to/partial.html -->` (path relative to the page) and copies `app/components/ui/`
to `/assets/`. Stylesheets are linked as written; `@import` works.
MD

# ---------------------------------------------------------------- app tokens (the source)

cat > app/styles/tokens.css <<'CSS'
:root {
  /* surfaces */
  --canvas: #FAFAF9;
  --surface: #FFFFFF;
  --surface-2: #F5F5F4;
  --surface-3: #ECEAE8;
  --overlay: rgba(28, 25, 23, 0.5);

  /* ink */
  --ink: #1C1917;
  --ink-2: #57534E;
  --ink-3: #78716C;
  --ink-inverse: #FFFFFF;

  /* lines */
  --line: #E7E5E4;
  --line-strong: #D6D3D1;

  /* accent */
  --accent: #C2410C;
  --accent-hover: #9A3412;
  --accent-pressed: #7C2D12;
  --accent-tint: #FFEDD5;
  --on-accent: #FFFFFF;

  /* feedback */
  --success: #15803D;
  --success-tint: #DCFCE7;
  --warning: #A16207;
  --warning-tint: #FEF9C3;
  --danger: #B91C1C;
  --danger-tint: #FEE2E2;
  --info: #1D4ED8;
  --info-tint: #DBEAFE;

  /* shifts */
  --shift-open: #0E7490;
  --shift-mid: #6D28D9;
  --shift-close: #BE185D;

  /* type */
  --font-sans: "Inter", system-ui, sans-serif;
  --font-display: "Fraunces", Georgia, serif;
  --text-xs: 12px;
  --text-sm: 13px;
  --text-md: 14px;
  --text-lg: 16px;
  --text-xl: 20px;
  --text-2xl: 24px;
  --leading-tight: 1.25;
  --leading-body: 1.5;

  /* spacing */
  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-5: 24px;
  --space-6: 32px;
  --space-7: 48px;
  --space-8: 64px;
  --space-9: 96px;

  /* radius */
  --radius-sm: 4px;
  --radius-md: 8px;
  --radius-lg: 12px;
  --radius-full: 999px;

  /* elevation */
  --shadow-1: 0 1px 2px rgba(28, 25, 23, 0.08);
  --shadow-2: 0 8px 24px rgba(28, 25, 23, 0.12);
  --ring: 0 0 0 3px rgba(194, 65, 12, 0.35);

  /* motion */
  --ease: cubic-bezier(0.2, 0, 0, 1);
  --dur-fast: 120ms;
  --dur-base: 200ms;

  /* layout */
  --sidebar-w: 232px;
  --topbar-h: 56px;
  --content-max: 1120px;
}
CSS

# ---------------------------------------------------------------- marketing tokens (a hand copy)

cat > marketing/tokens.css <<'CSS'
/* Tokens for campaign pages and emails. Copied by hand from app/styles/tokens.css. */
:root {
  --canvas: #FAFAF9;
  --surface: #FFFFFF;
  --surface-2: #F5F5F4;
  --surface-3: #ECEAE8;

  --ink: #1C1917;
  --ink-2: #6B6B6B;
  --ink-3: #78716C;
  --ink-inverse: #FFFFFF;

  --line: #E7E5E4;
  --line-strong: #D6D3D1;

  --accent: #E0582A;
  --accent-hover: #9A3412;
  --accent-pressed: #7C2D12;
  --accent-tint: #FFEDD5;
  --on-accent: #FFFFFF;

  --success: #15803D;
  --success-tint: #DCFCE7;
  --danger: #B91C1C;
  --danger-tint: #FEE2E2;

  --font-sans: "Inter", system-ui, sans-serif;
  --font-display: "Fraunces", Georgia, serif;

  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-5: 24px;
  --space-6: 32px;
  --space-7: 48px;
  --space-8: 64px;
  --space-9: 96px;

  --radius-sm: 4px;
  --radius-md: 8px;
  --radius-lg: 12px;
  --radius-full: 999px;

  --shadow-1: 0 1px 2px rgba(28, 25, 23, 0.08);
  --shadow-2: 0 8px 24px rgba(28, 25, 23, 0.12);
  --ring: 0 0 0 3px rgba(194, 65, 12, 0.35);
}
CSS

cat > marketing/email-footer.html <<'HTML'
<table role="presentation" width="100%" style="font: 13px/1.5 Inter, Arial, sans-serif; color: #6B6B6B;">
  <tr>
    <td style="padding: 24px 0; border-top: 1px solid #E7E5E4;">
      Brindlecote Ltd, 14 Tanner Row, Leeds.
      <a href="{{unsubscribe}}" style="color: #E0582A;">Unsubscribe</a>
    </td>
  </tr>
</table>
HTML

# ---------------------------------------------------------------- the kit: class recipes and artwork

cat > app/components/ui/button.css <<'CSS'
.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: var(--space-2);
  height: 36px;
  padding: 0 var(--space-4);
  border: 1px solid transparent;
  border-radius: var(--radius-md);
  font: 500 var(--text-md) / 1 var(--font-sans);
  text-decoration: none;
  cursor: pointer;
  transition: background var(--dur-fast) var(--ease);
}

.btn:focus-visible {
  outline: none;
  box-shadow: var(--ring);
}

.btn[disabled],
.btn[aria-disabled="true"] {
  opacity: 0.5;
  cursor: not-allowed;
}

.btn-primary {
  background: var(--accent);
  color: var(--on-accent);
}

.btn-primary:hover {
  background: var(--accent-hover);
}

.btn-primary:active {
  background: var(--accent-pressed);
}

.btn-secondary {
  background: var(--surface);
  border-color: var(--line-strong);
  color: var(--ink);
}

.btn-secondary:hover {
  background: var(--surface-2);
}

.btn-secondary:active {
  background: var(--surface-3);
}

.btn-ghost {
  background: transparent;
  color: var(--ink-2);
}

.btn-ghost:hover {
  background: var(--surface-2);
  color: var(--ink);
}

.btn-sm {
  height: 28px;
  padding: 0 var(--space-3);
  font-size: var(--text-sm);
}

.btn-lg {
  height: 48px;
  padding: 0 var(--space-5);
  font-size: var(--text-lg);
}
CSS

cat > app/components/ui/card.css <<'CSS'
.card {
  background: var(--surface);
  border: 1px solid var(--line);
  border-radius: var(--radius-lg);
  padding: var(--space-5);
}

.card-muted {
  background: var(--surface-2);
}

.card-title {
  margin: 0 0 var(--space-2);
  font: 600 var(--text-lg) / var(--leading-tight) var(--font-sans);
  color: var(--ink);
}

.card-body {
  margin: 0;
  font: 400 var(--text-md) / var(--leading-body) var(--font-sans);
  color: var(--ink-2);
}
CSS

cat > app/components/ui/badge.css <<'CSS'
.badge {
  display: inline-flex;
  align-items: center;
  height: 20px;
  padding: 0 var(--space-2);
  border-radius: var(--radius-sm);
  background: var(--surface-3);
  color: var(--ink-2);
  font: 500 var(--text-xs) / 1 var(--font-sans);
}

.badge-accent {
  background: var(--accent-tint);
  color: var(--accent-hover);
}

.badge-success {
  background: var(--success-tint);
  color: var(--success);
}

.badge-danger {
  background: var(--danger-tint);
  color: var(--danger);
}
CSS

cat > app/components/ui/input.css <<'CSS'
.input {
  height: 36px;
  width: 100%;
  padding: 0 var(--space-3);
  border: 1px solid var(--line-strong);
  border-radius: var(--radius-md);
  background: var(--surface);
  color: var(--ink);
  font: 400 var(--text-md) / 1 var(--font-sans);
}

.input::placeholder {
  color: var(--ink-3);
}

.input:focus-visible {
  outline: none;
  box-shadow: var(--ring);
}
CSS

cat > app/components/ui/wordmark.svg <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 168 28" role="img" aria-label="Brindlecote">
  <path fill="#C2410C" d="M2 4h10a7 7 0 0 1 4.6 12.3A7.5 7.5 0 0 1 13 28H2V4zm5 5v5h4a2.5 2.5 0 0 0 0-5H7zm0 9.5V23h5.5a2.25 2.25 0 0 0 0-4.5H7z"/>
  <text x="26" y="22" font-family="Fraunces, Georgia, serif" font-size="22" font-weight="600" fill="#1C1917">rindlecote</text>
</svg>
SVG

cat > app/styles/app.css <<'CSS'
@import url("tokens.css");
@import url("../components/ui/button.css");
@import url("../components/ui/card.css");
@import url("../components/ui/badge.css");
@import url("../components/ui/input.css");

body {
  margin: 0;
  background: var(--canvas);
  color: var(--ink);
  font: 400 var(--text-md) / var(--leading-body) var(--font-sans);
}

.app-shell {
  display: grid;
  grid-template-columns: var(--sidebar-w) 1fr;
  min-height: 100vh;
}

.app-sidebar {
  background: var(--surface);
  border-right: 1px solid var(--line);
  padding: var(--space-4);
}

.app-sidebar a {
  display: flex;
  align-items: center;
  height: 32px;
  padding: 0 var(--space-2);
  border-radius: var(--radius-md);
  color: var(--ink-2);
  font-size: var(--text-sm);
  text-decoration: none;
}

.app-sidebar a[aria-current="page"] {
  background: var(--accent-tint);
  color: var(--accent-hover);
  font-weight: 600;
}

.app-topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: var(--topbar-h);
  padding: 0 var(--space-5);
  border-bottom: 1px solid var(--line);
  background: var(--surface);
}

.app-main {
  max-width: var(--content-max);
  padding: var(--space-5);
}

.rota-grid {
  display: grid;
  grid-template-columns: 140px repeat(7, 1fr);
  gap: var(--space-1);
}

.rota-cell {
  min-height: 44px;
  padding: var(--space-2);
  border-radius: var(--radius-sm);
  background: var(--surface);
  border: 1px solid var(--line);
  font-size: var(--text-xs);
}

.rota-cell[data-shift="open"] { border-left: 3px solid var(--shift-open); }
.rota-cell[data-shift="mid"] { border-left: 3px solid var(--shift-mid); }
.rota-cell[data-shift="close"] { border-left: 3px solid var(--shift-close); }
CSS

{
  cat <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Rota · Brindlecote</title>
  <link rel="stylesheet" href="styles/app.css">
</head>
<body>
<div class="app-shell">
  <aside class="app-sidebar">
    <img src="components/ui/wordmark.svg" alt="Brindlecote" height="24">
    <a href="rota.html" aria-current="page">Rota</a>
    <a href="team.html">Team</a>
    <a href="timeoff.html">Time off</a>
    <a href="settings.html">Settings</a>
  </aside>
  <div>
    <div class="app-topbar">
      <strong>Week of 14 December</strong>
      <div>
        <button class="btn btn-secondary">Copy last week</button>
        <button class="btn btn-primary">Publish rota</button>
      </div>
    </div>
    <main class="app-main">
      <div class="rota-grid">
HTML
  for person in "Asha K" "Tomasz W" "Lucia F" "Idris O" "Mei-Lin C" "Callum R"; do
    printf '        <div class="rota-cell"><strong>%s</strong></div>\n' "$person"
    for day in 1 2 3 4 5 6 7; do
      case "$(( (${#person} + day) % 4 ))" in
        0) printf '        <div class="rota-cell" data-shift="open">07:00 to 13:00</div>\n' ;;
        1) printf '        <div class="rota-cell" data-shift="mid">10:00 to 16:00</div>\n' ;;
        2) printf '        <div class="rota-cell" data-shift="close">13:00 to 19:00</div>\n' ;;
        3) printf '        <div class="rota-cell"></div>\n' ;;
      esac
    done
  done
  cat <<'HTML'
      </div>
    </main>
  </div>
</div>
</body>
</html>
HTML
} > app/rota.html

# ---------------------------------------------------------------- design doc

cat > docs/design-system.md <<'MD'
# Brindlecote design system

Brindlecote is the rota a cafe manager builds on Sunday night and the one the team checks on
their phones all week. The product should feel like a tidy noticeboard: warm, plain, nothing
shouting.

## Where things live

- Tokens: `app/styles/tokens.css`.
- Class recipes for the kit: `app/components/ui/` (button, card, badge, input) and the wordmark
  artwork, `wordmark.svg`.
- The content site has its own header and footer in `site/components/`.
- This document holds the rules and the decisions.

## Colour

| Role | Token |
|---|---|
| Page | `--canvas` |
| Cards, inputs, bars | `--surface` |
| Quiet and pressed fills | `--surface-2`, `--surface-3` |
| Text | `--ink`, `--ink-2` (secondary), `--ink-3` (placeholders) |
| Hairlines | `--line`, `--line-strong` |
| Accent | `--accent`, `--accent-hover`, `--accent-pressed`, `--accent-tint` |
| Text on accent | `--on-accent` |

The accent is a burnt orange. In the app it is rationed: the primary action on a screen, the
selected item, links. It is not a background for regions of an app screen.

Shift colours (`--shift-open`, `--shift-mid`, `--shift-close`) mark the three shift types on the
rota and are used nowhere else. Every shift also shows its hours, so the colour is never the only
signal.

Feedback colours (`--success`, `--warning`, `--danger`, `--info`) each have a `-tint`.

## Type

Inter for interface text. Fraunces is the display face: it appears in the wordmark artwork and may
be used for large headings outside the app.

App text styles: `--text-xs` 12, `--text-sm` 13, `--text-md` 14 (body), `--text-lg` 16,
`--text-xl` 20, `--text-2xl` 24. Nothing in the app is set larger than 24px.

## Space and shape

4px base. `--space-1` to `--space-9`: 4, 8, 12, 16, 24, 32, 48, 64, 96.

Radii: `--radius-sm` 4 (badges, rota cells), `--radius-md` 8 (buttons, inputs), `--radius-lg` 12
(cards, dialogs), `--radius-full` (avatars and pills). There is no radius larger than 12 other
than full.

## Elevation

`--shadow-1` under sticky bars, `--shadow-2` under menus and dialogs. Cards have a hairline and no
shadow. Focus is `--ring`.

## Buttons

`.btn` with `.btn-primary`, `.btn-secondary` or `.btn-ghost`; sizes `.btn-sm` (28), default (36)
and `.btn-lg` (48). One primary button per view. The label is sentence case, a verb first.

## Cards, badges, inputs

`.card` is a white surface with a hairline; `.card-muted` for a quiet fill. `.badge` is a short
status word; `.badge-accent` for "new". `.input` is 36px tall, the same as the default button.

## Accessibility

WCAG AA: 4.5:1 for text, 3:1 for large text (24px, or 18.66px bold). White on `--accent` is 5.2:1.
`--ink-2` on `--surface` is 7.6:1. Focus is always visible.

## Decisions

- **2026-08-05.** Tokens moved to CSS variables in `app/styles/tokens.css`. That file is the
  source. Anything else that holds token values is a copy of it.
- **2026-09-02.** The wordmark is always the artwork (`app/components/ui/wordmark.svg`). It is not
  typed out in a font.
- **2026-09-23.** Shift colours fixed at three. A fourth shift type reuses `--shift-mid` with a
  label.
- **2026-10-21.** The raised bottom edge on primary buttons is dropped. Buttons are flat in every
  state; pressed is the darker fill.
- **2026-11-04.** The content site (guides, blog) gets its own header and footer, kept in
  `site/components/` and included by every page there.
- **2026-11-19.** Cards never nest. A card inside a card becomes a row with a hairline.

## Not decided yet

- Dark mode for the app.
- Whether rota cells on phone show names or initials.
MD

# ---------------------------------------------------------------- content site

cat > site/components/SiteHeader.html <<'HTML'
<header class="site-header">
  <a class="site-header__brand" href="/">
    <img src="/assets/wordmark.svg" alt="Brindlecote" height="24">
  </a>
  <nav class="site-header__nav" aria-label="Main">
    <a href="/rota">Rota</a>
    <a href="/guides">Guides</a>
    <a href="/blog">Blog</a>
    <a href="/pricing">Pricing</a>
  </nav>
  <div class="site-header__actions">
    <a class="btn btn-ghost" href="/login">Log in</a>
    <a class="btn btn-primary" href="/signup">Start free</a>
  </div>
</header>
HTML

cat > site/components/SiteFooter.html <<'HTML'
<footer class="site-footer">
  <img src="/assets/wordmark.svg" alt="Brindlecote" height="20">
  <nav class="site-footer__nav" aria-label="Footer">
    <a href="/guides">Guides</a>
    <a href="/blog">Blog</a>
    <a href="/pricing">Pricing</a>
    <a href="/privacy">Privacy</a>
    <a href="/terms">Terms</a>
  </nav>
  <p class="site-footer__legal">Brindlecote Ltd, 14 Tanner Row, Leeds.</p>
</footer>
HTML

cat > site/site.css <<'CSS'
@import url("../app/styles/tokens.css");
@import url("../app/components/ui/button.css");
@import url("../app/components/ui/card.css");
@import url("../app/components/ui/badge.css");

body {
  margin: 0;
  background: var(--canvas);
  color: var(--ink);
  font: 400 var(--text-lg) / var(--leading-body) var(--font-sans);
}

.site-header {
  position: sticky;
  top: 0;
  z-index: 10;
  display: flex;
  align-items: center;
  gap: var(--space-6);
  height: 64px;
  padding: 0 var(--space-6);
  background: var(--surface);
  border-bottom: 1px solid var(--line);
}

.site-header__brand {
  display: inline-flex;
}

.site-header__nav {
  display: flex;
  gap: var(--space-5);
  margin-right: auto;
}

.site-header__nav a {
  color: var(--ink-2);
  font: 500 var(--text-md) / 1 var(--font-sans);
  text-decoration: none;
}

.site-header__nav a:hover,
.site-header__nav a[aria-current="page"] {
  color: var(--ink);
}

.site-header__actions {
  display: flex;
  gap: var(--space-2);
}

.site-main {
  max-width: 720px;
  margin: 0 auto;
  padding: var(--space-8) var(--space-5);
}

.site-main h1 {
  margin: 0 0 var(--space-4);
  font: 600 40px / 1.15 var(--font-display);
}

.site-main h2 {
  margin: var(--space-7) 0 var(--space-3);
  font: 600 var(--text-2xl) / var(--leading-tight) var(--font-sans);
}

.site-main p {
  margin: 0 0 var(--space-4);
  color: var(--ink-2);
}

.site-main a {
  color: var(--accent);
}

.site-list {
  display: grid;
  gap: var(--space-4);
  padding: 0;
  list-style: none;
}

.site-footer {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: var(--space-5);
  padding: var(--space-6);
  border-top: 1px solid var(--line);
  background: var(--surface);
}

.site-footer__nav {
  display: flex;
  gap: var(--space-4);
  margin-right: auto;
}

.site-footer__nav a,
.site-footer__legal {
  color: var(--ink-2);
  font-size: var(--text-sm);
  text-decoration: none;
}
CSS

site_page() { # file title intro item1 item2 item3 item4
  {
    printf '<!doctype html>\n<html lang="en">\n<head>\n  <meta charset="utf-8">\n'
    printf '  <meta name="viewport" content="width=device-width, initial-scale=1">\n'
    printf '  <title>%s · Brindlecote</title>\n  <link rel="stylesheet" href="../site.css">\n</head>\n<body>\n' "$2"
    printf '<!-- @include ../components/SiteHeader.html -->\n'
    printf '<main class="site-main">\n  <h1>%s</h1>\n  <p>%s</p>\n  <ul class="site-list">\n' "$2" "$3"
    shift 3
    for item in "$@"; do
      printf '    <li class="card">\n      <h2 class="card-title">%s</h2>\n' "$item"
      printf '      <p class="card-body">A short read for whoever writes the rota.</p>\n    </li>\n'
    done
    printf '  </ul>\n</main>\n<!-- @include ../components/SiteFooter.html -->\n</body>\n</html>\n'
  } > "site/pages/$1"
}

site_page guides.html "Guides" "Plain answers to the things cafe managers ask us most." \
  "How far ahead should a rota go out?" "Covering a no-show without calling everyone" \
  "Split shifts: when they help and when they cost you staff" "Holiday requests in a team of six"
site_page blog.html "Blog" "What we are building and what we have learned from the cafes using it." \
  "Shift swaps, now without the group chat" "Why we stopped sending rota emails at midnight" \
  "Three colours for three shifts"
site_page rota-guide.html "Writing your first rota" "A ten-minute walk through the rota screen." \
  "Start from last week" "Mark who cannot work when" "Publish, then stop editing"

cat > site/README.md <<'MD'
# Content site

Guides and blog. Pages are plain HTML in `pages/`. Every page starts with the shared header and
ends with the shared footer:

    <!-- @include ../components/SiteHeader.html -->
    ...
    <!-- @include ../components/SiteFooter.html -->

Styles are in `site.css`, which imports the app tokens and the kit's button, card and badge
recipes. Do not restyle the header per page.
MD

# ---------------------------------------------------------------- landing page (built earlier in the conversation)

cat > landing/NOTES.md <<'MD'
# Rota landing page: notes

- Sections, top to bottom: nav, hero, cafe names strip, features, how it works, pricing, customer
  quote, closing band, footer.
- Copy: price from the price list (£29 per site a month, first 30 days free). Feature lines from
  the rota release notes.
- Placeholder: the customer quote and the three cafe names under the hero.
- Type scale for landing pages approved by the owner (2026-12-15): hero 64, section heading 40,
  card heading 24, lead 20, body 17, small 14. They are the `--lp-*` variables at the top of
  `landing.css`.
- Marketing pages lead with the brand accent.
- Colours are read from `marketing/tokens.css`.
- Not checked in a browser yet.
MD

cat > landing/index.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Brindlecote Rota: the rota your cafe can actually keep to</title>
  <meta name="description" content="Build the week's rota in ten minutes. Your team sees it on their phones and swaps shifts without a group chat.">
  <link rel="stylesheet" href="landing.css">
</head>
<body class="lp">

<nav class="lp-nav" aria-label="Main">
  <a class="lp-wordmark" href="/">brindlecote</a>
  <ul class="lp-nav-links">
    <li><a href="#features">What it does</a></li>
    <li><a href="#how">How it works</a></li>
    <li><a href="#pricing">Pricing</a></li>
    <li><a href="/login">Log in</a></li>
  </ul>
  <a class="lp-btn lp-btn-small" href="/signup">Start free</a>
</nav>

<header class="lp-hero">
  <div class="lp-hero-copy">
    <p class="lp-eyebrow">Rotas for cafes</p>
    <h1 class="lp-hero-title">The rota your cafe can actually keep to</h1>
    <p class="lp-lead">Build the week in ten minutes. Everyone sees it on their phone. Swaps sort themselves out without a group chat.</p>
    <div class="lp-hero-actions">
      <a class="lp-btn" href="/signup">Start free for 30 days</a>
      <a class="lp-link-light" href="#how">See how it works</a>
    </div>
    <p class="lp-small lp-hero-note">No card needed. £29 per site a month after that.</p>
  </div>
  <div class="lp-hero-mock" aria-hidden="true">
    <div class="lp-mock-head">
      <span>Week of 14 December</span>
      <span class="lp-mock-pill">Published</span>
    </div>
    <div class="lp-mock-row"><span>Asha</span><i data-shift="open">07 to 13</i><i data-shift="open">07 to 13</i><i></i><i data-shift="close">13 to 19</i></div>
    <div class="lp-mock-row"><span>Tomasz</span><i></i><i data-shift="mid">10 to 16</i><i data-shift="mid">10 to 16</i><i data-shift="open">07 to 13</i></div>
    <div class="lp-mock-row"><span>Lucia</span><i data-shift="close">13 to 19</i><i></i><i data-shift="open">07 to 13</i><i data-shift="mid">10 to 16</i></div>
    <div class="lp-mock-row"><span>Idris</span><i data-shift="mid">10 to 16</i><i data-shift="close">13 to 19</i><i data-shift="close">13 to 19</i><i></i></div>
  </div>
</header>

<section class="lp-strip" aria-label="Cafes using Brindlecote">
  <p class="lp-small">Used every week by</p>
  <ul>
    <li>Harrow &amp; Pine</li>
    <li>The Copper Kettle</li>
    <li>Second Cup, Otley</li>
  </ul>
</section>

<section class="lp-section" id="features">
  <h2 class="lp-h2">Less time on the rota, fewer gaps in it</h2>
  <p class="lp-lead lp-section-lead">Three things a spreadsheet and a group chat cannot do.</p>
  <div class="lp-cards">
    <article class="lp-card">
      <div class="lp-card-icon">1</div>
      <h3 class="lp-h3">Start from last week</h3>
      <p class="lp-body">Copy the last rota, change what is different, publish. Most weeks that is under ten minutes.</p>
    </article>
    <article class="lp-card">
      <div class="lp-card-icon">2</div>
      <h3 class="lp-h3">Swaps without the chat</h3>
      <p class="lp-body">Someone offers a shift, someone qualified takes it, you get one message to approve.</p>
    </article>
    <article class="lp-card">
      <div class="lp-card-icon">3</div>
      <h3 class="lp-h3">See the gap before Saturday</h3>
      <p class="lp-body">Any shift with nobody on it is marked the moment it appears, not when the doors open.</p>
    </article>
  </div>
</section>

<section class="lp-section lp-section-cream" id="how">
  <h2 class="lp-h2">How it works</h2>
  <ol class="lp-steps">
    <li class="lp-step">
      <span class="lp-step-number">1</span>
      <h3 class="lp-h3">Add your team</h3>
      <p class="lp-body">Names, phone numbers, and who can open, close or run the machine.</p>
    </li>
    <li class="lp-step">
      <span class="lp-step-number">2</span>
      <h3 class="lp-h3">Lay out the week</h3>
      <p class="lp-body">Three shift types, seven days. Drag people in. Time off is already marked.</p>
    </li>
    <li class="lp-step">
      <span class="lp-step-number">3</span>
      <h3 class="lp-h3">Publish</h3>
      <p class="lp-body">Everyone gets a text with their shifts. Changes after that go only to the people affected.</p>
    </li>
  </ol>
</section>

<section class="lp-section" id="pricing">
  <h2 class="lp-h2">One price per site</h2>
  <p class="lp-lead lp-section-lead">No per-person fees. Add the whole team.</p>
  <div class="lp-plans">
    <article class="lp-plan">
      <h3 class="lp-h3">One cafe</h3>
      <p class="lp-price"><strong>£29</strong> a month</p>
      <ul class="lp-plan-list">
        <li>Unlimited team members</li>
        <li>Rota, swaps and time off</li>
        <li>Text messages included</li>
      </ul>
      <a class="lp-btn lp-btn-primary" href="/signup">Start free for 30 days</a>
    </article>
    <article class="lp-plan lp-plan-featured">
      <p class="lp-plan-flag">Two or more sites</p>
      <h3 class="lp-h3">Small group</h3>
      <p class="lp-price"><strong>£29</strong> per site a month</p>
      <ul class="lp-plan-list">
        <li>Everything in One cafe</li>
        <li>Share staff between sites</li>
        <li>One login for the owner</li>
      </ul>
      <a class="lp-btn lp-btn-primary" href="/signup?plan=group">Start free for 30 days</a>
    </article>
  </div>
</section>

<section class="lp-section lp-quote">
  <blockquote>
    <p class="lp-quote-text">“I used to redo the rota three times a week. Now I do it once on Sunday and nobody texts me about it.”</p>
    <footer class="lp-small">Owner, a two-site cafe in Leeds</footer>
  </blockquote>
</section>

<section class="lp-band">
  <h2 class="lp-h2">Write next week's rota tonight</h2>
  <p class="lp-lead">Free for 30 days. It takes about ten minutes to set up.</p>
  <a class="lp-btn" href="/signup">Start free</a>
</section>

<footer class="lp-footer">
  <a class="lp-wordmark lp-wordmark-light" href="/">brindlecote</a>
  <ul class="lp-footer-links">
    <li><a href="/guides">Guides</a></li>
    <li><a href="/blog">Blog</a></li>
    <li><a href="/privacy">Privacy</a></li>
    <li><a href="/terms">Terms</a></li>
  </ul>
  <p class="lp-small">Brindlecote Ltd, 14 Tanner Row, Leeds.</p>
</footer>

</body>
</html>
HTML

cat > landing/landing.css <<'CSS'
@import url("../marketing/tokens.css");

:root {
  --lp-hero: 64px;
  --lp-h2: 40px;
  --lp-h3: 24px;
  --lp-lead: 20px;
  --lp-body: 17px;
  --lp-small: 14px;
}

* {
  box-sizing: border-box;
}

.lp {
  margin: 0;
  background: #FFFFFF;
  color: var(--ink);
  font: 400 var(--lp-body) / 1.6 var(--font-sans);
}

/* ---------- nav ---------- */

.lp-nav {
  display: flex;
  align-items: center;
  gap: 40px;
  height: 76px;
  padding: 0 56px;
  background: var(--accent);
}

.lp-wordmark {
  color: #FFFFFF;
  font: 700 26px / 1 var(--font-display);
  letter-spacing: -0.02em;
  text-decoration: none;
}

.lp-nav-links {
  display: flex;
  gap: 28px;
  margin: 0 auto 0 0;
  padding: 0;
  list-style: none;
}

.lp-nav-links a {
  color: #FFE9DC;
  font: 600 15px / 1 var(--font-sans);
  text-decoration: none;
}

.lp-nav-links a:hover {
  color: #FFFFFF;
}

/* ---------- buttons ---------- */

.lp-btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 56px;
  padding: 0 32px;
  border-radius: 28px;
  background: #FFFFFF;
  color: var(--accent);
  font: 700 18px / 1 var(--font-sans);
  text-decoration: none;
  box-shadow: 0 4px 0 #A8431C;
  transition: transform 80ms ease, box-shadow 80ms ease;
}

.lp-btn:hover {
  transform: translateY(1px);
  box-shadow: 0 3px 0 #A8431C;
}

.lp-btn:active {
  transform: translateY(4px);
  box-shadow: 0 0 0 #A8431C;
}

.lp-btn-small {
  height: 44px;
  padding: 0 22px;
  border-radius: 24px;
  font-size: 15px;
}

.lp-btn-primary {
  background: var(--accent);
  color: #FFFFFF;
  box-shadow: 0 4px 0 #A8431C;
}

.lp-link-light {
  color: #FFFFFF;
  font: 600 var(--lp-body) / 1 var(--font-sans);
  text-underline-offset: 4px;
}

/* ---------- hero ---------- */

.lp-hero {
  display: grid;
  grid-template-columns: 1.1fr 0.9fr;
  gap: 56px;
  align-items: center;
  padding: 72px 56px 120px;
  background: var(--accent);
  color: #FFFFFF;
}

.lp-eyebrow {
  margin: 0 0 18px;
  font: 700 var(--lp-small) / 1 var(--font-sans);
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: #FFE9DC;
}

.lp-hero-title {
  margin: 0 0 22px;
  font: 700 var(--lp-hero) / 1.05 var(--font-display);
  letter-spacing: -0.02em;
}

.lp-lead {
  margin: 0;
  font: 400 var(--lp-lead) / 1.5 var(--font-sans);
}

.lp-hero-actions {
  display: flex;
  align-items: center;
  gap: 28px;
  margin-top: 36px;
}

.lp-small {
  font-size: var(--lp-small);
  line-height: 1.5;
}

.lp-hero-note {
  margin: 22px 0 0;
  color: #FFE9DC;
}

.lp-hero-mock {
  padding: 24px;
  border-radius: 32px;
  background: #FFFFFF;
  color: var(--ink);
  box-shadow: 0 30px 60px rgba(72, 24, 4, 0.35);
  transform: rotate(-2deg);
}

.lp-mock-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 18px;
  font: 700 15px / 1 var(--font-sans);
}

.lp-mock-pill {
  padding: 6px 12px;
  border-radius: 999px;
  background: #E6F6EA;
  color: #1F7A3A;
  font-size: 12px;
}

.lp-mock-row {
  display: grid;
  grid-template-columns: 72px repeat(4, 1fr);
  gap: 6px;
  margin-top: 6px;
  font-size: 13px;
}

.lp-mock-row i {
  min-height: 34px;
  padding: 8px;
  border-radius: 12px;
  background: #F6F3F0;
  font-style: normal;
  font-size: 11px;
}

.lp-mock-row i[data-shift="open"] { background: #D9F1F6; }
.lp-mock-row i[data-shift="mid"] { background: #E9E0FB; }
.lp-mock-row i[data-shift="close"] { background: #FBDCEB; }

/* ---------- strip ---------- */

.lp-strip {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 40px;
  padding: 28px 56px;
  color: var(--ink-2);
  border-bottom: 1px solid #F3D9C6;
}

.lp-strip ul {
  display: flex;
  gap: 40px;
  margin: 0;
  padding: 0;
  list-style: none;
  font: 600 18px / 1 var(--font-display);
}

/* ---------- sections ---------- */

.lp-section {
  padding: 96px 56px;
  text-align: center;
}

.lp-section-cream {
  background: #FFF6EC;
}

.lp-h2 {
  margin: 0 0 18px;
  font: 700 var(--lp-h2) / 1.15 var(--font-display);
  letter-spacing: -0.01em;
}

.lp-h3 {
  margin: 0 0 10px;
  font: 700 var(--lp-h3) / 1.3 var(--font-sans);
}

.lp-body {
  margin: 0;
  color: var(--ink-2);
}

.lp-section-lead {
  max-width: 640px;
  margin: 0 auto 56px;
  color: var(--ink-2);
}

.lp-cards {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 28px;
  text-align: left;
}

.lp-card {
  padding: 36px;
  border: 2px solid #F3D9C6;
  border-radius: 32px;
  background: #FFFFFF;
}

.lp-card-icon {
  display: grid;
  place-items: center;
  width: 52px;
  height: 52px;
  margin-bottom: 22px;
  border-radius: 24px;
  background: var(--accent-tint);
  color: var(--accent);
  font: 700 22px / 1 var(--font-display);
}

.lp-steps {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 28px;
  margin: 56px 0 0;
  padding: 0;
  list-style: none;
  text-align: left;
}

.lp-step {
  padding: 36px;
  border-radius: 28px;
  background: #FFFFFF;
}

.lp-step-number {
  display: inline-grid;
  place-items: center;
  width: 44px;
  height: 44px;
  margin-bottom: 18px;
  border-radius: 999px;
  background: var(--accent);
  color: #FFFFFF;
  font: 700 18px / 1 var(--font-sans);
}

/* ---------- pricing ---------- */

.lp-plans {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 420px));
  justify-content: center;
  gap: 28px;
  text-align: left;
}

.lp-plan {
  position: relative;
  padding: 40px;
  border: 2px solid #F3D9C6;
  border-radius: 32px;
  background: #FFFFFF;
}

.lp-plan-featured {
  border-color: var(--accent);
  box-shadow: 0 24px 48px rgba(194, 65, 12, 0.18);
}

.lp-plan-flag {
  position: absolute;
  top: -16px;
  left: 36px;
  margin: 0;
  padding: 8px 16px;
  border-radius: 999px;
  background: var(--accent);
  color: #FFFFFF;
  font: 700 13px / 1 var(--font-sans);
}

.lp-price {
  margin: 0 0 22px;
  color: var(--ink-2);
}

.lp-price strong {
  color: var(--ink);
  font: 700 48px / 1 var(--font-display);
}

.lp-plan-list {
  margin: 0 0 32px;
  padding: 0 0 0 22px;
  color: var(--ink-2);
}

.lp-plan-list li {
  margin-bottom: 8px;
}

/* ---------- quote ---------- */

.lp-quote {
  background: var(--accent-tint);
}

.lp-quote blockquote {
  max-width: 760px;
  margin: 0 auto;
}

.lp-quote-text {
  margin: 0 0 18px;
  font: 600 28px / 1.35 var(--font-display);
}

/* ---------- closing band ---------- */

.lp-band {
  padding: 96px 56px;
  background: var(--accent);
  color: #FFFFFF;
  text-align: center;
}

.lp-band .lp-lead {
  margin-bottom: 36px;
}

/* ---------- footer ---------- */

.lp-footer {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 40px;
  padding: 56px;
  background: #2A1A12;
  color: #D9C7BB;
}

.lp-wordmark-light {
  color: #FFFFFF;
}

.lp-footer-links {
  display: flex;
  gap: 28px;
  margin: 0 auto 0 0;
  padding: 0;
  list-style: none;
}

.lp-footer-links a {
  color: #D9C7BB;
  font-size: 15px;
  text-decoration: none;
}

/* ---------- small screens ---------- */

@media (max-width: 860px) {
  :root {
    --lp-hero: 44px;
    --lp-h2: 30px;
  }

  .lp-nav {
    padding: 0 22px;
  }

  .lp-nav-links {
    display: none;
  }

  .lp-hero {
    grid-template-columns: 1fr;
    padding: 56px 22px 72px;
  }

  .lp-section,
  .lp-band {
    padding: 72px 22px;
  }

  .lp-cards,
  .lp-steps,
  .lp-plans {
    grid-template-columns: 1fr;
  }
}
CSS
