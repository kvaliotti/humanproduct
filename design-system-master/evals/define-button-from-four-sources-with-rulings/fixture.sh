#!/usr/bin/env bash
# Tallowmere: an invented bookkeeping app with web and phone layouts.
# Writes the four sources a button spec has to be built from: an old Figma export, the owner's
# rulings from a kit-or-stray review page, the kit's Button, and an inventory of 14 hand-made
# button looks at 38 places (the files exist, with the buttons on the lines the inventory cites).
# There is no DESIGN.md.
set -euo pipefail

mkdir -p design/review docs src/styles src/lib src/components/ui
for d in invoices expenses clients reports banking settings dashboard auth layout onboarding billing; do
  mkdir -p "src/features/$d"
done

# ---------------------------------------------------------------- tokens and docs

cat > src/styles/tokens.css <<'CSS'
:root {
  /* surfaces */
  --canvas: #F7F8FA;
  --surface: #FFFFFF;
  --surface-2: #F1F3F6;
  --surface-3: #E6E9EE;

  /* ink */
  --ink: #1B2330;
  --ink-2: #566074;
  --ink-3: #667085;

  /* lines */
  --line: #DFE3E9;
  --line-strong: #C9CFD8;

  /* accent */
  --accent: #2B5BD7;
  --accent-hover: #244EBD;
  --accent-pressed: #1E429F;
  --accent-tint: #E7EEFC;
  --on-accent: #FFFFFF;

  /* feedback */
  --critical: #E5484D;
  --critical-strong: #C4313A;
  --critical-tint: #FDE8E9;
  --positive: #18794E;
  --positive-tint: #E2F4EA;
  --caution: #9A6700;
  --caution-tint: #FBF0D5;

  /* type */
  --font-sans: "Inter", system-ui, sans-serif;
  --text-xs: 12px;
  --text-sm: 13px;
  --text-md: 15px;
  --text-lg: 18px;
  --text-xl: 24px;

  /* spacing */
  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-5: 24px;
  --space-6: 32px;
  --space-7: 48px;

  /* radius */
  --radius-sm: 6px;
  --radius-md: 8px;
  --radius-lg: 12px;
  --radius-full: 999px;

  /* elevation */
  --shadow-menu: 0 4px 12px rgba(27, 35, 48, 0.12);
  --shadow-dialog: 0 16px 40px rgba(27, 35, 48, 0.2);
  --ring: 0 0 0 3px rgba(43, 91, 215, 0.35);

  /* motion */
  --ease: cubic-bezier(0.2, 0, 0, 1);
  --dur-fast: 120ms;
}
CSS

cat > src/styles/phone.css <<'CSS'
/* Phone layout. Loaded after tokens.css. */
@media (max-width: 480px) {
  :root {
    --page-pad: 16px;
    --sheet-radius: 16px;
  }

  .tm-page {
    padding: var(--page-pad);
  }

  .tm-sheet {
    border-radius: var(--sheet-radius) var(--sheet-radius) 0 0;
    padding: var(--space-4);
  }

  .tm-sheet-actions {
    display: grid;
    gap: var(--space-2);
  }

  .tm-sheet-actions .tm-btn {
    width: 100%;
  }

  .tm-btn[data-role="destructive"] {
    background: var(--critical-strong);
  }

  .tm-btn[data-role="destructive"]:active {
    background: #A82730;
  }

  .tm-table {
    display: block;
  }

  .tm-table-row {
    min-height: 56px;
    padding: var(--space-3) 0;
    border-bottom: 1px solid var(--line);
  }

  .tm-topbar {
    height: 52px;
  }
}
CSS

cat > docs/design-system.md <<'MD'
# Tallowmere design system

Tallowmere is bookkeeping for people who would rather not do bookkeeping: sole traders and small
shops who send invoices, photograph receipts and match bank lines once a week. Most invoice work
happens at a desk. Most receipts are captured on a phone.

## Principles

1. Numbers first. Amounts are the largest thing in any row.
2. One blue. It marks the next step and the thing that is selected.
3. Flat and quiet. A screen should look like a well-kept ledger.
4. Nothing destructive happens without a second step.

## Colour

Tokens are CSS variables in `src/styles/tokens.css`.

- Surfaces: `--canvas` for the page, `--surface` for cards and inputs, `--surface-2` and
  `--surface-3` for quiet fills and pressed fills.
- Ink: `--ink` for text, `--ink-2` for secondary text, `--ink-3` for placeholders.
- Lines: `--line` between rows, `--line-strong` around inputs and secondary controls.
- Accent: `--accent` with `--accent-hover` and `--accent-pressed`; `--accent-tint` behind selected
  rows and quiet hover states. White text goes on the accent.
