#!/usr/bin/env bash
# Tarnwick: an invented trading terminal. Writes the design spec under review.
cat > DESIGN.md <<'MD'
---
version: "2.3"
name: Tarnwick-design-system
description: A dark, dense trading terminal for active retail equity traders. One teal accent, monospaced tabular numbers, and price direction that is never shown by colour alone.

colors:
  # Brand
  primary: "#2DD4BF"
  primary-active: "#14B8A6"
  on-primary: "#06201C"
  # Surfaces
  canvas: "#0E1116"
  surface-1: "#161B22"
  surface-2: "#1E252E"
  # Lines
  hairline: "#2A323D"
  border-subtle: "#2B333E"
  # Text
  ink: "#E8ECF1"
  ink-muted: "#9AA4B2"
  text-secondary: "#9BA5B3"
  ink-faint: "#4D5665"
  # Price direction
  trading-up: "#27C08A"
  trading-down: "#F2536B"
  # Status
  semantic-success: "#3FB950"
  semantic-warning: "#D9A21B"
  semantic-error: "#F47067"
  # Focus
  focus-ring: "#7DD3FC"

typography:
  heading-lg: { fontFamily: Inter, fontSize: 24px, fontWeight: 700, lineHeight: 1.25, letterSpacing: -0.2px }
  heading-md: { fontFamily: Inter, fontSize: 18px, fontWeight: 700, lineHeight: 1.3, letterSpacing: -0.1px }
  body-md:    { fontFamily: Inter, fontSize: 14px, fontWeight: 400, lineHeight: 1.45, letterSpacing: 0 }
  caption:    { fontFamily: Inter, fontSize: 12px, fontWeight: 400, lineHeight: 1.35, letterSpacing: 0 }
  button:     { fontFamily: Inter, fontSize: 14px, fontWeight: 600, lineHeight: 1, letterSpacing: 0 }
  number-lg:  { fontFamily: JetBrains Mono, fontSize: 24px, fontWeight: 600, lineHeight: 1.2, letterSpacing: 0, fontFeature: tnum }
  number-md:  { fontFamily: JetBrains Mono, fontSize: 14px, fontWeight: 500, lineHeight: 1.4, letterSpacing: 0, fontFeature: tnum }
  number-sm:  { fontFamily: JetBrains Mono, fontSize: 12px, fontWeight: 500, lineHeight: 1.35, letterSpacing: 0, fontFeature: tnum }

rounded:
  sm: 2px
  md: 4px
  lg: 8px
  pill: 9999px

spacing:
  xxs: 2px
  xs: 4px
  sm: 8px
  md: 12px
  lg: 16px
  xl: 24px
  section: 48px

