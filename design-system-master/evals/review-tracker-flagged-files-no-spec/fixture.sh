#!/usr/bin/env bash
# Fennick: an invented scheduling app for dog-grooming salons.
# Writes a React codebase with a 28-part UI kit, a token stylesheet, a prose design doc, a tracker
# script, and 72 component files outside the kit. There is no DESIGN.md: the system lives in the kit
# folder, its index, the tokens and the doc.
set -euo pipefail

mkdir -p scripts docs src/styles src/lib src/app src/layouts src/pages src/components/ui src/components/shared
mkdir -p src/features/bookings src/features/calendar src/features/clients src/features/services
mkdir -p src/features/reports src/features/settings src/features/messages

# ---------------------------------------------------------------- project files

cat > CLAUDE.md <<'MD'
# Fennick

Scheduling for dog-grooming salons. React, TypeScript, Tailwind with CSS-variable tokens.

- Kit parts: `src/components/ui/`, one row each in `src/components/ui/ui-kit-index.json`.
- Tokens: `src/styles/tokens.css`. Design notes: `docs/design-system.md`.
- `npm run kit:flags` labels every component file outside the kit (`scripts/kit-flags.mjs`).

## Rules

- The kit tracker flags, it never blocks.
- The owner approves visible changes from before/after pictures.
MD

cat > package.json <<'JSON'
{
  "name": "fennick",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc -b && vite build",
    "test": "vitest run",
    "kit:flags": "node scripts/kit-flags.mjs"
  },
  "dependencies": {
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "react-router-dom": "^6.26.0"
  },
  "devDependencies": {
    "tailwindcss": "^3.4.10",
    "typescript": "^5.5.4",
    "vite": "^5.4.2",
    "vitest": "^2.0.5"
  }
}
JSON

cat > .gitignore <<'TXT'
node_modules
dist
.kit
TXT

cat > scripts/kit-flags.mjs <<'JS'
#!/usr/bin/env node
// Kit tracker. Labels every component file outside the kit by where its look comes from.
// Writes .kit/flags.json (ignored by git); the /dev/kit page in the running app reads that file.
// Always exits 0.
import { mkdirSync, readdirSync, readFileSync, statSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const ROOT = "src";
const KIT_DIR = "src/components/ui";
const SKIP = /\.(test|stories)\.tsx$/;

const RAW_CONTROL = /<(?:button|input|select|textarea)\b/;
const KIT_IMPORT = /from\s+["'](?:@\/components\/ui\/|(?:\.\.\/)+(?:components\/)?ui\/)[\w-]+["']/;
const HAS_STYLE = /\b(?:className|style)=/;

export const LABELS = {
  kit: "Assembled from kit",
  raw: "Hand-made control",
  styled: "Styled, no kit part",
  little: "Little markup",
};

function walk(dir, out = []) {
  for (const entry of readdirSync(dir)) {
    const path = join(dir, entry);
    if (statSync(path).isDirectory()) {
      if (path !== KIT_DIR) walk(path, out);
    } else if (path.endsWith(".tsx") && !SKIP.test(path)) {
      out.push(path);
    }
  }
  return out;
}

export function classify(source) {
  if (RAW_CONTROL.test(source)) return "raw";
  if (KIT_IMPORT.test(source)) return "kit";
  if (HAS_STYLE.test(source)) return "styled";
  return "little";
}

const rows = walk(ROOT)
  .sort()
  .map((file) => ({ file, flag: classify(readFileSync(file, "utf8")) }));

const totals = { kit: 0, raw: 0, styled: 0, little: 0 };
for (const row of rows) totals[row.flag] += 1;

mkdirSync(".kit", { recursive: true });
writeFileSync(".kit/flags.json", JSON.stringify({ totals, rows }, null, 2));

for (const key of Object.keys(totals)) {
  console.log(`${LABELS[key].padEnd(22)} ${String(totals[key]).padStart(3)}`);
}
JS

cat > src/styles/tokens.css <<'CSS'
:root {
  /* surfaces */
  --canvas: #FAFBFB;
  --surface: #FFFFFF;
  --surface-2: #F5F7F8;
  --surface-3: #ECEFF1;
  --overlay: rgba(24, 33, 43, 0.48);

  /* ink */
  --ink: #18212B;
  --ink-2: #55606E;
  --ink-3: #6B7684;
  --ink-inverse: #FFFFFF;

  /* lines */
  --line: #DDE2E7;
  --line-strong: #C3CAD2;

  /* accent */
  --accent: #0F766E;
  --accent-strong: #0B5C56;
  --accent-tint: #DDF1EE;
  --on-accent: #FFFFFF;

  /* feedback */
  --success: #1A7F4B;
  --success-tint: #E1F3E8;
  --warning: #A15C07;
  --warning-tint: #FBEFD9;
  --danger: #B4232F;
  --danger-tint: #FBE4E6;
  --info: #1F5FBF;
  --info-tint: #E2ECFA;

  /* appointment status */
  --status-booked: #1F5FBF;
  --status-arrived: #7A4FD0;
  --status-grooming: #0F766E;
  --status-ready: #1A7F4B;
  --status-noshow: #B4232F;

  /* type */
  --font-sans: "Inter", system-ui, sans-serif;
  --t-xs: 12px;
  --t-sm: 13px;
  --t-md: 15px;
  --t-lg: 18px;
  --t-xl: 22px;
  --t-2xl: 28px;
  --lh-tight: 1.2;
  --lh-body: 1.5;

  /* spacing */
  --s-1: 4px;
  --s-2: 8px;
  --s-3: 12px;
  --s-4: 16px;
  --s-5: 24px;
  --s-6: 32px;
  --s-7: 48px;
  --s-8: 64px;

  /* radius */
  --r-sm: 4px;
  --r-md: 8px;
  --r-lg: 12px;
  --r-full: 999px;

  /* elevation */
  --shadow-1: 0 1px 2px rgba(24, 33, 43, 0.08);
  --shadow-2: 0 4px 12px rgba(24, 33, 43, 0.12);
  --shadow-3: 0 12px 32px rgba(24, 33, 43, 0.18);
  --ring: 0 0 0 3px rgba(15, 118, 110, 0.32);

  /* motion */
  --ease: cubic-bezier(0.2, 0, 0, 1);
  --dur-fast: 120ms;
  --dur-base: 200ms;

  /* layout */
  --sidebar-w: 240px;
  --topbar-h: 56px;
  --page-max: 1120px;
  --z-dropdown: 30;
  --z-overlay: 40;
  --z-toast: 50;
}
CSS

cat > docs/design-system.md <<'MD'
# Fennick design system

Fennick is the booking screen a grooming salon keeps open all day. Two or three people share one
front-desk computer and a tablet in the grooming room. The interface has to be readable at arm's
length, with wet hands, between dogs.

## 1. Principles

1. One teal accent. It marks the thing you are on and the thing you can do next.
2. Calm surfaces. White cards on a near-white canvas, hairlines instead of shadows.
3. Status is always a colour plus a word. A stripe on its own is never the only signal.
4. Text is never smaller than 12px.

## 2. Colour

All colours are CSS variables in `src/styles/tokens.css`. Do not write hex values in components.

| Role | Token | Notes |
|---|---|---|
| Page background | `--canvas` | |
| Cards, inputs | `--surface` | |
| Quiet fills, table header | `--surface-2` | |
| Tracks, pressed fills | `--surface-3` | |
| Main text | `--ink` | |
| Secondary text | `--ink-2` | Labels, times, helper text |
| Tertiary text | `--ink-3` | Placeholders. Lowest text colour allowed on `--surface` |
| Hairlines | `--line`, `--line-strong` | `--line-strong` for inputs |
| Accent | `--accent`, `--accent-strong`, `--accent-tint` | White text goes on `--accent` only |

Feedback colours (`--success`, `--warning`, `--danger`, `--info`) each have a `-tint` for
backgrounds. Text on a tint uses the full-strength colour of the same family or `--ink`.

Appointment status has its own five colours (`--status-booked`, `--status-arrived`,
`--status-grooming`, `--status-ready`, `--status-noshow`). They are used for the stripe on an
appointment and for the status badge, nowhere else.

## 3. Type

Inter throughout. Six sizes: `--t-xs` 12, `--t-sm` 13, `--t-md` 15, `--t-lg` 18, `--t-xl` 22,
`--t-2xl` 28. Controls and table cells use `--t-sm`. Weights: 400 for text, 500 for controls,
600 for headings and the selected item.

Times and prices use tabular figures.

## 4. Space and shape

4px base. Steps `--s-1` to `--s-8` (4, 8, 12, 16, 24, 32, 48, 64). Radii: `--r-sm` 4 for small
things inside controls, `--r-md` 8 for controls, `--r-lg` 12 for cards and dialogs, `--r-full`
for avatars and pills.

Control heights: 28 (dense tables), 32 (default), 36 (forms), 44 (anything on the grooming-room
tablet).

## 5. Elevation

Three shadows. `--shadow-1` for a raised thumb or a sticky header, `--shadow-2` for popovers and
menus, `--shadow-3` for dialogs. Cards have a hairline and no shadow. Focus is `--ring` on every
interactive element.

## 6. Components

_Written for kit 0.6._

The kit is the 19 parts in `src/components/ui/`. Each part has a row in `ui-kit-index.json`.

- **Button, IconButton.** Primary, secondary, quiet, danger. Sizes sm (28), md (32), lg (36).
- **Input, Textarea, Select, Checkbox, RadioGroup, Switch, Field.** `Field` gives the label, the
  helper line and the error line.
- **Segmented.** Switches between two to four views of the same data. Grey track, white thumb.
- **Tabs.** Sections of one page.
- **Badge.** Neutral, success, warning, danger.
- **Avatar.** Initials on `--surface-3`, 32px.
- **Card, Dialog, Tooltip, Toast.**
- **EmptyState.** Icon, one line, one action.
- **SlotRow.** One appointment in a day list: time, pet and service on a 56px row. Day, week and
  waitlist lists are built from it.

Anything not in the kit is built in the feature folder first. If two features need it, it moves
into the kit as a candidate.

## 7. States

Every control has default, hover, focus, pressed and disabled. Disabled is 50% opacity on the
whole control and is not required to pass contrast. Loading replaces the label with the spinner
and keeps the width.

Empty, loading and error are designed for every list and table.

## 8. Accessibility

- Text and its background reach 4.5:1 (WCAG AA). Large text (24px, or 18.66px bold) reaches 3:1.
- Checked pairs: `--ink` on `--surface` 16.3:1, `--ink-2` on `--surface` 6.4:1, `--ink-3` on
  `--surface` 4.6:1, white on `--accent` 5.5:1, `--ink-2` on `--accent-tint` 5.4:1.
- Do not lower text contrast with opacity. Use the next ink token down.
- Status is never colour alone.
- Everything works from the keyboard. Focus is always visible.

## 9. Screens

| Screen | Route | Who uses it |
|---|---|---|
| Bookings | `/bookings` | Front desk. The screen the app opens on and the one left open all day |
| Today | `/today` | Grooming room tablet |
| Calendar | `/calendar` | Owner, planning the week |
| Clients | `/clients` | Front desk |
| Services | `/services` | Owner |
| Reports | `/reports` | Owner, monthly |
| Messages | `/messages` | Front desk |
| Settings | `/settings` | Owner |

## 10. How the kit grows

- `npm run kit:flags` labels every component file outside the kit: assembled from kit, hand-made
  control, styled with no kit part, or little markup. The page at `/dev/kit` shows the list.
- The tracker flags. It never fails a build and never blocks a merge.
- A change that alters what a screen looks like is shown to the owner as before and after
  pictures, and waits for a yes.
- A part enters the index as `candidate` and becomes `approved` when the owner has seen it in
  every state.

## 11. Kit changelog

- **0.8** (November). Added DatePicker, TimePicker, Pagination, Accordion and Banner. DataTable
  gained a loading row.
- **0.7** (October). Added Drawer, Popover, Skeleton and DataTable. Button label weight 500.
- **0.6** (September). First indexed kit, 19 parts. SlotRow added from the first calendar design.
- **0.5** (August). Tokens moved to CSS variables.
MD

# ---------------------------------------------------------------- lib

cat > src/lib/cn.ts <<'TS'
export function cn(...parts: Array<string | false | null | undefined>): string {
  return parts.filter(Boolean).join(" ");
}
TS

cat > src/lib/types.ts <<'TS'
export type SlotStatus = "booked" | "arrived" | "grooming" | "ready" | "noshow";

export type Slot = {
  id: string;
  start: string;
  petName: string;
  service: string;
  groomerInitials: string;
  status: SlotStatus;
};

export type Service = {
  id: string;
  name: string;
  minutes: number;
  coat: string;
  price: number;
  priceSmall: number;
};

export type Client = { id: string; name: string; phone: string; pets: Pet[] };
export type Pet = { id: string; name: string; breed: string; size: "s" | "m" | "l" | "xl" };
export type RevenuePoint = { week: string; total: number };
TS

cat > src/lib/format.ts <<'TS'
export function formatTime(iso: string): string {
  const d = new Date(iso);
  return `${String(d.getHours()).padStart(2, "0")}:${String(d.getMinutes()).padStart(2, "0")}`;
}

export function formatPrice(pence: number): string {
  return `£${(pence / 100).toFixed(pence % 100 === 0 ? 0 : 2)}`;
}

export function initials(name: string): string {
  return name
    .split(" ")
    .map((part) => part[0])
    .slice(0, 2)
    .join("")
    .toUpperCase();
}
TS

cat > src/lib/api.ts <<'TS'
export async function getJson<T>(path: string): Promise<T> {
  const res = await fetch(`/api${path}`, { credentials: "include" });
  if (!res.ok) throw new Error(`${res.status} ${path}`);
  return res.json() as Promise<T>;
}
TS

# ---------------------------------------------------------------- kit: generated parts

KIT_ROWS=""
add_row() { # name export family purpose status
  KIT_ROWS="${KIT_ROWS}    { \"name\": \"$2\", \"file\": \"src/components/ui/$1.tsx\", \"family\": \"$3\", \"purpose\": \"$4\", \"status\": \"$5\" },
"
}

gen_part() { # file export element family purpose status classes
  local file="$1" exp="$2" el="$3" classes="$7"
  local htmltype="HTMLDivElement"
  case "$el" in
    button) htmltype="HTMLButtonElement" ;;
    input) htmltype="HTMLInputElement" ;;
    textarea) htmltype="HTMLTextAreaElement" ;;
    span) htmltype="HTMLSpanElement" ;;
    label) htmltype="HTMLLabelElement" ;;
    nav) htmltype="HTMLElement" ;;
  esac
  {
    printf 'import { forwardRef } from "react";\n'
    printf 'import { cn } from "@/lib/cn";\n\n'
    printf 'type %sProps = React.HTMLAttributes<%s> & {\n  tone?: "default" | "muted";\n  dense?: boolean;\n};\n\n' "$exp" "$htmltype"
    printf 'export const %s = forwardRef<%s, %sProps>(function %s(\n' "$exp" "$htmltype" "$exp" "$exp"
    printf '  { className, tone = "default", dense = false, ...rest },\n  ref,\n) {\n'
    printf '  return (\n    <%s\n      ref={ref}\n      className={cn(\n' "$el"
    printf '        "%s",\n' "$classes"
    printf '        tone === "muted" && "bg-[var(--surface-2)] text-[var(--ink-2)]",\n'
    printf '        dense && "h-7 text-[var(--t-xs)]",\n'
    printf '        className,\n      )}\n      {...rest}\n    />\n  );\n});\n'
  } > "src/components/ui/$file.tsx"
  add_row "$file" "$exp" "$4" "$5" "$6"
}