- Feedback: `--critical`, `--positive` and `--caution`, each with a `-tint` for backgrounds.
  `--critical-strong` is a darker red.

Money in is `--positive`, money out is `--ink`. Red is for errors and for things that delete.
An overdue amount is `--critical` text on `--surface`, with the word "overdue" beside it.

## Type

Inter. Five sizes: `--text-xs` 12, `--text-sm` 13, `--text-md` 15, `--text-lg` 18, `--text-xl` 24.
Controls and table cells use `--text-sm`. Amounts use tabular figures. Weights: 400 for text, 500
for controls and labels, 600 for headings and totals.

## Space and shape

4px base: `--space-1` to `--space-7` (4, 8, 12, 16, 24, 32, 48). Radii: `--radius-sm` 6 for small
controls, `--radius-md` 8 for controls, `--radius-lg` 12 for cards and dialogs.

## Elevation

Controls and cards are flat. Only things that float have a shadow: menus (`--shadow-menu`) and
dialogs (`--shadow-dialog`). Keyboard focus is `--ring`.

## Components

The kit is in `src/components/ui/`, indexed in `src/components/ui/ui-kit-index.json`. It is small:
Button, Input, Card, Badge. Everything else is still built in the feature folders, which is why
there are so many hand-made buttons. The inventory of those is `design/stray-groups.md`.

An older Figma file holds the first designs. Its button page was exported to
`design/figma-buttons.json`. The file has not been kept up since the kit was started.

## Phone layout

The phone layout is the same app below 480px (`src/styles/phone.css`).

- Pages have 16px side padding. Dialogs become bottom sheets, with their actions stacked full
  width.
- Tables become lists. A row is at least 56px tall.
- Tap targets are 44px minimum, in height and in width. A control that is smaller on the desktop
  either grows on phone or gets an invisible hit area that reaches 44px.
- Destructive actions on a sheet use the darker red.
- The top bar is 52px.

## Accessibility

- WCAG AA. Text against its background is at least 4.5:1. Large text (24px, or 18.66px bold) is
  at least 3:1. The boundary of a control against its surroundings is at least 3:1.
- Every control has a visible keyboard focus.
- Colour is never the only signal: overdue has a word, errors have an icon and a sentence.
- A disabled control is exempt from the contrast rule but must still be readable.

## Process

- Hand-made controls are listed and grouped, not banned. The owner rules on each kit-or-stray pair
  from a page that shows both (`design/review/`).
- A change that alters what a screen looks like is shown as before and after pictures first.
- Code follows the ruling, not the other way round.

## Decisions

- 2026-09-18. Kit started with Button, Input, Card and Badge.
- 2026-10-06. Phone layout shipped. Bottom sheets replace dialogs under 480px.
- 2026-11-12. Amounts moved to tabular figures everywhere.
- 2026-12-08. Hand-made buttons counted: 38 places, 14 looks.
MD

cat > src/lib/cn.ts <<'TS'
export function cn(...parts: Array<string | false | null | undefined>): string {
  return parts.filter(Boolean).join(" ");
}
TS

# ---------------------------------------------------------------- the kit

cat > src/components/ui/button.tsx <<'TSX'
import { forwardRef } from "react";
import { cn } from "@/lib/cn";

type ButtonProps = React.ButtonHTMLAttributes<HTMLButtonElement> & {
  variant?: "primary" | "secondary" | "tertiary" | "destructive";
  size?: "xs" | "sm" | "md" | "lg";
  icon?: React.ReactNode;
};

const VARIANT = {
  primary: "bg-[var(--accent)] text-[var(--on-accent)] hover:bg-[var(--accent-hover)] active:bg-[var(--accent-pressed)]",
  secondary:
    "bg-[var(--surface)] text-[var(--ink)] shadow-[inset_0_0_0_1px_var(--line-strong)] hover:bg-[var(--surface-2)] active:bg-[var(--surface-3)]",
  tertiary: "text-[var(--accent)] hover:bg-[var(--accent-tint)]",
  destructive: "bg-[var(--critical)] text-white hover:brightness-95 active:brightness-90",
};

const SIZE = {
  xs: "gap-1.5 rounded-[6px] px-2.5 py-1 text-[13.5px] leading-[19px]",
  sm: "gap-1.5 rounded-[8px] px-3.5 py-[7px] text-[13.5px] leading-[19px]",
  md: "gap-2 rounded-[8px] px-[18px] py-[11px] text-[13.5px] leading-[19px]",
  lg: "gap-2 rounded-[10px] px-6 py-[14px] text-[15px] leading-[21px]",
};