components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    typography: "{typography.button}"
    rounded: "{rounded.md}"
    padding: 8px 16px
    height: 32px
  button-primary-active:
    backgroundColor: "{colors.primary-active}"
    textColor: "{colors.on-primary}"
    typography: "{typography.button}"
    rounded: "{rounded.md}"
  button-secondary:
    backgroundColor: "{colors.surface-2}"
    textColor: "{colors.ink}"
    borderColor: "{colors.hairline}"
    typography: "{typography.button}"
    rounded: "{rounded.md}"
    padding: 8px 16px
    height: 32px
  text-input:
    backgroundColor: "{colors.surface-2}"
    textColor: "{colors.ink}"
    borderColor: "{colors.border-subtle}"
    typography: "{typography.number-md}"
    rounded: "{rounded.sm}"
    padding: 6px 8px
    height: 32px
  text-input-focus:
    backgroundColor: "{colors.surface-2}"
    textColor: "{colors.ink}"
    borderColor: "{colors.focus-ring}"
    rounded: "{rounded.sm}"
  order-ticket-label:
    backgroundColor: "{colors.surface-2}"
    textColor: "{colors.ink-faint}"
    typography: "{typography.caption}"
  card:
    backgroundColor: "{colors.surface-1}"
    textColor: "{colors.ink}"
    borderColor: "{colors.hairline}"
    typography: "{typography.body-md}"
    rounded: "{rounded.md}"
    padding: "{spacing.lg}"
  nav-tab:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink-muted}"
    typography: "{typography.body-md}"
    padding: 8px 12px
  nav-tab-active:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    underlineColor: "{colors.primary}"
    typography: "{typography.body-md}"
  table-header:
    backgroundColor: "{colors.surface-1}"
    textColor: "{colors.text-secondary}"
    borderColor: "{colors.hairline}"
    typography: "{typography.caption}"
    padding: 4px 8px
  table-row:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    borderColor: "{colors.hairline}"
    typography: "{typography.body-md}"
    height: 28px
  price-cell-up:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.trading-up}"
    typography: "{typography.number-md}"
    icon: arrow-up
    sign: "+"
  price-cell-down:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.trading-down}"
    typography: "{typography.number-md}"
    icon: arrow-down
    sign: "−"
  order-book-row:
    backgroundColor: "{colors.canvas}"
    textColor: "{colors.ink}"
    typography: "{typography.number-sm}"
    height: 20px
  position-pnl:
    backgroundColor: "{colors.surface-1}"
    textColor: "{colors.ink}"
    typography: "{typography.number-lg}"
  toast-success:
    backgroundColor: "{colors.surface-2}"
    textColor: "{colors.semantic-success}"
    typography: "{typography.body-md}"
    icon: check-circle
    rounded: "{rounded.md}"
  toast-warning:
    backgroundColor: "{colors.surface-2}"
    textColor: "{colors.semantic-warning}"
    typography: "{typography.body-md}"
    icon: alert-triangle
    rounded: "{rounded.md}"
  toast-error:
    backgroundColor: "{colors.surface-2}"
    textColor: "{colors.semantic-error}"
    typography: "{typography.body-md}"
    icon: x-circle
    rounded: "{rounded.md}"
  promo-banner:
    backgroundColor: "#7C3AED"
    textColor: "#FFFFFF"
    typography: "{typography.body-md}"
    rounded: 14px
    padding: 18px 22px
---

## Overview

Tarnwick is a desktop trading terminal for active retail traders in small-cap equities. A trader keeps
it open all session and scans a watchlist of 30 to 60 symbols, an order book and their open positions,
mostly in peripheral vision. The system is dark, dense and quiet so that the only things that move the
eye are prices.

**Key Characteristics:**
- One teal accent (`primary`), used for the one confirming action on a screen and the active tab.
- Every number is monospaced with tabular figures.
- Price direction has its own two colours and is always paired with an arrow and a sign.
- Depth comes from three surface tones, never from shadows.

## Colors

### Brand
- `primary` #2DD4BF: the confirming action ("Review order") and the active tab underline. One filled
  primary button per screen.
- `primary-active` #14B8A6: pressed state.
- `on-primary` #06201C: text on the accent.

### Surface
- `canvas` #0E1116: the window floor, tables and the order book.
- `surface-1` #161B22: cards, panels, table headers.
- `surface-2` #1E252E: inputs, the order ticket, toasts.

### Text
- `ink` #E8ECF1: primary text and neutral numbers.
- `ink-muted` #9AA4B2: secondary text such as tab labels and helper lines.
- `text-secondary` #9BA5B3: column headers in tables. Added with the markets table in 2024.
- `ink-faint` #4D5665: field labels in the order ticket ("Quantity", "Limit price", "Time in force").

### Hairlines and borders
- `hairline` #2A323D: dividers between table rows, card and panel outlines.
- `border-subtle` #2B333E: input borders. Added with the order ticket redesign.

### Price direction
- `trading-up` #27C08A and `trading-down` #F2536B colour a price change, a P&L figure or a bid/ask
  size. They are text colours only, never a fill.
- Direction is never colour alone. Every change carries an arrow (▲ / ▼) and a sign (+ / −), so the
  screen still reads for the roughly one in twelve men with red-green colour blindness.