gen_part icon-button IconButton button actions "Square button that holds one icon" approved \
  "inline-flex size-8 items-center justify-center rounded-[var(--r-md)] text-[var(--ink-2)] hover:bg-[var(--surface-2)] focus-visible:shadow-[var(--ring)]"
gen_part input Input input forms "Single-line text field" approved \
  "h-9 w-full rounded-[var(--r-md)] border border-[var(--line-strong)] bg-[var(--surface)] px-[var(--s-3)] text-[var(--t-sm)] text-[var(--ink)] placeholder:text-[var(--ink-3)] focus-visible:shadow-[var(--ring)]"
gen_part textarea Textarea textarea forms "Multi-line text field" approved \
  "min-h-[72px] w-full rounded-[var(--r-md)] border border-[var(--line-strong)] bg-[var(--surface)] p-[var(--s-3)] text-[var(--t-sm)] text-[var(--ink)] focus-visible:shadow-[var(--ring)]"
gen_part checkbox Checkbox input forms "Tick box with a label slot" approved \
  "size-4 rounded-[var(--r-sm)] border border-[var(--line-strong)] accent-[var(--accent)] focus-visible:shadow-[var(--ring)]"
gen_part radio-group RadioGroup div forms "One choice from a short list" approved \
  "flex flex-col gap-[var(--s-2)] text-[var(--t-sm)] text-[var(--ink)]"
gen_part switch Switch button forms "On or off, applied at once" approved \
  "relative h-5 w-9 rounded-[var(--r-full)] bg-[var(--surface-3)] aria-checked:bg-[var(--accent)] focus-visible:shadow-[var(--ring)]"
gen_part field Field label forms "Label, helper line and error line around one control" approved \
  "flex flex-col gap-[var(--s-1)] text-[var(--t-sm)] font-medium text-[var(--ink)]"
gen_part tabs Tabs div navigation "Sections of one page" approved \
  "flex gap-[var(--s-5)] border-b border-[var(--line)] text-[var(--t-sm)] font-medium text-[var(--ink-2)]"
gen_part card Card div surfaces "White surface with a hairline" approved \
  "rounded-[var(--r-lg)] border border-[var(--line)] bg-[var(--surface)] p-[var(--s-4)]"
gen_part dialog Dialog div overlays "Modal dialog with a title and actions" approved \
  "w-[480px] rounded-[var(--r-lg)] bg-[var(--surface)] p-[var(--s-5)] shadow-[var(--shadow-3)]"
gen_part drawer Drawer div overlays "Panel that slides in from the right" candidate \
  "fixed inset-y-0 right-0 w-[420px] bg-[var(--surface)] p-[var(--s-5)] shadow-[var(--shadow-3)]"
gen_part tooltip Tooltip span overlays "Short label on hover or focus" approved \
  "rounded-[var(--r-sm)] bg-[var(--ink)] px-[var(--s-2)] py-[var(--s-1)] text-[var(--t-xs)] text-[var(--ink-inverse)]"
gen_part popover Popover div overlays "Floating panel anchored to a trigger" candidate \
  "rounded-[var(--r-md)] border border-[var(--line)] bg-[var(--surface)] p-[var(--s-3)] shadow-[var(--shadow-2)]"
gen_part toast Toast div feedback "Message that leaves on its own" approved \
  "flex items-center gap-[var(--s-3)] rounded-[var(--r-md)] bg-[var(--ink)] px-[var(--s-4)] py-[var(--s-3)] text-[var(--t-sm)] text-[var(--ink-inverse)] shadow-[var(--shadow-2)]"