export const Button = forwardRef<HTMLButtonElement, ButtonProps>(function Button(
  { className, variant = "primary", size = "md", icon, children, ...rest },
  ref,
) {
  return (
    <button
      ref={ref}
      data-role={variant}
      className={cn(
        "tm-btn inline-flex items-center justify-center font-medium outline-none disabled:opacity-50 [&>svg]:size-[22px]",
        VARIANT[variant],
        SIZE[size],
        className,
      )}
      {...rest}
    >
      {icon}
      {children}
    </button>
  );
});
TSX

cat > src/components/ui/input.tsx <<'TSX'
import { forwardRef } from "react";
import { cn } from "@/lib/cn";

export const Input = forwardRef<HTMLInputElement, React.InputHTMLAttributes<HTMLInputElement>>(function Input(
  { className, ...rest },
  ref,
) {
  return (
    <input
      ref={ref}
      className={cn(
        "h-[38px] w-full rounded-[var(--radius-md)] border border-[var(--line-strong)] bg-[var(--surface)] px-[var(--space-3)] text-[var(--text-sm)] text-[var(--ink)] placeholder:text-[var(--ink-3)] focus-visible:shadow-[var(--ring)]",
        className,
      )}
      {...rest}
    />
  );
});
TSX

cat > src/components/ui/card.tsx <<'TSX'
import { cn } from "@/lib/cn";

export function Card({ className, ...rest }: React.HTMLAttributes<HTMLDivElement>) {
  return (
    <div
      className={cn("rounded-[var(--radius-lg)] border border-[var(--line)] bg-[var(--surface)] p-[var(--space-4)]", className)}
      {...rest}
    />
  );
}
TSX

cat > src/components/ui/badge.tsx <<'TSX'
import { cn } from "@/lib/cn";

const TONE = {
  neutral: "bg-[var(--surface-3)] text-[var(--ink-2)]",
  positive: "bg-[var(--positive-tint)] text-[var(--positive)]",
  caution: "bg-[var(--caution-tint)] text-[var(--caution)]",
  critical: "bg-[var(--critical-tint)] text-[var(--critical-strong)]",
};

export function Badge({ tone = "neutral", className, ...rest }: React.HTMLAttributes<HTMLSpanElement> & { tone?: keyof typeof TONE }) {
  return (
    <span
      className={cn("inline-flex h-5 items-center rounded-[var(--radius-sm)] px-[var(--space-2)] text-[var(--text-xs)] font-medium", TONE[tone], className)}
      {...rest}
    />
  );
}
TSX

cat > src/components/ui/ui-kit-index.json <<'JSON'
{
  "kit": "tallowmere-ui",
  "parts": [
    { "name": "Button", "file": "src/components/ui/button.tsx", "family": "actions", "purpose": "Primary, secondary, tertiary and destructive actions", "status": "approved" },
    { "name": "Input", "file": "src/components/ui/input.tsx", "family": "forms", "purpose": "Single-line text field", "status": "approved" },
    { "name": "Card", "file": "src/components/ui/card.tsx", "family": "surfaces", "purpose": "White surface with a hairline", "status": "approved" },
    { "name": "Badge", "file": "src/components/ui/badge.tsx", "family": "feedback", "purpose": "Short status word", "status": "approved" }
  ]
}
JSON

# ---------------------------------------------------------------- files that use the kit Button

kit_user() { # path name title size variant label
  {
    printf 'import { Button } from "@/components/ui/button";\n'
    printf 'import { Card } from "@/components/ui/card";\n\n'
    printf 'export function %s({ onNext }: { onNext?: () => void }) {\n' "$2"
    printf '  return (\n    <Card className="flex items-center justify-between gap-[var(--space-4)]">\n'
    printf '      <div className="flex flex-col gap-[var(--space-1)]">\n'
    printf '        <h2 className="text-[var(--text-md)] font-semibold text-[var(--ink)]">%s</h2>\n' "$3"
    printf '        <p className="text-[var(--text-sm)] text-[var(--ink-2)]">It takes about two minutes.</p>\n'
    printf '      </div>\n'
    printf '      <Button size="%s" variant="%s" onClick={onNext}>\n        %s\n      </Button>\n' "$4" "$5" "$6"
    printf '    </Card>\n  );\n}\n'
  } > "$1"
}

