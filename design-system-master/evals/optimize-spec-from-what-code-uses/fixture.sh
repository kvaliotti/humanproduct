#!/usr/bin/env bash
# Quillfold: an invented invoicing app for freelancers.
# Writes a thin, out-of-date DESIGN.md and a small codebase with hard-coded colours and spacing.
mkdir -p src/styles src/components

cat > DESIGN.md <<'MD'
---
version: "0.1"
name: Quillfold-design-system
description: Plain, warm invoicing UI. One orange accent on white.

colors:
  primary: "#D9541E"
  ink: "#1F2933"
  canvas: "#FFFFFF"
  border: "#E5E7EB"

typography:
  heading-md: { fontFamily: Inter, fontSize: 20px, fontWeight: 600, lineHeight: 1.3 }
  body-md:    { fontFamily: Inter, fontSize: 14px, fontWeight: 400, lineHeight: 1.5 }

rounded:
  md: 6px

spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px

components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.canvas}"
    rounded: "{rounded.md}"
    padding: 8px 16px
---

## Overview

Quillfold is invoicing for freelancers: a list of invoices, an invoice editor, and a PDF the client
receives. The UI is plain so the numbers stand out. One accent, "Kiln orange", marks the main action
on each screen.

## Colors

- `primary`: Kiln orange. Primary buttons and links.
- `ink`: all text.
- `canvas`: page and card background.
- `border`: card and input borders.

## Typography

Inter throughout. Two roles so far: `heading-md` for page titles, `body-md` for everything else.

## Layout

8px base. Spacing tokens `xs` to `xl`.

## Known Gaps

- Status colours (paid, overdue) are not specified.
- Secondary text and the page background are not specified.
- Written at launch in March 2025 and not updated since.
MD

cat > src/styles/app.css <<'CSS'
/* Quillfold: app shell, cards, forms */

body {
  margin: 0;
  font-family: Inter, system-ui, sans-serif;
  font-size: 14px;
  line-height: 1.5;
  color: #1F2933;
  background: #F9FAFB;
}

.app {
  display: grid;
  grid-template-columns: 220px 1fr;
  min-height: 100vh;
}

.sidebar {
  background: #FFFFFF;
  border-right: 1px solid #E5E7EB;
  padding: 16px 12px;
}

.sidebar__item {
  display: block;
  padding: 8px 12px;
  border-radius: 6px;
  color: #1F2933;
  text-decoration: none;
}

.sidebar__item:hover {
  background: #F9FAFB;
}

.sidebar__item--active {
  color: #C8451B;
  font-weight: 600;
  box-shadow: inset 3px 0 0 #C8451B;
}

.topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 24px;
  background: #FFFFFF;
  border-bottom: 1px solid #E4E6EA;
}

.topbar__title {
  font-size: 20px;
  font-weight: 600;
}

.page {
  padding: 24px;
}

.card {
  background: #FFFFFF;
  border: 1px solid #E5E7EB;
  border-radius: 8px;
  padding: 16px;
  margin-bottom: 16px;
}

.card__hint {
  color: #6B7280;
  font-size: 12px;
  margin-top: 4px;
}

a {
  color: #C8451B;
}

a:hover {
  color: #A93A16;
}

.field {
  margin-bottom: 16px;
}

.field__label {
  display: block;
  margin-bottom: 4px;
  font-weight: 600;
}

.field__help {
  color: #6B7280;
  font-size: 12px;
  margin-top: 4px;
}

.input {
  height: 36px;
  padding: 8px 12px;
  border: 1px solid #E6E8EC;
  border-radius: 6px;
  color: #1F2933;
  background: #FFFFFF;
}

.input:focus {
  outline: 2px solid #C8451B;
  outline-offset: 1px;
  border-color: #C8451B;
}

.input::placeholder {
  color: #6B7280;
}
CSS

cat > src/styles/invoice.css <<'CSS'
/* Quillfold: invoice list and invoice detail */

.invoice-table {
  width: 100%;
  border-collapse: collapse;
  background: #FFFFFF;
  border: 1px solid #E5E7EB;
  border-radius: 8px;
}

.invoice-table th {
  text-align: left;
  padding: 8px 12px;
  font-size: 12px;
  font-weight: 600;
  color: #6B7280;
  background: #F9FAFB;
  border-bottom: 1px solid #E4E6EA;
}

.invoice-table td {
  padding: 12px;
  border-bottom: 1px solid #E5E7EB;
}

.invoice-table tr:hover td {
  background: #F9FAFB;
}

.invoice-table .amount {
  text-align: right;
  font-variant-numeric: tabular-nums;
}

.invoice-lines {
  margin: 24px 0;
}

.invoice-lines__row {
  display: flex;
  justify-content: space-between;
  padding: 8px 0;
  border-bottom: 1px solid #E6E8EC;
}

/* Deliberate exception. Do not fold this into the normal border grey.
   The total row is what clients see on the printed and PDF invoice. The normal
   light border disappears on office laser printers, so this one line is darker
   and 2px. Agreed with Ines after the Hallam & Voss complaint (ticket QF-318). */
.invoice-total {
  display: flex;
  justify-content: space-between;
  padding: 12px 0 8px;
  border-top: 2px solid #D1D5DB;
  font-size: 16px;
  font-weight: 600;
}

.amount--overdue {
  color: #B42318;
  font-weight: 600;
}
CSS

cat > src/components/Button.tsx <<'TSX'
import React from "react";