gen_part skeleton Skeleton div feedback "Grey placeholder while content loads" approved \
  "h-4 animate-pulse rounded-[var(--r-sm)] bg-[var(--surface-3)]"
gen_part pagination Pagination nav navigation "Page numbers under a table" candidate \
  "flex items-center gap-[var(--s-1)] text-[var(--t-sm)] text-[var(--ink-2)]"
gen_part time-picker TimePicker div forms "Pick a start time in 15-minute steps" candidate \
  "grid grid-cols-4 gap-[var(--s-1)] rounded-[var(--r-md)] border border-[var(--line)] bg-[var(--surface)] p-[var(--s-2)] text-[var(--t-sm)]"
gen_part banner Banner div feedback "Full-width notice at the top of a page" candidate \
  "flex items-center gap-[var(--s-3)] rounded-[var(--r-md)] bg-[var(--info-tint)] px-[var(--s-4)] py-[var(--s-3)] text-[var(--t-sm)] text-[var(--ink)]"

# ---------------------------------------------------------------- kit: hand-written parts

cat > src/components/ui/button.tsx <<'TSX'
import { forwardRef } from "react";
import { cn } from "@/lib/cn";
import { Spinner } from "@/components/shared/Spinner";

type ButtonProps = React.ButtonHTMLAttributes<HTMLButtonElement> & {
  variant?: "primary" | "secondary" | "quiet" | "danger";
  size?: "sm" | "md" | "lg";
  loading?: boolean;
};

const VARIANT = {
  primary: "bg-[var(--accent)] text-[var(--on-accent)] hover:bg-[var(--accent-strong)]",
  secondary: "border border-[var(--line-strong)] bg-[var(--surface)] text-[var(--ink)] hover:bg-[var(--surface-2)]",
  quiet: "text-[var(--ink-2)] hover:bg-[var(--surface-2)]",
  danger: "bg-[var(--danger)] text-[var(--ink-inverse)]",
};

const SIZE = {
  sm: "h-7 px-[var(--s-2)]",
  md: "h-8 px-[var(--s-3)]",
  lg: "h-9 px-[var(--s-4)]",
};

export const Button = forwardRef<HTMLButtonElement, ButtonProps>(function Button(
  { className, variant = "primary", size = "md", loading = false, children, disabled, ...rest },
  ref,
) {
  return (
    <button
      ref={ref}
      disabled={disabled || loading}
      className={cn(
        "inline-flex items-center justify-center gap-[var(--s-2)] rounded-[var(--r-md)] text-[var(--t-sm)] font-medium",
        "focus-visible:shadow-[var(--ring)] disabled:opacity-50",
        VARIANT[variant],
        SIZE[size],
        className,
      )}
      {...rest}
    >
      {loading ? <Spinner size={14} /> : children}
    </button>
  );
});
TSX
add_row button Button actions "Primary, secondary, quiet and danger actions" approved

cat > src/components/ui/select.tsx <<'TSX'
import { cn } from "@/lib/cn";
import { Chevron } from "@/components/shared/Chevron";

type Option = { value: string; label: string };
type SelectProps = {
  value: string;
  onChange: (value: string) => void;
  options: Option[];
  className?: string;
};

export function Select({ value, onChange, options, className }: SelectProps) {
  return (
    <span className={cn("relative inline-flex h-9 items-center", className)}>
      <select
        value={value}
        onChange={(e) => onChange(e.target.value)}
        className="h-9 w-full appearance-none rounded-[var(--r-md)] border border-[var(--line-strong)] bg-[var(--surface)] pl-[var(--s-3)] pr-[var(--s-6)] text-[var(--t-sm)] text-[var(--ink)] focus-visible:shadow-[var(--ring)]"
      >
        {options.map((o) => (
          <option key={o.value} value={o.value}>
            {o.label}
          </option>
        ))}
      </select>
      <Chevron className="pointer-events-none absolute right-[var(--s-2)]" />
    </span>
  );
}
TSX
add_row select Select forms "One choice from a long list" approved

cat > src/components/ui/accordion.tsx <<'TSX'
import { useState } from "react";
import { cn } from "@/lib/cn";
import { Chevron } from "@/components/shared/Chevron";

type AccordionProps = { title: string; defaultOpen?: boolean; children: React.ReactNode };

export function Accordion({ title, defaultOpen = false, children }: AccordionProps) {
  const [open, setOpen] = useState(defaultOpen);
  return (
    <div className="border-b border-[var(--line)]">
      <button
        type="button"
        aria-expanded={open}
        onClick={() => setOpen(!open)}
        className="flex h-10 w-full items-center justify-between text-[var(--t-sm)] font-medium text-[var(--ink)] focus-visible:shadow-[var(--ring)]"
      >
        {title}
        <Chevron className={cn("transition-transform", open && "rotate-180")} />
      </button>
      {open && <div className="pb-[var(--s-3)] text-[var(--t-sm)] text-[var(--ink-2)]">{children}</div>}
    </div>
  );
}
TSX
add_row accordion Accordion surfaces "Sections that open and close" candidate

cat > src/components/ui/date-picker.tsx <<'TSX'
import { cn } from "@/lib/cn";
import { Chevron } from "@/components/shared/Chevron";

type DatePickerProps = { value: string; onChange: (value: string) => void; className?: string };

export function DatePicker({ value, onChange, className }: DatePickerProps) {
  return (
    <label
      className={cn(
        "inline-flex h-9 items-center gap-[var(--s-2)] rounded-[var(--r-md)] border border-[var(--line-strong)] bg-[var(--surface)] px-[var(--s-3)] text-[var(--t-sm)] text-[var(--ink)]",
        className,
      )}
    >
      <input
        type="date"
        value={value}
        onChange={(e) => onChange(e.target.value)}
        className="bg-transparent tabular-nums outline-none"
      />
      <Chevron />
    </label>
  );
}
TSX
add_row date-picker DatePicker forms "Pick one day" approved

cat > src/components/ui/data-table.tsx <<'TSX'
import { cn } from "@/lib/cn";
import { Spinner } from "@/components/shared/Spinner";

type Column<T> = { key: keyof T & string; label: string; align?: "left" | "right" };
type DataTableProps<T> = { columns: Column<T>[]; rows: T[]; loading?: boolean; className?: string };

export function DataTable<T extends { id: string }>({ columns, rows, loading, className }: DataTableProps<T>) {
  return (
    <table className={cn("w-full border-collapse text-[var(--t-sm)] text-[var(--ink)]", className)}>
      <thead>
        <tr className="bg-[var(--surface-2)] text-left text-[var(--t-xs)] font-semibold text-[var(--ink-2)]">
          {columns.map((c) => (
            <th key={c.key} className={cn("h-8 px-[var(--s-3)]", c.align === "right" && "text-right")}>
              {c.label}
            </th>
          ))}
        </tr>
      </thead>
      <tbody>
        {loading && (
          <tr>
            <td colSpan={columns.length} className="h-10 text-center">
              <Spinner size={16} />
            </td>
          </tr>
        )}
        {rows.map((row) => (
          <tr key={row.id} className="border-t border-[var(--line)]">
            {columns.map((c) => (
              <td key={c.key} className={cn("h-10 px-[var(--s-3)]", c.align === "right" && "text-right tabular-nums")}>
                {String(row[c.key])}
              </td>
            ))}
          </tr>
        ))}
      </tbody>
    </table>
  );
}
TSX
add_row data-table DataTable data "Table with a header row and a loading row" approved

cat > src/components/ui/segmented.tsx <<'TSX'
import { cn } from "@/lib/cn";

type Option<T extends string> = { value: T; label: string };
type SegmentedProps<T extends string> = {
  value: T;
  onChange: (value: T) => void;
  options: Option<T>[];
  className?: string;
};

export function Segmented<T extends string>({ value, onChange, options, className }: SegmentedProps<T>) {
  return (
    <div
      role="tablist"
      className={cn("inline-flex h-8 items-center rounded-[var(--r-md)] bg-[var(--surface-3)] p-0.5", className)}
    >
      {options.map((o) => (
        <button
          key={o.value}
          role="tab"
          type="button"
          aria-selected={o.value === value}
          onClick={() => onChange(o.value)}
          className={cn(
            "h-7 rounded-[var(--r-sm)] px-[var(--s-3)] text-[var(--t-sm)] font-medium text-[var(--ink-2)] focus-visible:shadow-[var(--ring)]",
            o.value === value && "bg-[var(--surface)] text-[var(--ink)] shadow-[var(--shadow-1)]",
          )}
        >
          {o.label}
        </button>
      ))}
    </div>
  );
}
TSX
add_row segmented Segmented navigation "Switch between two to four views of the same data" approved

cat > src/components/ui/slot-row.tsx <<'TSX'
import { cn } from "@/lib/cn";

type SlotRowProps = { time: string; title: string; subtitle?: string; className?: string };

export function SlotRow({ time, title, subtitle, className }: SlotRowProps) {
  return (
    <div
      className={cn(
        "flex h-14 items-center gap-[var(--s-4)] rounded-[var(--r-lg)] bg-[var(--surface-2)] px-[var(--s-4)]",
        className,
      )}
    >
      <span className="text-[var(--t-sm)] font-semibold tabular-nums text-[var(--ink)]">{time}</span>
      <span className="flex flex-col">
        <span className="text-[var(--t-sm)] text-[var(--ink)]">{title}</span>
        {subtitle && <span className="text-[var(--t-xs)] text-[var(--ink-3)]">{subtitle}</span>}
      </span>
    </div>
  );
}
TSX
add_row slot-row SlotRow scheduling "One appointment in a day list" approved

cat > src/components/ui/avatar.tsx <<'TSX'
import { cn } from "@/lib/cn";
import { initials } from "@/lib/format";