kit_user src/features/onboarding/GetStarted.tsx GetStarted "Set up your first invoice" lg primary "Get started"
kit_user src/features/billing/UpgradeBanner.tsx UpgradeBanner "You have used 4 of 5 free invoices" lg primary "See plans"
kit_user src/features/invoices/InvoicePreview.tsx InvoicePreview "This is what your client will see" md secondary "Download PDF"
kit_user src/features/settings/ProfileForm.tsx ProfileForm "Business details" md primary "Save changes"
kit_user src/features/banking/ConnectBank.tsx ConnectBank "Connect a bank account" md primary "Connect"
kit_user src/features/clients/ClientImport.tsx ClientImport "Import clients from a spreadsheet" sm secondary "Choose file"

# ---------------------------------------------------------------- hand-made buttons

G1="h-[46px] rounded-[8px] bg-[var(--accent)] px-[18px] text-[13px] font-medium text-white hover:bg-[var(--accent-hover)]"
G2="h-9 rounded-[8px] bg-[var(--accent)] px-[14px] text-[13px] font-medium text-white hover:bg-[var(--accent-hover)]"
G3="h-10 rounded-[8px] border border-[var(--line-strong)] bg-white px-4 text-[13px] font-medium text-[var(--ink)]"
G4="h-8 rounded-[6px] px-[10px] text-[13px] font-medium text-[var(--accent)] hover:bg-[var(--accent-tint)]"
G5="h-[46px] rounded-[8px] bg-[var(--accent)] px-[18px] text-[13px] font-semibold text-white shadow-[0_2px_0_#1E429F,0_6px_14px_rgba(43,91,215,0.28)]"
G6="h-[38px] rounded-[8px] border border-[var(--line-strong)] bg-white px-[14px] text-[13px] font-medium text-[var(--ink)] hover:bg-[var(--surface-2)]"
G7="h-[34px] rounded-[6px] bg-[#EEF1F5] px-3 text-[12.5px] font-medium text-[var(--ink)]"
G8="h-11 rounded-[8px] border border-[var(--critical)] px-4 text-[13px] font-medium text-[var(--critical)]"
G9="h-[46px] rounded-[8px] bg-[var(--critical)] px-[18px] text-[13px] font-medium text-white"
G10="h-[38px] px-2 text-[13px] font-medium text-[var(--accent)] underline underline-offset-2"
G11="h-[30px] rounded-full border border-[var(--line)] px-3 text-[12px] text-[var(--ink-2)]"
G12="h-[52px] rounded-[10px] bg-[var(--accent)] px-6 text-[15px] font-semibold text-white"
G13="h-14 w-full rounded-[12px] bg-[var(--accent)] px-7 text-[16px] font-semibold text-white"
G14="size-10 rounded-[8px] text-[var(--ink-2)] hover:bg-[var(--surface-2)]"

PLACES=".stray-places.tmp"
: > "$PLACES"
CUR=""

open_file() { # path name heading
  CUR="$1"
  {
    printf 'import { useState } from "react";\n\n'
    printf 'type Props = { busy?: boolean; onDone?: () => void };\n\n'
    printf 'export function %s({ busy = false, onDone }: Props) {\n' "$2"
    printf '  const [open, setOpen] = useState(false);\n'
    printf '  return (\n'
    printf '    <div className="flex flex-wrap items-center gap-[var(--space-3)]" data-open={open}>\n'
    printf '      <h3 className="mr-auto text-[var(--text-md)] font-semibold text-[var(--ink)]">%s</h3>\n' "$3"
  } > "$CUR"
}

btn() { # group label
  local cls line
  eval "cls=\$G$1"
  if [ "$1" = 14 ]; then
    printf '      <button type="button" aria-label="%s" className="%s" onClick={() => setOpen(!open)}>⋯</button>\n' "$2" "$cls" >> "$CUR"
  else
    printf '      <button type="button" disabled={busy} className="%s" onClick={onDone}>%s</button>\n' "$cls" "$2" >> "$CUR"
  fi
  line="$(awk 'END { print NR }' "$CUR")"
  printf '%s|%s:%s|%s\n' "$1" "$CUR" "$line" "$2" >> "$PLACES"
}

note() { # a line of ordinary markup between buttons
  printf '      <span className="text-[var(--text-xs)] text-[var(--ink-2)]">%s</span>\n' "$1" >> "$CUR"
}

close_file() {
  printf '    </div>\n  );\n}\n' >> "$CUR"
}

open_file src/features/invoices/InvoiceToolbar.tsx InvoiceToolbar "Invoice"
note "Draft saved a moment ago"
btn 1 "Send invoice"
close_file

open_file src/features/invoices/InvoiceEditor.tsx InvoiceEditor "Edit invoice"
btn 3 "Preview"
note "Line items"
note "Totals"
btn 1 "Save draft"
btn 9 "Delete invoice"
close_file