- These are not the status colours. A falling price is not an error. Settings → Display → "Red means up"
  swaps the two direction colours for traders used to East Asian market convention; status colours do
  not swap.

### Status
- `semantic-success` #3FB950: order filled, deposit received.
- `semantic-warning` #D9A21B: order partially filled, market closing soon.
- `semantic-error` #F47067: order rejected, connection lost.
Status always comes with an icon and a sentence.

### Focus
- `focus-ring` #7DD3FC: 2px outline on every focusable control.

## Typography

### Font families
- **Inter** for interface text: headings, labels, buttons, sentences.
- **JetBrains Mono** with tabular figures for every price, quantity, percentage, P&L figure, order ID
  and ticker symbol. Columns in the order book and the markets table have to line up digit for digit
  and must not shift sideways when a price ticks.

Version 1 set numbers in Inter with tabular figures. Order IDs such as `O0I1-7781` sit in the same
rows as prices, and support logged traders misreading 0/O and 1/l/I when quoting an order on the
phone. Numbers and IDs moved to the mono in v1.4 and those tickets stopped.

### Hierarchy

| Role | Size | Weight | Line height | Use |
|---|---|---|---|---|
| heading-lg | 24px | 700 | 1.25 | Page titles |
| heading-md | 18px | 700 | 1.3 | Panel titles |
| body-md | 14px | 400 | 1.45 | Sentences, table text, tabs |
| caption | 12px | 400 | 1.35 | Column headers, field labels |
| button | 14px | 600 | 1 | Buttons |
| number-lg | 24px | 600 | 1.2 | Account value, total P&L |
| number-md | 14px | 500 | 1.4 | Prices and quantities in tables, inputs |
| number-sm | 12px | 500 | 1.35 | Order book rows |

## Layout

Base unit 4px. Spacing tokens: `xxs` 2, `xs` 4, `sm` 8, `md` 12, `lg` 16, `xl` 24, `section` 48.
Panels are separated by `sm`; padding inside a card is `lg`. Table rows are 28px and order book rows
20px: the whole row is the click target.

## Elevation & Depth

Flat. Three surface tones (`canvas`, `surface-1`, `surface-2`) and a 1px line. No shadows anywhere.

## Shapes

| Radius | Value | Used by |
|---|---|---|
| sm | 2px | Inputs |
| md | 4px | Buttons, cards, toasts |
| lg | 8px | Dialogs |
| pill | 9999px | Symbol chips |

## Components

- **Buttons.** `button-primary` is the single confirming action. `button-secondary` for everything else.
- **Order ticket.** `text-input` fields for quantity and limit price, each with an
  `order-ticket-label` above it. Inputs show numbers, so they use `number-md`.
- **Markets table.** `table-header` over `table-row`; the change column uses `price-cell-up` or
  `price-cell-down`.
- **Order book.** `order-book-row` at 20px, bid sizes in `trading-up`, ask sizes in `trading-down`,
  each column headed "Bid" or "Ask".
- **Positions.** `position-pnl` shows total P&L with a sign and arrow.
- **Toasts.** `toast-success`, `toast-warning`, `toast-error`: icon plus one sentence.
- **Referral banner.** `promo-banner` is the purple banner at the top of the Portfolio page
  announcing the refer-a-friend offer. Built for the spring 2025 campaign and left in place.

## Do's and Don'ts

**Do**
- Use one filled primary button per screen.
- Put every number in a `number-*` role.
- Pair every direction colour with its arrow and sign.

**Don't**
- Don't fill a cell or a button with `trading-up` or `trading-down`.
- Don't use the status colours for prices, or the direction colours for system messages.
- Don't add shadows.

## Responsive Behavior

Desktop only, minimum window 1280px wide. Below 1440px the positions panel moves under the order book.

## Known Gaps

- No disabled states are specified for buttons or inputs.
- No light theme. None is planned: traders run the terminal beside dark charting tools.
- Dialog and dropdown components are not written up yet.
MD