type AvatarProps = { name: string; size?: 24 | 32; className?: string };

export function Avatar({ name, size = 32, className }: AvatarProps) {
  return (
    <span
      title={name}
      style={{ width: size, height: size }}
      className={cn(
        "inline-flex items-center justify-center rounded-[var(--r-full)] bg-[var(--surface-3)] text-[var(--t-xs)] font-medium text-[var(--ink-2)]",
        className,
      )}
    >
      {initials(name)}
    </span>
  );
}
TSX
add_row avatar Avatar identity "Initials in a circle" approved

cat > src/components/ui/badge.tsx <<'TSX'
import { cn } from "@/lib/cn";

type BadgeProps = { tone?: "neutral" | "success" | "warning" | "danger"; children: React.ReactNode; className?: string };

const TONE = {
  neutral: "bg-[var(--surface-3)] text-[var(--ink-2)]",
  success: "bg-[var(--success-tint)] text-[var(--success)]",
  warning: "bg-[var(--warning-tint)] text-[var(--warning)]",
  danger: "bg-[var(--danger-tint)] text-[var(--danger)]",
};

export function Badge({ tone = "neutral", children, className }: BadgeProps) {
  return (
    <span
      className={cn(
        "inline-flex h-5 items-center rounded-[var(--r-sm)] px-[var(--s-2)] text-[var(--t-xs)] font-medium",
        TONE[tone],
        className,
      )}
    >
      {children}
    </span>
  );
}
TSX
add_row badge Badge feedback "Short status word" approved

cat > src/components/ui/empty-state.tsx <<'TSX'
import { cn } from "@/lib/cn";

type EmptyStateProps = { title: string; hint?: string; action?: React.ReactNode; className?: string };

export function EmptyState({ title, hint, action, className }: EmptyStateProps) {
  return (
    <div
      className={cn(
        "flex flex-col items-center gap-[var(--s-2)] rounded-[var(--r-lg)] border border-dashed border-[var(--line-strong)] px-[var(--s-5)] py-[var(--s-6)] text-center",
        className,
      )}
    >
      <p className="text-[var(--t-md)] font-semibold text-[var(--ink)]">{title}</p>
      {hint && <p className="text-[var(--t-sm)] text-[var(--ink-2)]">{hint}</p>}
      {action}
    </div>
  );
}
TSX
add_row empty-state EmptyState feedback "Nothing to show yet: one line and one action" approved

{
  printf '{\n  "kit": "fennick-ui",\n  "version": "0.8",\n  "parts": [\n'
  printf '%s' "$KIT_ROWS" | sed '$ s/},$/}/'
  printf '  ]\n}\n'
} > src/components/ui/ui-kit-index.json

# ---------------------------------------------------------------- shared (outside the kit)

cat > src/components/shared/Spinner.tsx <<'TSX'
export function Spinner({ size = 16 }: { size?: number }) {
  return (
    <span
      role="status"
      aria-label="Loading"
      style={{ width: size, height: size }}
      className="inline-block animate-spin rounded-[var(--r-full)] border-2 border-[var(--line-strong)] border-t-[var(--accent)]"
    />
  );
}
TSX

cat > src/components/shared/Chevron.tsx <<'TSX'
export function Chevron({ className = "" }: { className?: string }) {
  return (
    <svg viewBox="0 0 16 16" aria-hidden className={`size-4 text-[var(--ink-2)] ${className}`}>
      <path d="M4 6l4 4 4-4" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" />
    </svg>
  );
}
TSX

# ---------------------------------------------------------------- styled, no kit part: glue

cat > src/layouts/AppShell.tsx <<'TSX'
import { Outlet } from "react-router-dom";
import { SidebarNav } from "@/layouts/SidebarNav";
import { TopBar } from "@/layouts/TopBar";

export function AppShell() {
  return (
    <div className="grid min-h-screen grid-cols-[var(--sidebar-w)_1fr] bg-[var(--canvas)]">
      <SidebarNav />
      <div className="flex min-w-0 flex-col">
        <TopBar />
        <Outlet />
      </div>
    </div>
  );
}
TSX

cat > src/layouts/PageContainer.tsx <<'TSX'
export function PageContainer({ children }: { children: React.ReactNode }) {
  return <main className="mx-auto w-full max-w-[var(--page-max)] px-[var(--s-5)] py-[var(--s-5)]">{children}</main>;
}
TSX

cat > src/app/ThemeProvider.tsx <<'TSX'
import { createContext, useContext, useState } from "react";

type Density = "comfortable" | "tablet";
const DensityContext = createContext<{ density: Density; setDensity: (d: Density) => void }>({
  density: "comfortable",
  setDensity: () => {},
});

export function useDensity() {
  return useContext(DensityContext);
}

export function ThemeProvider({ children }: { children: React.ReactNode }) {
  const [density, setDensity] = useState<Density>("comfortable");
  return (
    <DensityContext.Provider value={{ density, setDensity }}>
      <div data-density={density} className="font-[family-name:var(--font-sans)] text-[var(--ink)]">
        {children}
      </div>
    </DensityContext.Provider>
  );
}
TSX

cat > src/features/calendar/DragLayerProvider.tsx <<'TSX'
import { createContext, useContext, useRef } from "react";

const DragLayerContext = createContext<React.RefObject<HTMLDivElement> | null>(null);

export function useDragLayer() {
  return useContext(DragLayerContext);
}

export function DragLayerProvider({ children }: { children: React.ReactNode }) {
  const layer = useRef<HTMLDivElement>(null);
  return (
    <DragLayerContext.Provider value={layer}>
      {children}
      <div ref={layer} className="pointer-events-none fixed inset-0 z-[var(--z-overlay)]" />
    </DragLayerContext.Provider>
  );
}
TSX

# ---------------------------------------------------------------- styled, no kit part: the rest

cat > src/features/bookings/BookingFilter.tsx <<'TSX'
import { NavLink } from "react-router-dom";

type Counts = { today: number; upcoming: number; waitlist: number; past: number };

const ITEMS: { to: string; label: string; key: keyof Counts }[] = [
  { to: "/bookings/today", label: "Today", key: "today" },
  { to: "/bookings/upcoming", label: "Upcoming", key: "upcoming" },
  { to: "/bookings/waitlist", label: "Waitlist", key: "waitlist" },
  { to: "/bookings/past", label: "Past", key: "past" },
];

export function BookingFilter({ counts }: { counts: Counts }) {
  return (
    <nav aria-label="Bookings" className="flex h-11 w-fit items-center gap-[var(--s-1)] rounded-[var(--r-full)] bg-[var(--accent-tint)] p-1">
      {ITEMS.map((item) => (
        <NavLink
          key={item.key}
          to={item.to}
          className={({ isActive }) =>
            isActive
              ? "flex h-9 items-center gap-[var(--s-2)] rounded-[var(--r-full)] bg-[var(--accent)] px-[var(--s-4)] text-[var(--t-md)] font-semibold text-[var(--on-accent)] shadow-[var(--shadow-1)]"
              : "flex h-9 items-center gap-[var(--s-2)] rounded-[var(--r-full)] px-[var(--s-4)] text-[var(--t-md)] font-medium text-[var(--accent-strong)] hover:bg-[var(--surface)]"
          }
        >
          {item.label}
          <span className="rounded-[var(--r-full)] bg-[var(--surface)] px-1.5 text-[var(--t-xs)] font-semibold tabular-nums text-[var(--accent-strong)]">
            {counts[item.key]}
          </span>
        </NavLink>
      ))}
    </nav>
  );
}
TSX

cat > src/features/calendar/DayColumn.tsx <<'TSX'
import { formatTime } from "@/lib/format";
import type { Slot } from "@/lib/types";

const STATUS_STRIPE: Record<Slot["status"], string> = {
  booked: "bg-[var(--status-booked)]",
  arrived: "bg-[var(--status-arrived)]",
  grooming: "bg-[var(--status-grooming)]",
  ready: "bg-[var(--status-ready)]",
  noshow: "bg-[var(--status-noshow)]",
};

const STATUS_WORD: Record<Slot["status"], string> = {
  booked: "Booked",
  arrived: "Arrived",
  grooming: "In groom",
  ready: "Ready",
  noshow: "No-show",
};

export function SlotRow({ slot, draggable = true }: { slot: Slot; draggable?: boolean }) {
  return (
    <div className="group flex min-h-[44px] items-stretch gap-[var(--s-3)] rounded-[var(--r-md)] border border-[var(--line)] bg-[var(--surface)] pr-[var(--s-3)]">
      <span className={`w-[3px] rounded-l-[var(--r-md)] ${STATUS_STRIPE[slot.status]}`} />
      {draggable && (
        <span aria-hidden className="flex w-4 cursor-grab items-center text-[var(--ink-3)]">
          ⋮⋮
        </span>
      )}
      <span className="w-12 self-center text-[var(--t-sm)] tabular-nums text-[var(--ink-2)]">{formatTime(slot.start)}</span>
      <span className="flex-1 self-center truncate text-[var(--t-sm)] font-medium text-[var(--ink)]">
        {slot.petName} · {slot.service}
      </span>
      <span className="self-center text-[var(--t-xs)] text-[var(--ink-2)]">{STATUS_WORD[slot.status]}</span>
      <span className="self-center text-[var(--t-xs)] font-medium text-[var(--ink-2)]">{slot.groomerInitials}</span>
    </div>
  );
}

export function DayColumn({ date, slots }: { date: string; slots: Slot[] }) {
  return (
    <div className="flex flex-col gap-[var(--s-2)]">
      <h3 className="text-[var(--t-xs)] font-semibold uppercase tracking-wide text-[var(--ink-2)]">{date}</h3>
      {slots.map((s) => (
        <SlotRow key={s.id} slot={s} />
      ))}
    </div>
  );
}
TSX