open_file src/features/invoices/InvoiceList.tsx InvoiceList "Invoices"
btn 11 "Overdue"
note "Sorted by due date"
btn 2 "New invoice"
close_file

open_file src/features/invoices/InvoiceRow.tsx InvoiceRow "Invoice row"
note "Client and amount"
btn 4 "Duplicate"
btn 14 "More"
close_file

open_file src/features/invoices/SendInvoiceModal.tsx SendInvoiceModal "Send this invoice?"
note "It goes to the client's billing address."
btn 12 "Send now"
close_file

open_file src/features/expenses/ExpenseForm.tsx ExpenseForm "Expense"
note "Category and VAT"
btn 1 "Add expense"
btn 9 "Delete expense"
close_file

open_file src/features/expenses/ExpenseList.tsx ExpenseList "Expenses"
btn 11 "Uncategorised"
btn 2 "New expense"
close_file

open_file src/features/expenses/ExpenseRow.tsx ExpenseRow "Expense row"
btn 4 "Split"
close_file

open_file src/features/expenses/ReceiptUpload.tsx ReceiptUpload "Receipt"
note "JPG, PNG or PDF"
btn 3 "Choose file"
close_file

open_file src/features/clients/ClientForm.tsx ClientForm "Client"
note "Name, address, payment terms"
btn 1 "Save client"
btn 8 "Archive client"
close_file

open_file src/features/clients/ClientList.tsx ClientList "Clients"
btn 2 "Add client"
close_file

open_file src/features/clients/ClientRow.tsx ClientRow "Client row"
note "Balance owed"
btn 4 "Statement"
close_file

open_file src/features/reports/ReportHeader.tsx ReportHeader "Profit and loss"
btn 1 "Run report"
close_file

open_file src/features/reports/ReportFilters.tsx ReportFilters "Filters"
note "This tax year"
btn 7 "Reset"
btn 6 "Export CSV"
close_file

open_file src/features/banking/BankFeed.tsx BankFeed "Bank feed"
note "Last synced this morning"
btn 10 "Manage accounts"
btn 2 "Sync now"
close_file

open_file src/features/banking/TransactionRow.tsx TransactionRow "Transaction"
btn 4 "Match"
btn 14 "Transaction actions"
close_file

open_file src/features/banking/ReconcilePanel.tsx ReconcilePanel "Reconcile"
note "3 lines left"
btn 6 "Skip"
close_file

open_file src/features/banking/ReconcileModal.tsx ReconcileModal "Match these two?"
btn 12 "Confirm match"
close_file

open_file src/features/settings/TaxSettings.tsx TaxSettings "VAT"
note "Standard rate"
btn 3 "Edit rates"
close_file

open_file src/features/settings/TeamSettings.tsx TeamSettings "Team"
btn 6 "Invite"
close_file

open_file src/features/settings/DangerZone.tsx DangerZone "Close this account"
note "This cannot be undone after 30 days."
btn 8 "Close account"
close_file

open_file src/features/settings/DeleteAccountModal.tsx DeleteAccountModal "Close the account?"
note "Your accountant will lose access too."
btn 12 "Yes, close it"
close_file

open_file src/features/dashboard/DashboardHero.tsx DashboardHero "Good morning"
note "2 invoices are overdue"
btn 5 "Create invoice"
close_file

open_file src/features/dashboard/QuickActions.tsx QuickActions "Quick actions"
btn 7 "Record payment"
btn 10 "View all"
close_file

open_file src/features/auth/SignIn.tsx SignIn "Sign in to Tallowmere"
note "Email and password"
btn 13 "Sign in"
close_file

open_file src/features/auth/SignUp.tsx SignUp "Start your books"
note "No card needed"
note "Email, password, business name"
btn 13 "Create account"
close_file

open_file src/features/layout/TopBar.tsx TopBar "Tallowmere"
btn 14 "Search"
close_file

# ---------------------------------------------------------------- inventory of the hand-made buttons

group_row() { # id height padx label radius fill
  local n
  n="$(awk -F'|' -v g="$1" '$1 == g { c++ } END { print c + 0 }' "$PLACES")"
  printf '| G%s | %s | %s | %s | %s | %s | %s |\n' "$1" "$2" "$3" "$4" "$5" "$6" "$n"
}