type Variant = "primary" | "secondary" | "danger";

type Props = React.ButtonHTMLAttributes<HTMLButtonElement> & {
  variant?: Variant;
};

const base: React.CSSProperties = {
  height: 36,
  padding: "8px 16px",
  borderRadius: 6,
  fontSize: 14,
  fontWeight: 600,
  cursor: "pointer",
};

const variants: Record<Variant, React.CSSProperties> = {
  primary: { background: "#C8451B", color: "#FFFFFF", border: "1px solid #C8451B" },
  secondary: { background: "#FFFFFF", color: "#1F2933", border: "1px solid #E5E7EB" },
  danger: { background: "#FFFFFF", color: "#B42318", border: "1px solid #B42318" },
};

export function Button({ variant = "primary", style, ...rest }: Props) {
  const [hover, setHover] = React.useState(false);
  const hoverStyle: React.CSSProperties =
    variant === "primary" && hover ? { background: "#A93A16", borderColor: "#A93A16" } : {};

  return (
    <button
      {...rest}
      onMouseEnter={() => setHover(true)}
      onMouseLeave={() => setHover(false)}
      style={{ ...base, ...variants[variant], ...hoverStyle, ...style }}
    />
  );
}
TSX

cat > src/components/StatusBadge.tsx <<'TSX'
import React from "react";

export type InvoiceStatus = "draft" | "sent" | "paid" | "overdue";

const styles: Record<InvoiceStatus, React.CSSProperties> = {
  draft: { background: "#F9FAFB", color: "#6B7280", border: "1px solid #E4E6EA" },
  sent: { background: "#FFFFFF", color: "#1F2933", border: "1px solid #E5E7EB" },
  paid: { background: "#E8F5EE", color: "#17703F", border: "1px solid #E8F5EE" },
  overdue: { background: "#FDECEA", color: "#B42318", border: "1px solid #FDECEA" },
};

const labels: Record<InvoiceStatus, string> = {
  draft: "Draft",
  sent: "Sent",
  paid: "Paid",
  overdue: "Overdue",
};

export function StatusBadge({ status }: { status: InvoiceStatus }) {
  return (
    <span
      style={{
        display: "inline-block",
        padding: "4px 8px",
        borderRadius: 999,
        fontSize: 12,
        fontWeight: 600,
        ...styles[status],
      }}
    >
      {labels[status]}
    </span>
  );
}
TSX

cat > src/components/InvoiceTable.tsx <<'TSX'
import React from "react";
import { StatusBadge, InvoiceStatus } from "./StatusBadge";
import "../styles/invoice.css";

export type Invoice = {
  id: string;
  client: string;
  issued: string;
  due: string;
  amount: string;
  status: InvoiceStatus;
};

export function InvoiceTable({ invoices, filter }: { invoices: Invoice[]; filter: string }) {
  if (invoices.length === 0) {
    return (
      <div style={{ padding: "12px 16px", color: "#6B7280" }}>
        No invoices match "{filter}".
      </div>
    );
  }

  return (
    <div>
      <div
        style={{
          display: "flex",
          gap: "12px",
          alignItems: "center",
          padding: "10px 12px",
          background: "#FFFFFF",
          border: "1px solid #E6E8EC",
          borderRadius: 6,
          marginBottom: "12px",
        }}
      >
        <span style={{ color: "#6B7280" }}>Showing {invoices.length} invoices</span>
        <a href="/invoices/export" style={{ color: "#C8451B", marginLeft: "auto" }}>
          Export CSV
        </a>
      </div>

      <table className="invoice-table">
        <thead>
          <tr>
            <th>Invoice</th>
            <th>Client</th>
            <th>Issued</th>
            <th>Due</th>
            <th>Status</th>
            <th className="amount">Amount</th>
          </tr>
        </thead>
        <tbody>
          {invoices.map((inv) => (
            <tr key={inv.id}>
              <td>
                <a href={`/invoices/${inv.id}`} style={{ color: "#C8451B", fontWeight: 600 }}>
                  {inv.id}
                </a>
              </td>
              <td>{inv.client}</td>
              <td style={{ color: "#6B7280" }}>{inv.issued}</td>
              <td className={inv.status === "overdue" ? "amount--overdue" : undefined}>{inv.due}</td>
              <td>
                <StatusBadge status={inv.status} />
              </td>
              <td className="amount">{inv.amount}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
TSX

cat > src/components/EmptyState.tsx <<'TSX'
import React from "react";
import { Button } from "./Button";

export function EmptyState({ onCreate }: { onCreate: () => void }) {
  return (
    <div
      style={{
        textAlign: "center",
        padding: "24px 16px",
        background: "#FFFFFF",
        border: "1px dashed #E5E7EB",
        borderRadius: 8,
      }}
    >
      <svg width="40" height="40" viewBox="0 0 40 40" aria-hidden="true">
        <rect x="8" y="4" width="24" height="32" rx="3" fill="none" stroke="#C8451B" strokeWidth="2" />
        <path d="M14 14h12M14 20h12M14 26h7" stroke="#C8451B" strokeWidth="2" />
      </svg>
      <h2 style={{ fontSize: 20, fontWeight: 600, margin: "12px 0 4px", color: "#1F2933" }}>
        No invoices yet
      </h2>
      <p style={{ color: "#6B7280", margin: "0 0 16px" }}>
        Your first invoice takes about two minutes.
      </p>
      <Button onClick={onCreate}>Create your first invoice</Button>
    </div>
  );
}
TSX