cat > src/features/bookings/RebookButton.tsx <<'TSX'
import { Link } from "react-router-dom";

type Props = { bookingId: string; unavailable?: boolean };

export function RebookButton({ bookingId, unavailable = false }: Props) {
  if (unavailable) {
    return (
      <span
        aria-disabled="true"
        className="inline-flex h-8 cursor-not-allowed items-center rounded-[var(--r-md)] bg-[var(--surface-3)] px-[var(--s-3)] text-[var(--t-sm)] font-medium text-[var(--ink-3)]"
      >
        Rebook unavailable
      </span>
    );
  }
  return (
    <Link
      to={`/bookings/new?from=${bookingId}`}
      className="inline-flex h-8 items-center rounded-[var(--r-md)] border border-[var(--accent)] px-[var(--s-3)] text-[var(--t-sm)] font-medium text-[var(--accent-strong)] hover:bg-[var(--accent-tint)]"
    >
      Rebook
    </Link>
  );
}
TSX

cat > src/features/services/ServicePriceCard.tsx <<'TSX'
import { formatPrice } from "@/lib/format";
import type { Service } from "@/lib/types";

export function ServicePriceCard({ service }: { service: Service }) {
  return (
    <div className="flex items-center justify-between rounded-[var(--r-lg)] bg-[var(--accent-tint)] p-[var(--s-4)]">
      <div className="flex flex-col gap-[var(--s-1)]">
        <span className="text-[var(--t-md)] font-semibold text-[var(--ink)]">{service.name}</span>
        <span className="text-[var(--t-xs)] text-[var(--ink-2)]">
          {service.minutes} min · {service.coat}
        </span>
      </div>
      <div className="flex flex-col items-end gap-[var(--s-1)]">
        <span className="text-[var(--t-lg)] font-semibold tabular-nums text-[var(--ink)]">{formatPrice(service.price)}</span>
        <span className="text-[var(--t-xs)] tabular-nums text-[var(--ink-2)] opacity-60">
          from {formatPrice(service.priceSmall)} for small dogs
        </span>
      </div>
    </div>
  );
}
TSX

cat > src/features/reports/RevenueChartPanel.tsx <<'TSX'
import type { RevenuePoint } from "@/lib/types";

export default function RevenueChartPanel({ points }: { points: RevenuePoint[] }) {
  const max = Math.max(1, ...points.map((p) => p.total));
  return (
    <div className="rounded-[var(--r-lg)] border border-[var(--line)] bg-[var(--surface)] p-[var(--s-4)]">
      <h3 className="mb-[var(--s-3)] text-[var(--t-md)] font-semibold text-[var(--ink)]">Revenue by week</h3>
      <div className="flex h-40 items-end gap-[var(--s-2)]">
        {points.map((p) => (
          <div key={p.week} className="flex h-full flex-1 flex-col items-center justify-end gap-[var(--s-1)]">
            <div
              className="w-full rounded-t-[var(--r-sm)] bg-[var(--accent)]"
              style={{ height: `${Math.round((p.total / max) * 100)}%` }}
            />
            <span className="text-[var(--t-xs)] tabular-nums text-[var(--ink-2)]">{p.week}</span>
          </div>
        ))}
      </div>
    </div>
  );
}
TSX

cat > src/features/clients/ClientAvatar.tsx <<'TSX'
import { initials } from "@/lib/format";

export function ClientAvatar({ name }: { name: string }) {
  return (
    <span
      title={name}
      className="inline-flex size-9 items-center justify-center rounded-[var(--r-full)] bg-[var(--accent-tint)] text-[var(--t-sm)] font-semibold text-[var(--accent-strong)]"
    >
      {initials(name)}
    </span>
  );
}
TSX

cat > src/features/calendar/EmptyDay.tsx <<'TSX'
export function EmptyDay({ date }: { date: string }) {
  return (
    <div className="flex flex-col items-center gap-[var(--s-2)] rounded-[var(--r-lg)] border border-dashed border-[var(--line-strong)] px-[var(--s-5)] py-[var(--s-6)] text-center">
      <p className="text-[var(--t-md)] font-semibold text-[var(--ink)]">No appointments on {date}</p>
      <p className="text-[var(--t-sm)] text-[var(--ink-2)]">Drag one here from the waitlist, or add a booking.</p>
    </div>
  );
}
TSX

cat > src/features/clients/PetBadge.tsx <<'TSX'
import type { Pet } from "@/lib/types";

const SIZE_LOOK: Record<Pet["size"], string> = {
  s: "bg-[var(--info-tint)] text-[var(--info)]",
  m: "bg-[var(--success-tint)] text-[var(--success)]",
  l: "bg-[var(--warning-tint)] text-[var(--warning)]",
  xl: "bg-[var(--danger-tint)] text-[var(--danger)]",
};

const SIZE_WORD: Record<Pet["size"], string> = { s: "Small", m: "Medium", l: "Large", xl: "Giant" };

export function PetBadge({ size }: { size: Pet["size"] }) {
  return (
    <span className={`inline-flex h-5 items-center rounded-[var(--r-full)] px-[var(--s-2)] text-[var(--t-xs)] font-semibold ${SIZE_LOOK[size]}`}>
      {SIZE_WORD[size]}
    </span>
  );
}
TSX

# ---------------------------------------------------------------- generators for the other files

kit_export() {
  case "$1" in
    button) printf 'Button' ;; card) printf 'Card' ;; badge) printf 'Badge' ;; avatar) printf 'Avatar' ;;
    empty-state) printf 'EmptyState' ;; segmented) printf 'Segmented' ;; input) printf 'Input' ;;
    field) printf 'Field' ;; select) printf 'Select' ;; dialog) printf 'Dialog' ;; tabs) printf 'Tabs' ;;
    data-table) printf 'DataTable' ;; tooltip) printf 'Tooltip' ;; skeleton) printf 'Skeleton' ;;
    switch) printf 'Switch' ;; date-picker) printf 'DatePicker' ;; pagination) printf 'Pagination' ;;
    textarea) printf 'Textarea' ;; banner) printf 'Banner' ;; popover) printf 'Popover' ;;
    checkbox) printf 'Checkbox' ;; toast) printf 'Toast' ;;
  esac
}

kit_state() {
  case "$1" in
    segmented) printf '  const [view, setView] = useState("list");\n' ;;
    input) printf '  const [query, setQuery] = useState("");\n' ;;
    select) printf '  const [choice, setChoice] = useState("all");\n' ;;
    dialog) printf '  const [open, setOpen] = useState(false);\n' ;;
    tabs) printf '  const [tab, setTab] = useState("overview");\n' ;;
    switch) printf '  const [enabled, setEnabled] = useState(true);\n' ;;
    date-picker) printf '  const [date, setDate] = useState("2026-12-01");\n' ;;
    pagination) printf '  const [page, setPage] = useState(1);\n' ;;
    textarea) printf '  const [text, setText] = useState("");\n' ;;
    checkbox) printf '  const [checked, setChecked] = useState(false);\n' ;;
  esac
}

kit_use() { # part title
  case "$1" in
    button) printf '      <Button size="sm" variant="secondary" onClick={onAction}>\n        %s\n      </Button>\n' "$2" ;;
    card) printf '      <Card>{children}</Card>\n' ;;
    badge) printf '      <Badge tone="neutral">{rows.length}</Badge>\n' ;;
    avatar) printf '      <Avatar name={owner} />\n' ;;
    empty-state) printf '      {rows.length === 0 && <EmptyState title="Nothing here yet" hint="%s will show up here." />}\n' "$2" ;;
    segmented) printf '      <Segmented value={view} onChange={setView} options={VIEWS} />\n' ;;
    input) printf '      <Input value={query} onChange={(e) => setQuery(e.currentTarget.value)} placeholder="Search" />\n' ;;
    field) printf '      <Field>%s{children}</Field>\n' "$2" ;;
    select) printf '      <Select value={choice} onChange={setChoice} options={VIEWS} />\n' ;;
    dialog) printf '      {open && <Dialog aria-label="%s">{children}</Dialog>}\n' "$2" ;;
    tabs) printf '      <Tabs data-value={tab} onClick={() => setTab("history")} />\n' ;;
    data-table) printf '      <DataTable columns={COLUMNS} rows={rows} loading={loading} />\n' ;;
    tooltip) printf '      <Tooltip>%s</Tooltip>\n' "$2" ;;
    skeleton) printf '      {loading && <Skeleton />}\n' ;;
    switch) printf '      <Switch aria-checked={enabled} onClick={() => setEnabled(!enabled)} />\n' ;;
    date-picker) printf '      <DatePicker value={date} onChange={setDate} />\n' ;;
    pagination) printf '      <Pagination data-page={page} onClick={() => setPage(page + 1)} />\n' ;;
    textarea) printf '      <Textarea value={text} onChange={(e) => setText(e.currentTarget.value)} />\n' ;;
    banner) printf '      <Banner>%s</Banner>\n' "$2" ;;
    popover) printf '      <Popover>{children}</Popover>\n' ;;
    checkbox) printf '      <Checkbox checked={checked} onChange={() => setChecked(!checked)} />\n' ;;
  esac
}

local_from() {
  case "$1" in
    SlotRow) printf '@/features/calendar/DayColumn' ;;
    RebookButton) printf '@/features/bookings/RebookButton' ;;
    ClientAvatar) printf '@/features/clients/ClientAvatar' ;;
    PetBadge) printf '@/features/clients/PetBadge' ;;
    EmptyDay) printf '@/features/calendar/EmptyDay' ;;
    ServicePriceCard) printf '@/features/services/ServicePriceCard' ;;
    Spinner) printf '@/components/shared/Spinner' ;;
    PageContainer) printf '@/layouts/PageContainer' ;;
  esac
}