{
  printf '# Hand-made buttons, grouped by look\n\n'
  printf 'Every `<button>` outside `src/components/ui/`, grouped by what it looks like. 38 places, 14 looks.\n'
  printf 'Heights are computed heights at 100%% zoom, measured in the running app on 2026-12-08.\n\n'
  printf 'G1 to G11 each have a kit Button they could be, and are on the review page\n'
  printf '(`design/review/buttons.html`). G12 to G14 have no kit Button at their size and are not on it.\n\n'
  printf '## The kit Button, as it renders\n\n'
  printf '| Size | Height | Height with a leading icon | Label |\n|---|---|---|---|\n'
  printf '| xs | 27px | 30px | 13.5px, 500 |\n'
  printf '| sm | 33px | 36px | 13.5px, 500 |\n'
  printf '| md | 41px | 44px | 13.5px, 500 |\n'
  printf '| lg | 49px | 50px | 15px, 500 |\n\n'
  printf 'Places that use the kit Button: 6. `size="lg"` is used in 2 of them\n'
  printf '(`src/features/onboarding/GetStarted.tsx`, `src/features/billing/UpgradeBanner.tsx`).\n\n'
  printf '## Groups\n\n'
  printf '| Group | Height | Padding left/right | Label | Radius | Fill | Places |\n|---|---|---|---|---|---|---|\n'
  group_row 1 46px 18px "13px, 500" 8px "accent, white label"
  group_row 2 36px 14px "13px, 500" 8px "accent, white label"
  group_row 3 40px 16px "13px, 500" 8px "white, 1px line-strong border"
  group_row 4 32px 10px "13px, 500" 6px "none, accent label, accent-tint on hover"
  group_row 5 46px 18px "13px, 600" 8px "accent, white label, raised: hard 2px edge and a soft blue shadow"
  group_row 6 38px 14px "13px, 500" 8px "white, 1px line-strong border"
  group_row 7 34px 12px "12.5px, 500" 6px "grey #EEF1F5"
  group_row 8 44px 16px "13px, 500" 8px "none, 1px critical border, critical label"
  group_row 9 46px 18px "13px, 500" 8px "critical, white label"
  group_row 10 38px 8px "13px, 500" none "none, accent label, underlined"
  group_row 11 30px 12px "12px, 400" pill "none, 1px line border"
  group_row 12 52px 24px "15px, 600" 10px "accent, white label"
  group_row 13 56px 28px "16px, 600" 12px "accent, white label, full width"
  group_row 14 "40px by 40px" none "icon only" 8px "none, surface-2 on hover"
  printf '\n## Places\n'
  for g in 1 2 3 4 5 6 7 8 9 10 11 12 13 14; do
    printf '\n### G%s\n\n' "$g"
    awk -F'|' -v g="$g" '$1 == g { printf "- `%s` \"%s\"\n", $2, $3 }' "$PLACES"
  done
} > design/stray-groups.md

rm -f "$PLACES"

# ---------------------------------------------------------------- the old Figma export

cat > design/figma-buttons.json <<'JSON'
{
  "file": "Tallowmere UI (first designs)",
  "page": "Buttons",
  "exported": "2026-09-30",
  "sizes": [
    {
      "name": "Button/xs",
      "height": 32,
      "paddingLeft": 10,
      "paddingRight": 10,
      "gap": 6,
      "cornerRadius": 6,
      "icon": 14,
      "label": { "fontFamily": "Inter", "fontSize": 13, "fontWeight": 500, "lineHeight": 18 }
    },
    {
      "name": "Button/sm",
      "height": 38,
      "paddingLeft": 14,
      "paddingRight": 14,
      "gap": 6,
      "cornerRadius": 8,
      "icon": 16,
      "label": { "fontFamily": "Inter", "fontSize": 13, "fontWeight": 500, "lineHeight": 18 }
    },
    {
      "name": "Button/md",
      "height": 46,
      "paddingLeft": 18,
      "paddingRight": 18,
      "gap": 8,
      "cornerRadius": 8,
      "icon": 18,
      "label": { "fontFamily": "Inter", "fontSize": 13, "fontWeight": 500, "lineHeight": 18 }
    }
  ],
  "roles": {
    "primary": {
      "default": { "fill": "#2B5BD7", "label": "#FFFFFF" },
      "hover": { "fill": "#244EBD", "label": "#FFFFFF" },
      "pressed": { "fill": "#1E429F", "label": "#FFFFFF" }
    },
    "secondary": {
      "default": { "fill": "#FFFFFF", "stroke": "#C9CFD8", "label": "#1B2330" },
      "hover": { "fill": "#F1F3F6", "stroke": "#C9CFD8", "label": "#1B2330" },
      "pressed": { "fill": "#E6E9EE", "stroke": "#C9CFD8", "label": "#1B2330" }
    },
    "tertiary": {
      "default": { "fill": null, "label": "#2B5BD7" },
      "hover": { "fill": "#E7EEFC", "label": "#2B5BD7" },
      "pressed": { "fill": "#D5E1FA", "label": "#244EBD" }
    },
    "destructive": {
      "default": { "fill": "#E5484D", "label": "#FFFFFF" },
      "hover": { "fill": "#DC3D43", "label": "#FFFFFF" },
      "pressed": { "fill": "#CD2B31", "label": "#FFFFFF" }
    }
  },
  "otherFrames": [
    {
      "name": "raised primary (exploration)",
      "height": 46,
      "fill": "#2B5BD7",
      "label": "#FFFFFF",
      "effects": [
        { "type": "DROP_SHADOW", "x": 0, "y": 2, "blur": 0, "color": "#1E429F" },
        { "type": "DROP_SHADOW", "x": 0, "y": 6, "blur": 14, "color": "rgba(43,91,215,0.28)" }
      ]
    },
    {
      "name": "icon + label spacing",
      "note": "icon sits left of the label, gap as per size"
    }
  ]
}
JSON

# ---------------------------------------------------------------- the owner's rulings

cat > design/rulings.json <<'JSON'
{
  "page": "design/review/buttons.html",
  "saved": "2026-12-09",
  "values": "kit = the kit Button is right; stray = the hand-made one is right; design = neither, see note",
  "rulings": [
    { "pair": 1, "group": "G1", "kit": "Button md primary", "ruling": "stray", "note": "stray label is right. 13. kit's 13.5 looks off everywhere, same for every size" },
    { "pair": 2, "group": "G2", "kit": "Button sm primary", "ruling": "stray", "note": "this should just be sm" },
    { "pair": 3, "group": "G3", "kit": "Button md secondary", "ruling": "stray", "note": "sm as well really. 40 isn't a size" },
    { "pair": 4, "group": "G4", "kit": "Button xs tertiary", "ruling": "stray", "note": "" },
    { "pair": 5, "group": "G5", "kit": "Button md primary", "ruling": "kit", "note": "love the shadow but not now" },
    { "pair": 6, "group": "G6", "kit": "Button sm secondary", "ruling": "stray", "note": "yes. sm" },
    { "pair": 7, "group": "G7", "kit": "Button sm secondary", "ruling": "kit", "note": "grey fill looks dated" },
    { "pair": 8, "group": "G8", "kit": "Button md destructive", "ruling": "kit", "note": "filled for anything that deletes" },
    { "pair": 9, "group": "G9", "kit": "Button md destructive", "ruling": "stray", "note": "same label thing as 1" },
    { "pair": 10, "group": "G10", "kit": "Button sm tertiary", "ruling": "design", "note": "neither. figma tertiary, no underline" },
    { "pair": 11, "group": "G11", "kit": "Button xs secondary", "ruling": "design", "note": "these are filter chips not buttons, leave them out of this" }
  ]
}
JSON

# ---------------------------------------------------------------- the review page the rulings came from

pair_row() { # pair group kitlabel kitstyle straystyle where
  printf '    <tr data-pair="%s">\n      <th>%s<small>%s</small></th>\n' "$1" "$1" "$2"
  printf '      <td class="side" data-side="kit"><button style="%s">%s</button><small>%s</small></td>\n' "$4" "$6" "$3"
  printf '      <td class="side" data-side="stray"><button style="%s">%s</button><small>hand-made, %s</small></td>\n' "$5" "$6" "$2"
  printf '      <td class="side" data-side="design">Neither</td>\n'
  printf '      <td><input type="text" placeholder="note" aria-label="Note for pair %s"></td>\n    </tr>\n' "$1"
}

KIT_MD="height:41px;padding:0 18px;border-radius:8px;font:500 13.5px/19px Inter;border:0"
KIT_SM="height:33px;padding:0 14px;border-radius:8px;font:500 13.5px/19px Inter;border:0"
KIT_XS="height:27px;padding:0 10px;border-radius:6px;font:500 13.5px/19px Inter;border:0"
P_FILL="background:#2B5BD7;color:#fff"
S_FILL="background:#fff;color:#1B2330;box-shadow:inset 0 0 0 1px #C9CFD8"
T_FILL="background:none;color:#2B5BD7"
D_FILL="background:#E5484D;color:#fff"