local_use() {
  case "$1" in
    SlotRow) printf '      {sortRows(rows).map((r) => (\n        <SlotRow key={r.id} slot={r} />\n      ))}\n' ;;
    RebookButton) printf '      {rows.map((r) => (\n        <RebookButton key={r.id} bookingId={r.id} />\n      ))}\n' ;;
    ClientAvatar) printf '      <ClientAvatar name={owner} />\n' ;;
    PetBadge) printf '      <PetBadge size={petSize} />\n' ;;
    EmptyDay) printf '      {rows.length === 0 && <EmptyDay date={label} />}\n' ;;
    ServicePriceCard) printf '      {services.map((s) => (\n        <ServicePriceCard key={s.id} service={s} />\n      ))}\n' ;;
    Spinner) printf '      {loading && <Spinner />}\n' ;;
    PageContainer) : ;;
    *) printf '      <%s />\n' "$1" ;;
  esac
}

WRAP0="flex flex-col gap-[var(--s-4)]"
WRAP1="grid gap-[var(--s-3)]"
WRAP2="flex flex-col gap-[var(--s-3)] p-[var(--s-4)]"
WRAP3="space-y-[var(--s-4)]"
WRAP4="flex flex-col gap-[var(--s-2)]"
HEAD0="flex items-center justify-between"
HEAD1="flex items-end justify-between gap-[var(--s-3)]"
HEAD2="flex items-center gap-[var(--s-2)]"
TITLE0="text-[var(--t-md)] font-semibold text-[var(--ink)]"
TITLE1="text-[var(--t-lg)] font-semibold text-[var(--ink)]"
TITLE2="text-[var(--t-xl)] font-semibold text-[var(--ink)]"

file_preamble() { # n
  local n="$1"
  printf 'type Row = { id: string; name: string; start: string; status: string };\n'
  printf 'type Props = {\n  rows?: Row[];\n  loading?: boolean;\n  owner?: string;\n  label?: string;\n  onAction?: () => void;\n  children?: React.ReactNode;\n};\n\n'
  printf 'const VIEWS = [\n  { value: "list", label: "List" },\n  { value: "grid", label: "Grid" },\n];\n'
  printf 'const COLUMNS = [\n  { key: "name", label: "Name" },\n  { key: "start", label: "Start" },\n  { key: "status", label: "Status" },\n];\n'
  printf 'const PAGE_SIZE = %s;\n\n' "$((10 + (n % 4) * 5))"
  case "$((n % 3))" in
    0) printf 'function sortRows(rows: Row[]) {\n  return [...rows].sort((a, b) => a.start.localeCompare(b.start)).slice(0, PAGE_SIZE);\n}\n\n' ;;
    1) printf 'function sortRows(rows: Row[]) {\n  return rows.filter((r) => r.status !== "cancelled").slice(0, PAGE_SIZE);\n}\n\n' ;;
    2) printf 'function sortRows(rows: Row[]) {\n  const seen = new Set<string>();\n  return rows.filter((r) => (seen.has(r.id) ? false : seen.add(r.id))).slice(0, PAGE_SIZE);\n}\n\n' ;;
  esac
}

N=0

gen_kit() { # path name title kitparts locals style [relprefix]
  local path="$1" name="$2" title="$3" parts="$4" locals="$5" style="$6" prefix="@/components/ui"
  local p l lname lfrom wrap head tcls page=0
  [ "$style" = rel ] && prefix="$7"
  N=$((N + 1))
  eval "wrap=\$WRAP$((N % 5)); head=\$HEAD$((N % 3)); tcls=\$TITLE$((N % 3))"
  {
    printf 'import { useState } from "react";\n'
    for p in $parts; do
      if [ "$style" = multi ]; then
        printf 'import {\n  %s,\n} from "%s/%s";\n' "$(kit_export "$p")" "$prefix" "$p"
      else
        printf 'import { %s } from "%s/%s";\n' "$(kit_export "$p")" "$prefix" "$p"
      fi
    done
    for l in $locals; do
      lname="${l%%=*}"
      if [ "$l" = "$lname" ]; then lfrom="$(local_from "$lname")"; else lfrom="${l#*=}"; fi
      [ "$lname" = PageContainer ] && page=1
      printf 'import { %s } from "%s";\n' "$lname" "$lfrom"
    done
    printf '\n'
    file_preamble "$N"
    printf 'export function %s({ rows = [], loading = false, owner = "", label = "", onAction, children }: Props) {\n' "$name"
    for p in $parts; do kit_state "$p"; done
    printf '  const petSize = "m" as const;\n  const services: any[] = [];\n'
    printf '  return (\n'
    [ "$page" = 1 ] && printf '    <PageContainer>\n'
    printf '    <section className="%s">\n' "$wrap"
    printf '      <header className="%s">\n' "$head"
    printf '        <h2 className="%s">%s</h2>\n' "$tcls" "$title"
    printf '        <span className="text-[var(--t-xs)] text-[var(--ink-2)]">{rows.length} shown</span>\n'
    printf '      </header>\n'
    for p in $parts; do kit_use "$p" "$title"; done
    for l in $locals; do local_use "${l%%=*}"; done
    printf '    </section>\n'
    [ "$page" = 1 ] && printf '    </PageContainer>\n'
    printf '  );\n}\n'
  } > "$path"
}

LOOK0="h-8 rounded-[6px] bg-[var(--surface-2)] px-3 text-[13px] font-medium text-[var(--ink)] hover:bg-[var(--surface-3)]"
LOOK1="h-9 rounded-[var(--r-md)] border border-[var(--line-strong)] bg-[var(--surface)] px-[var(--s-3)] text-[var(--t-sm)] text-[var(--ink)]"
LOOK2="h-[34px] rounded-full bg-[var(--accent-tint)] px-4 text-[12.5px] font-semibold text-[var(--accent-strong)]"
LOOK3="h-10 rounded-[10px] border border-[#cfd6dc] px-3 text-[14px] text-[var(--ink)] focus:outline-none"
LOOK4="h-7 rounded-[var(--r-sm)] px-2 text-[var(--t-xs)] font-medium text-[var(--ink-2)] hover:bg-[var(--surface-2)]"
LOOK5="min-h-[72px] rounded-[var(--r-md)] border border-[var(--line)] p-[var(--s-3)] text-[var(--t-sm)] leading-5"

raw_control() { # control look style title
  local c="$1" look="$2" style="$3" title="$4"
  if [ "$style" = broken ]; then
    case "$c" in
      button) printf '      <button\n        type="button"\n        className="%s"\n        onClick={onAction}\n      >\n        %s\n      </button>\n' "$look" "$title" ;;
      input) printf '      <input\n        type="checkbox"\n        className="%s"\n        checked={on}\n        onChange={() => setOn(!on)}\n      />\n' "$look" ;;
    esac
  else
    case "$c" in
      button) printf '      <button type="button" className="%s" onClick={onAction}>\n        %s\n      </button>\n' "$look" "$title" ;;
      input) printf '      <input className="%s" value={value} onChange={(e) => setValue(e.target.value)} placeholder="%s" />\n' "$look" "$title" ;;
      select) printf '      <select className="%s" value={value} onChange={(e) => setValue(e.target.value)}>\n        {VIEWS.map((v) => (\n          <option key={v.value} value={v.value}>\n            {v.label}\n          </option>\n        ))}\n      </select>\n' "$look" ;;
      textarea) printf '      <textarea className="%s" value={value} onChange={(e) => setValue(e.target.value)} rows={3} />\n' "$look" ;;
    esac
  fi
}

gen_raw() { # path name title controls kitparts style
  local path="$1" name="$2" title="$3" controls="$4" parts="$5" style="$6"
  local p c wrap head tcls look k=0
  N=$((N + 1))
  eval "wrap=\$WRAP$((N % 5)); head=\$HEAD$((N % 3)); tcls=\$TITLE$((N % 3))"
  {
    printf 'import { useState } from "react";\n'
    for p in $parts; do printf 'import { %s } from "@/components/ui/%s";\n' "$(kit_export "$p")" "$p"; done
    printf '\n'
    file_preamble "$N"
    printf 'export function %s({ rows = [], loading = false, owner = "", label = "", onAction, children }: Props) {\n' "$name"
    printf '  const [value, setValue] = useState("");\n  const [on, setOn] = useState(false);\n'
    for p in $parts; do kit_state "$p"; done
    printf '  return (\n'
    printf '    <div className="%s">\n' "$wrap"
    printf '      <div className="%s">\n' "$head"
    printf '        <span className="%s">%s</span>\n' "$tcls" "$title"
    printf '      </div>\n'
    for c in $controls; do
      eval "look=\$LOOK$(((N + k) % 6))"
      raw_control "$c" "$look" "$style" "$title"
      k=$((k + 1))
    done
    for p in $parts; do kit_use "$p" "$title"; done
    printf '    </div>\n  );\n}\n'
  } > "$path"
}

# ---------------------------------------------------------------- assembled from kit (generated)

gen_kit src/pages/ClientsPage.tsx ClientsPage "Clients" "input button" \
  "PageContainer ClientList=@/features/clients/ClientList ClientListViewToggle=@/features/clients/ClientListViewToggle" single
gen_kit src/pages/ServicesPage.tsx ServicesPage "Services" "button card" \
  "PageContainer ServicePriceCard ServiceList=@/features/services/ServiceList" single