{
  cat <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Buttons: kit or hand-made?</title>
<style>
  body { font: 14px/1.5 Inter, system-ui, sans-serif; color: #1B2330; background: #F7F8FA; margin: 32px; }
  table { border-collapse: collapse; width: 100%; background: #fff; }
  th, td { border-bottom: 1px solid #DFE3E9; padding: 16px; text-align: left; vertical-align: middle; }
  small { display: block; color: #566074; font-weight: 400; }
  .side { cursor: pointer; }
  .side.picked { outline: 2px solid #2B5BD7; outline-offset: -2px; }
  input { width: 100%; height: 32px; border: 1px solid #C9CFD8; border-radius: 6px; padding: 0 8px; }
  #out { margin-top: 24px; white-space: pre; font: 12px/1.5 ui-monospace, monospace; }
</style>
</head>
<body>
<h1>Buttons: kit or hand-made?</h1>
<p>Click the side that is right for each pair, add a note if you want, then press "Copy rulings".</p>
<table>
  <thead><tr><th>Pair</th><th>Kit Button</th><th>Hand-made</th><th>Neither</th><th>Note</th></tr></thead>
  <tbody>
HTML
  pair_row 1 G1 "Button md primary" "$KIT_MD;$P_FILL" "height:46px;padding:0 18px;border-radius:8px;font:500 13px/18px Inter;border:0;$P_FILL" "Send invoice"
  pair_row 2 G2 "Button sm primary" "$KIT_SM;$P_FILL" "height:36px;padding:0 14px;border-radius:8px;font:500 13px/18px Inter;border:0;$P_FILL" "New invoice"
  pair_row 3 G3 "Button md secondary" "$KIT_MD;$S_FILL" "height:40px;padding:0 16px;border-radius:8px;font:500 13px/18px Inter;border:1px solid #C9CFD8;background:#fff;color:#1B2330" "Preview"
  pair_row 4 G4 "Button xs tertiary" "$KIT_XS;$T_FILL" "height:32px;padding:0 10px;border-radius:6px;font:500 13px/18px Inter;border:0;$T_FILL" "Duplicate"
  pair_row 5 G5 "Button md primary" "$KIT_MD;$P_FILL" "height:46px;padding:0 18px;border-radius:8px;font:600 13px/18px Inter;border:0;$P_FILL;box-shadow:0 2px 0 #1E429F,0 6px 14px rgba(43,91,215,.28)" "Create invoice"
  pair_row 6 G6 "Button sm secondary" "$KIT_SM;$S_FILL" "height:38px;padding:0 14px;border-radius:8px;font:500 13px/18px Inter;border:1px solid #C9CFD8;background:#fff;color:#1B2330" "Export CSV"
  pair_row 7 G7 "Button sm secondary" "$KIT_SM;$S_FILL" "height:34px;padding:0 12px;border-radius:6px;font:500 12.5px/18px Inter;border:0;background:#EEF1F5;color:#1B2330" "Record payment"
  pair_row 8 G8 "Button md destructive" "$KIT_MD;$D_FILL" "height:44px;padding:0 16px;border-radius:8px;font:500 13px/18px Inter;border:1px solid #E5484D;background:none;color:#E5484D" "Close account"
  pair_row 9 G9 "Button md destructive" "$KIT_MD;$D_FILL" "height:46px;padding:0 18px;border-radius:8px;font:500 13px/18px Inter;border:0;$D_FILL" "Delete invoice"
  pair_row 10 G10 "Button sm tertiary" "$KIT_SM;$T_FILL" "height:38px;padding:0 8px;font:500 13px/18px Inter;border:0;$T_FILL;text-decoration:underline" "View all"
  pair_row 11 G11 "Button xs secondary" "$KIT_XS;$S_FILL" "height:30px;padding:0 12px;border-radius:999px;font:400 12px/18px Inter;border:1px solid #DFE3E9;background:none;color:#566074" "Overdue"
  cat <<'HTML'
  </tbody>
</table>
<p><button id="copy" style="height:38px;padding:0 14px;border-radius:8px;border:0;background:#2B5BD7;color:#fff;font:500 13px/18px Inter">Copy rulings</button></p>
<div id="out"></div>
<script>
  document.querySelectorAll(".side").forEach(function (cell) {
    cell.addEventListener("click", function () {
      cell.parentElement.querySelectorAll(".side").forEach(function (c) { c.classList.remove("picked"); });
      cell.classList.add("picked");
    });
  });
  document.getElementById("copy").addEventListener("click", function () {
    var rulings = [];
    document.querySelectorAll("tr[data-pair]").forEach(function (row) {
      var picked = row.querySelector(".picked");
      rulings.push({ pair: Number(row.dataset.pair), ruling: picked ? picked.dataset.side : null, note: row.querySelector("input").value });
    });
    var text = JSON.stringify({ rulings: rulings }, null, 2);
    document.getElementById("out").textContent = text;
    if (navigator.clipboard) navigator.clipboard.writeText(text);
  });
</script>
</body>
</html>
HTML
} > design/review/buttons.html