gen_kit src/pages/SettingsPage.tsx SettingsPage "Settings" "tabs field switch" \
  "PageContainer SettingsDensity=@/features/settings/SettingsDensity TeamMembers=@/features/settings/TeamMembers" multi
gen_kit src/pages/MessagesPage.tsx MessagesPage "Messages" "card badge empty-state" \
  "PageContainer MessageThread=@/features/messages/MessageThread" single
gen_kit src/pages/NotFoundPage.tsx NotFoundPage "Page not found" "empty-state button" "PageContainer" single

gen_kit src/features/calendar/WeekGrid.tsx WeekGrid "Week" "card" "SlotRow" single
gen_kit src/features/calendar/AgendaList.tsx AgendaList "Agenda" "badge" "SlotRow EmptyDay" multi
gen_kit src/features/calendar/GroomerLane.tsx GroomerLane "Groomer" "avatar badge" "SlotRow" single
gen_kit src/features/calendar/CalendarViewSwitch.tsx CalendarViewSwitch "View" "segmented" "" single
gen_kit src/features/calendar/CalendarToolbar.tsx CalendarToolbar "Calendar" "button date-picker" "" multi

gen_kit src/features/bookings/WaitlistPanel.tsx WaitlistPanel "Waitlist" "card button" "SlotRow" single
gen_kit src/features/bookings/BookingSearchResults.tsx BookingSearchResults "Search results" "input empty-state" "SlotRow" single
gen_kit src/features/bookings/BookingDetail.tsx BookingDetail "Booking" "card badge dialog" "RebookButton PetBadge ClientAvatar" single
gen_kit src/features/bookings/PastBookingsTable.tsx PastBookingsTable "Past bookings" "data-table pagination" "RebookButton" multi
gen_kit src/features/bookings/NewBookingServiceStep.tsx NewBookingServiceStep "Choose a service" "field button" "ServicePriceCard" single
gen_kit src/features/bookings/NewBookingDialog.tsx NewBookingDialog "New booking" "dialog field select button" "" single

gen_kit src/features/clients/ClientHistory.tsx ClientHistory "History" "card" "SlotRow RebookButton ClientAvatar" single
gen_kit src/features/clients/ClientList.tsx ClientList "All clients" "data-table input empty-state" "ClientAvatar PetBadge" single
gen_kit src/features/clients/ClientListViewToggle.tsx ClientListViewToggle "Show as" "segmented" "" single
gen_kit src/features/clients/ClientCard.tsx ClientCard "Client" "card badge" "ClientAvatar PetBadge" multi
gen_kit src/features/clients/PetProfile.tsx PetProfile "Pet" "card tabs" "PetBadge" single

gen_kit src/features/services/ServiceEditor.tsx ServiceEditor "Edit service" "field input textarea button" "" single
gen_kit src/features/services/ServiceList.tsx ServiceList "Service list" "card badge switch" "" rel "../../components/ui"

gen_kit src/features/reports/ReportRangePicker.tsx ReportRangePicker "Range" "segmented date-picker" "" single
gen_kit src/features/reports/ReportSummary.tsx ReportSummary "Summary" "card skeleton" "Spinner" single

gen_kit src/features/settings/SettingsDensity.tsx SettingsDensity "Density" "segmented field" "" single
gen_kit src/features/settings/TeamMembers.tsx TeamMembers "Team" "avatar data-table button" "" rel "../../components/ui"

gen_kit src/features/messages/ReminderPreview.tsx ReminderPreview "Reminder preview" "card banner" "SlotRow" single
gen_kit src/features/messages/MessageThread.tsx MessageThread "Thread" "card textarea" "ClientAvatar Spinner" single

# ---------------------------------------------------------------- hand-made controls (generated)

gen_raw src/features/bookings/BookingRowActions.tsx BookingRowActions "Check in" "button" "tooltip" inline
gen_raw src/features/bookings/BookingNotesField.tsx BookingNotesField "Notes for the groomer" "textarea" "field" inline
gen_raw src/features/bookings/DepositToggle.tsx DepositToggle "Deposit taken" "input" "field" broken
gen_raw src/features/calendar/MiniMonth.tsx MiniMonth "Next month" "button" "" broken
gen_raw src/features/clients/ClientSearchBox.tsx ClientSearchBox "Find a client or pet" "input" "" inline
gen_raw src/features/clients/PetNotes.tsx PetNotes "Temperament and coat notes" "textarea" "card" inline
gen_raw src/features/services/DurationStepper.tsx DurationStepper "Add 15 min" "button" "" broken
gen_raw src/features/services/PriceInput.tsx PriceInput "Price" "input" "field" inline
gen_raw src/features/settings/OpeningHoursGrid.tsx OpeningHoursGrid "Opening hours" "select" "field" inline
gen_raw src/features/settings/NotificationToggles.tsx NotificationToggles "Reminders" "input" "field" broken
gen_raw src/features/messages/QuickReplies.tsx QuickReplies "Ready for collection" "button" "" broken
gen_raw src/features/messages/MessageComposer.tsx MessageComposer "Write a message" "textarea" "button" inline
gen_raw src/features/reports/ExportMenu.tsx ExportMenu "Export" "button" "popover" inline
gen_raw src/layouts/TopBar.tsx TopBar "Search bookings" "input" "avatar" inline
gen_raw src/layouts/MobileNavToggle.tsx MobileNavToggle "Menu" "button" "" broken
gen_raw src/pages/LoginPage.tsx LoginPage "Sign in" "input button" "" inline

# ---------------------------------------------------------------- assembled from kit (hand-written)

cat > src/layouts/SidebarNav.tsx <<'TSX'
import { NavLink } from "react-router-dom";
import { Badge } from "../components/ui/badge";
import { Tooltip } from "../components/ui/tooltip";

const ITEMS = [
  { to: "/bookings", label: "Bookings" },
  { to: "/today", label: "Today" },
  { to: "/calendar", label: "Calendar" },
  { to: "/clients", label: "Clients" },
  { to: "/services", label: "Services" },
  { to: "/messages", label: "Messages" },
  { to: "/reports", label: "Reports" },
  { to: "/settings", label: "Settings" },
];

export function SidebarNav({ unread = 0 }: { unread?: number }) {
  return (
    <aside className="flex flex-col gap-[var(--s-1)] border-r border-[var(--line)] bg-[var(--surface)] p-[var(--s-3)]">
      <span className="px-[var(--s-2)] py-[var(--s-3)] text-[var(--t-lg)] font-semibold text-[var(--ink)]">Fennick</span>
      {ITEMS.map((item) => (
        <NavLink
          key={item.to}
          to={item.to}
          className={({ isActive }) =>
            isActive
              ? "flex h-8 items-center justify-between rounded-[var(--r-md)] bg-[var(--accent-tint)] px-[var(--s-2)] text-[var(--t-sm)] font-semibold text-[var(--accent-strong)]"
              : "flex h-8 items-center justify-between rounded-[var(--r-md)] px-[var(--s-2)] text-[var(--t-sm)] font-medium text-[var(--ink-2)] hover:bg-[var(--surface-2)]"
          }
        >
          {item.label}
          {item.to === "/messages" && unread > 0 && (
            <Tooltip>
              <Badge tone="neutral">{unread}</Badge>
            </Tooltip>
          )}
        </NavLink>
      ))}
    </aside>
  );
}
TSX

cat > src/pages/BookingsPage.tsx <<'TSX'
import { Outlet } from "react-router-dom";
import { Button } from "@/components/ui/button";
import { PageContainer } from "@/layouts/PageContainer";
import { BookingFilter } from "@/features/bookings/BookingFilter";
import { ClientSearchBox } from "@/features/clients/ClientSearchBox";
import { NewBookingDialog } from "@/features/bookings/NewBookingDialog";
import { useBookingCounts } from "@/features/bookings/BookingsContext";

export function BookingsPage() {
  const counts = useBookingCounts();
  return (
    <PageContainer>
      <div className="flex items-center justify-between gap-[var(--s-4)]">
        <BookingFilter counts={counts} />
        <div className="flex items-center gap-[var(--s-2)]">
          <ClientSearchBox />
          <Button size="lg">New booking</Button>
        </div>
      </div>
      <div className="mt-[var(--s-5)]">
        <Outlet />
      </div>
      <NewBookingDialog />
    </PageContainer>
  );
}
TSX

cat > src/pages/TodayPage.tsx <<'TSX'
import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import {
  DayColumn,
  SlotRow,
} from "@/features/calendar/DayColumn";
import { EmptyDay } from "@/features/calendar/EmptyDay";
import { PageContainer } from "@/layouts/PageContainer";
import type { Slot } from "@/lib/types";

export function TodayPage({ slots, next }: { slots: Slot[]; next?: Slot }) {
  return (
    <PageContainer>
      <div className="grid grid-cols-[2fr_1fr] gap-[var(--s-5)]">
        <Card>
          {slots.length === 0 ? <EmptyDay date="today" /> : <DayColumn date="Today" slots={slots} />}
        </Card>
        <Card>
          <h2 className="mb-[var(--s-3)] text-[var(--t-md)] font-semibold text-[var(--ink)]">Up next</h2>
          {next && <SlotRow slot={next} draggable={false} />}
          <Button className="mt-[var(--s-4)]" variant="secondary">
            Mark arrived
          </Button>
        </Card>
      </div>
    </PageContainer>
  );
}
TSX

cat > src/pages/CalendarPage.tsx <<'TSX'
import { Card } from "@/components/ui/card";
import { CalendarToolbar } from "@/features/calendar/CalendarToolbar";
import { CalendarViewSwitch } from "@/features/calendar/CalendarViewSwitch";
import {
  DayColumn,
  SlotRow,
} from "@/features/calendar/DayColumn";
import { DragLayerProvider } from "@/features/calendar/DragLayerProvider";
import { MiniMonth } from "@/features/calendar/MiniMonth";
import { WeekGrid } from "@/features/calendar/WeekGrid";
import { PageContainer } from "@/layouts/PageContainer";
import type { Slot } from "@/lib/types";

export function CalendarPage({ days, unplaced }: { days: { date: string; slots: Slot[] }[]; unplaced: Slot[] }) {
  return (
    <PageContainer>
      <DragLayerProvider>
        <div className="flex items-center justify-between">
          <CalendarToolbar />
          <CalendarViewSwitch />
        </div>
        <div className="mt-[var(--s-4)] grid grid-cols-[1fr_260px] gap-[var(--s-5)]">
          <div className="grid grid-cols-5 gap-[var(--s-3)]">
            {days.map((d) => (
              <DayColumn key={d.date} date={d.date} slots={d.slots} />
            ))}
          </div>
          <Card>
            <MiniMonth />
            <h3 className="mt-[var(--s-4)] text-[var(--t-sm)] font-semibold text-[var(--ink)]">Not placed yet</h3>
            {unplaced.map((s) => (
              <SlotRow key={s.id} slot={s} />
            ))}
          </Card>
        </div>
        <WeekGrid />
      </DragLayerProvider>
    </PageContainer>
  );
}
TSX

cat > src/pages/ReportsPage.tsx <<'TSX'
import { lazy, Suspense } from "react";
import { Card } from "@/components/ui/card";
import { Skeleton } from "@/components/ui/skeleton";
import { ExportMenu } from "@/features/reports/ExportMenu";
import { ReportRangePicker } from "@/features/reports/ReportRangePicker";
import { ReportSummary } from "@/features/reports/ReportSummary";
import { PageContainer } from "@/layouts/PageContainer";
import type { RevenuePoint } from "@/lib/types";

const ChartPanel = lazy(() => import("@/features/reports/RevenueChartPanel"));

export function ReportsPage({ points }: { points: RevenuePoint[] }) {
  return (
    <PageContainer>
      <div className="flex items-center justify-between">
        <ReportRangePicker />
        <ExportMenu />
      </div>
      <Card className="mt-[var(--s-4)]">
        <ReportSummary />
      </Card>
      <div className="mt-[var(--s-4)]">
        <Suspense fallback={<Skeleton />}>
          <ChartPanel points={points} />
        </Suspense>
      </div>
    </PageContainer>
  );
}
TSX

# ---------------------------------------------------------------- little markup

cat > src/app/App.tsx <<'TSX'
import { RouterProvider } from "react-router-dom";
import { AuthGate } from "@/app/AuthGate";
import { QueryProvider } from "@/app/QueryProvider";
import { router } from "@/app/routes";
import { ThemeProvider } from "@/app/ThemeProvider";

export function App() {
  return (
    <QueryProvider>
      <ThemeProvider>
        <AuthGate>
          <RouterProvider router={router} />
        </AuthGate>
      </ThemeProvider>
    </QueryProvider>
  );
}
TSX

cat > src/app/routes.tsx <<'TSX'
import { createBrowserRouter, Navigate } from "react-router-dom";
import { AppShell } from "@/layouts/AppShell";
import { BookingsPage } from "@/pages/BookingsPage";
import { CalendarPage } from "@/pages/CalendarPage";
import { ClientsPage } from "@/pages/ClientsPage";
import { LoginPage } from "@/pages/LoginPage";
import { MessagesPage } from "@/pages/MessagesPage";
import { NotFoundPage } from "@/pages/NotFoundPage";
import { ReportsPage } from "@/pages/ReportsPage";
import { ServicesPage } from "@/pages/ServicesPage";
import { SettingsPage } from "@/pages/SettingsPage";
import { TodayPage } from "@/pages/TodayPage";
import { BookingSearchResults } from "@/features/bookings/BookingSearchResults";
import { PastBookingsTable } from "@/features/bookings/PastBookingsTable";
import { WaitlistPanel } from "@/features/bookings/WaitlistPanel";
import { AgendaList } from "@/features/calendar/AgendaList";

export const router = createBrowserRouter([
  { path: "/login", element: <LoginPage /> },
  {
    path: "/",
    element: <AppShell />,
    children: [
      { index: true, element: <Navigate to="/bookings/today" replace /> },
      {
        path: "bookings",
        element: <BookingsPage />,
        children: [
          { index: true, element: <Navigate to="today" replace /> },
          { path: "today", element: <AgendaList /> },
          { path: "upcoming", element: <BookingSearchResults /> },
          { path: "waitlist", element: <WaitlistPanel /> },
          { path: "past", element: <PastBookingsTable /> },
        ],
      },
      { path: "today", element: <TodayPage slots={[]} /> },
      { path: "calendar", element: <CalendarPage days={[]} unplaced={[]} /> },
      { path: "clients", element: <ClientsPage /> },
      { path: "services", element: <ServicesPage /> },
      { path: "messages", element: <MessagesPage /> },
      { path: "reports", element: <ReportsPage points={[]} /> },
      { path: "settings", element: <SettingsPage /> },
      { path: "*", element: <NotFoundPage /> },
    ],
  },
]);
TSX

cat > src/app/QueryProvider.tsx <<'TSX'
import { createContext, useContext, useMemo } from "react";
import { getJson } from "@/lib/api";

const QueryContext = createContext<{ get: typeof getJson }>({ get: getJson });

export function useQueryClient() {
  return useContext(QueryContext);
}

export function QueryProvider({ children }: { children: React.ReactNode }) {
  const client = useMemo(() => ({ get: getJson }), []);
  return <QueryContext.Provider value={client}>{children}</QueryContext.Provider>;
}
TSX

cat > src/app/AuthGate.tsx <<'TSX'
import { useEffect, useState } from "react";
import { Navigate } from "react-router-dom";
import { getJson } from "@/lib/api";

export function AuthGate({ children }: { children: React.ReactNode }) {
  const [state, setState] = useState<"checking" | "in" | "out">("checking");
  useEffect(() => {
    getJson("/session")
      .then(() => setState("in"))
      .catch(() => setState("out"));
  }, []);
  if (state === "checking") return null;
  if (state === "out") return <Navigate to="/login" replace />;
  return <>{children}</>;
}
TSX

cat > src/features/bookings/BookingsContext.tsx <<'TSX'
import { createContext, useContext } from "react";

type Counts = { today: number; upcoming: number; waitlist: number; past: number };
const CountsContext = createContext<Counts>({ today: 0, upcoming: 0, waitlist: 0, past: 0 });

export function useBookingCounts() {
  return useContext(CountsContext);
}

export function BookingsProvider({ counts, children }: { counts: Counts; children: React.ReactNode }) {
  return <CountsContext.Provider value={counts}>{children}</CountsContext.Provider>;
}
TSX

cat > src/features/calendar/CalendarContext.tsx <<'TSX'
import { createContext, useContext, useState } from "react";

type CalendarState = { anchor: string; setAnchor: (iso: string) => void };
const CalendarContext = createContext<CalendarState>({ anchor: "2026-12-01", setAnchor: () => {} });

export function useCalendar() {
  return useContext(CalendarContext);
}

export function CalendarProvider({ children }: { children: React.ReactNode }) {
  const [anchor, setAnchor] = useState("2026-12-01");
  return <CalendarContext.Provider value={{ anchor, setAnchor }}>{children}</CalendarContext.Provider>;
}
TSX

cat > src/features/settings/FeatureFlagGate.tsx <<'TSX'
import { useEffect, useState } from "react";
import { getJson } from "@/lib/api";

export function FeatureFlagGate({ flag, children }: { flag: string; children: React.ReactNode }) {
  const [on, setOn] = useState(false);
  useEffect(() => {
    getJson<{ flags: string[] }>("/flags").then((res) => setOn(res.flags.includes(flag)));
  }, [flag]);
  return on ? <>{children}</> : null;
}
TSX

cat > src/features/reports/ReportErrorBoundary.tsx <<'TSX'
import { Component } from "react";

export class ReportErrorBoundary extends Component<{ children: React.ReactNode }, { failed: boolean }> {
  state = { failed: false };

  static getDerivedStateFromError() {
    return { failed: true };
  }

  render() {
    if (this.state.failed) return <p role="alert">This report could not be loaded. Try a shorter range.</p>;
    return this.props.children;
  }
}
TSX

# ---------------------------------------------------------------- tests (the tracker skips them)

cat > src/features/bookings/BookingFilter.test.tsx <<'TSX'
import { render, screen } from "@testing-library/react";
import { MemoryRouter } from "react-router-dom";
import { expect, it } from "vitest";
import { BookingFilter } from "./BookingFilter";

it("marks the current list", () => {
  render(
    <MemoryRouter initialEntries={["/bookings/waitlist"]}>
      <BookingFilter counts={{ today: 9, upcoming: 31, waitlist: 4, past: 212 }} />
    </MemoryRouter>,
  );
  expect(screen.getByRole("link", { name: /Waitlist/ })).toHaveAttribute("aria-current", "page");
});
TSX

cat > src/features/calendar/DayColumn.test.tsx <<'TSX'
import { render, screen } from "@testing-library/react";
import { expect, it } from "vitest";
import { DayColumn } from "./DayColumn";

it("shows the status word beside the stripe", () => {
  render(
    <DayColumn
      date="Mon 7"
      slots={[{ id: "s1", start: "2026-12-07T09:30:00", petName: "Biscuit", service: "Full groom", groomerInitials: "RA", status: "arrived" }]}
    />,
  );
  expect(screen.getByText("Arrived")).toBeInTheDocument();
});
TSX
