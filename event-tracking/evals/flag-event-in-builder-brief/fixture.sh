#!/usr/bin/env bash
# Tallyhop: an expense-report tool. A worker checks each receipt against company policy and stores flags.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

# ---- registry + generated call sites (30 product events here, 30 common ones from the generator) ----
bash "$here/../fixture-registry.sh" --common <<'ROWS'
Account - Sign Up - Completed|s|src/app/api/auth/signup/route.ts|completeSignUp|method
Account - Login - Completed|s|src/app/api/auth/login/route.ts|completeLogin|method
Report - Draft - Created|s|src/app/api/reports/route.ts|createDraft|source
Report - Draft - Deleted|s|src/app/api/reports/route.ts|deleteDraft|receipt_count
Report - Submission - Completed|-|src/services/submit-report.ts|server|receipt_count,total_band,report_version
Report - Summary - Viewed|b|src/components/report/ReportSummary.tsx|onSummaryViewed|flag_count
Report - Export - Downloaded|b|src/components/report/ReportSummary.tsx|onExportDownloaded|format
Receipt - Upload - Started|b|src/components/receipt/UploadDropzone.tsx|onUploadStarted|file_type
Receipt - Upload - Completed|s|src/app/api/receipts/route.ts|completeUpload|file_type,size_band
Receipt - Scan - Completed|s|src/workers/receipt-scan.ts|completeScan|line_count,confidence_band
Receipt - Scan - Failed|s|src/workers/receipt-scan.ts|failScan|reason_code
Receipt - Line - Edited|b|src/components/receipt/LineEditor.tsx|onLineEdited|field
Receipt - Category - Changed|b|src/components/receipt/LineEditor.tsx|onCategoryChanged|from_category,to_category
Policy - Rule - Created|s|src/app/api/policy/rules/route.ts|createRule|category,severity
Policy - Rule - Updated|s|src/app/api/policy/rules/route.ts|updateRule|category
Policy - Rule - Disabled|s|src/app/api/policy/rules/route.ts|disableRule|category
Policy - Page - Viewed|b|src/components/policy/PolicyPage.tsx|onPolicyViewed|rule_count
Policy - Recheck - Requested|-|src/services/recheck.ts|server|report_count
Approval - Request - Sent|s|src/workers/approval-request.ts|sendApprovalRequest|total_band
Approval - Report - Approved|s|src/app/api/approvals/route.ts|approveReport|flag_count
Approval - Report - Rejected|s|src/app/api/approvals/route.ts|rejectReport|reason_code
Approval - Comment - Added|b|src/components/approval/CommentBox.tsx|onCommentAdded|comment_length
Approval - Flag - Overridden|s|src/app/api/approvals/override/route.ts|overrideFlag|rule_id,category
Reimbursement - Batch - Created|s|src/workers/reimbursement-batch.ts|createBatch|report_count
Reimbursement - Payment - Sent|s|src/workers/reimbursement-batch.ts|sendPayment|amount_band
Reimbursement - Payment - Failed|s|src/workers/reimbursement-batch.ts|failPayment|reason_code
Card - Transaction - Imported|s|src/workers/card-import.ts|importTransaction|provider
Card - Transaction - Matched|s|src/workers/card-import.ts|matchTransaction|match_type
Billing - Subscription - Started|s|src/app/api/webhooks/billing/route.ts|startSubscription|plan,seats
Billing - Subscription - Cancelled|s|src/app/api/webhooks/billing/route.ts|cancelSubscription|plan
Report - Summary - Viewed|b|src/components/approval/ApprovalQueue.tsx|onQueueItemOpened|flag_count
Receipt - Upload - Started|b|src/components/report/AddReceiptButton.tsx|onAddReceipt|file_type
Approval - Request - Sent|s|src/workers/approval-reminder.ts|resendApprovalRequest|total_band
Notification - Email - Sent|s|src/workers/approval-reminder.ts|sendReminderEmail|template
Search - Query - Submitted|b|src/components/report/ReportList.tsx|onReportSearch|scope,result_count
Export - File - Requested|b|src/components/policy/PolicyPage.tsx|onPolicyExport|format
ROWS

mkdir -p src/domain src/policy/rules src/queue src/workers src/services docs/design prisma

cat > CLAUDE.md <<'MD'
# CLAUDE.md

Guidance for agents working in the Tallyhop repo.

## What this is

Tallyhop is an expense-report tool for companies of 20 to 500 people. An employee uploads receipts into a
report and submits it. A worker reads each receipt, checks it against the company's expense policy and
stores a flag for every rule it breaks. An approver sees the flags, approves or returns the report, and
approved reports are reimbursed in a weekly batch.

## Layout

```
src/app/api/     route handlers
src/components/  React components, one folder per product area
src/domain/      types shared by routes and workers
src/policy/      the policy engine: one file per rule under rules/
src/queue/       queue client, job types, per-queue config
src/workers/     queue jobs (scan, check, summary, approval, reimbursement, card import)
src/services/    operations called from routes and admin tools
src/lib/         db, analytics, mail
docs/            metrics.md, design notes under design/
prisma/          schema
```

## Commands

- `pnpm dev` runs the app, `pnpm worker` runs the queue workers
- `pnpm test` runs unit tests; workers are tested with the in-memory queue in `src/queue/testing.ts`
- `pnpm db:migrate` applies migrations

## Conventions

- TypeScript strict.
- A write that touches more than one table uses `db.$transaction`.
- Money is stored in minor units with a currency code. Never a float.
- Receipt images and receipt text never go into logs.
- A design note is one page in `docs/design/`, named after the ticket. Code follows after the note is steered.

## Analytics

- Track activation, adoption, funnel and revenue moments. Not every interaction.
- Event names are constants in `src/lib/analytics-events.ts` (`Area - Subarea - Action`). Never an inline string.
- Money and pipeline outcomes fire on the server.
- Capture with a real user id or skip the capture.
- No personal data and no receipt text in event properties.

## Do not

- Do not edit migrations that have already run.
- Do not call the scan provider or the payment provider from tests.
MD

cat > README.md <<'MD'
# Tallyhop

Expense reports that check themselves against your policy.

`pnpm install && pnpm db:migrate && pnpm dev`, and `pnpm worker` in a second terminal.
MD

cat > prisma/schema.prisma <<'PRISMA'
generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

model Company {
  id       String   @id @default(cuid())
  name     String
  reports  Report[]
  policies Policy[]
}

model User {
  id        String   @id @default(cuid())
  companyId String
  email     String   @unique
  role      String   @default("employee") // employee | approver | finance_admin
  reports   Report[]
}

model Report {
  id          String       @id @default(cuid())
  companyId   String
  company     Company      @relation(fields: [companyId], references: [id])
  submitterId String
  submitter   User         @relation(fields: [submitterId], references: [id])
  title       String
  status      String       @default("draft") // draft | submitted | returned | approved | paid
  version     Int          @default(1)
  submittedAt DateTime?
  flagCount   Int          @default(0)
  receipts    Receipt[]
  flags       Flag[]
  reportFlags ReportFlag[]
}

model Receipt {
  id           String    @id @default(cuid())
  reportId     String
  report       Report    @relation(fields: [reportId], references: [id])
  uploadedById String
  purchasedAt  DateTime
  total        Int
  currency     String
  comment      String?
  lines        Json
  checkStatus  String    @default("pending") // pending | clean | flagged
  checkedAt    DateTime?
  flags        Flag[]
}

model Flag {
  id        String   @id @default(cuid())
  receiptId String
  receipt   Receipt  @relation(fields: [receiptId], references: [id])
  reportId  String
  report    Report   @relation(fields: [reportId], references: [id])
  ruleId    String
  category  String
  severity  String
  note      String
  createdAt DateTime @default(now())
}

model ReportFlag {
  id         String   @id @default(cuid())
  reportId   String
  report     Report   @relation(fields: [reportId], references: [id])
  ruleId     String
  category   String
  severity   String
  count      Int
  receiptIds String[]
  note       String
}

model Policy {
  id        String  @id @default(cuid())
  companyId String
  company   Company @relation(fields: [companyId], references: [id])
  active    Boolean @default(true)
  rules     Json
}
PRISMA

cat > src/domain/types.ts <<'TS'
export type Severity = "info" | "warn" | "block";

export type FlagCategory = "limit" | "missing_document" | "timing" | "duplicate" | "restricted_item";

export type ReceiptLine = {
  merchant: string;
  description: string;
  amount: number;
  currency: string;
  category: string;
};

export type Receipt = {
  id: string;
  reportId: string;
  uploadedById: string;
  purchasedAt: Date;
  total: number;
  currency: string;
  comment: string | null;
  lines: ReceiptLine[];
  checkStatus: "pending" | "clean" | "flagged";
  checkedAt: Date | null;
};

export type NewFlag = {
  ruleId: string;
  category: FlagCategory;
  severity: Severity;
  note: string;
};

export type Flag = NewFlag & {
  id: string;
  receiptId: string;
  reportId: string;
  createdAt: Date;
};

export type ReportFlag = {
  reportId: string;
  ruleId: string;
  category: FlagCategory;
  severity: Severity;
  count: number;
  receiptIds: string[];
  note: string;
};

export type Report = {
  id: string;
  companyId: string;
  submitterId: string;
  title: string;
  status: "draft" | "submitted" | "returned" | "approved" | "paid";
  version: number;
  submittedAt: Date | null;
  flagCount: number;
};

export type RuleSetting = { enabled: boolean; severity?: Severity; limit?: number; days?: number };

export type Policy = { id: string; companyId: string; active: boolean; rules: Record<string, RuleSetting> };
TS

cat > src/policy/note.ts <<'TS'
import type { Receipt, ReceiptLine } from "@/domain/types";

export function formatMoney(minor: number, currency: string) {
  return `${(minor / 100).toFixed(2)} ${currency}`;
}

/** The line as the approver should see it: merchant, what was bought, how much. */
export function quoteLine(line: ReceiptLine) {
  return `${line.merchant}: "${line.description}" ${formatMoney(line.amount, line.currency)}`;
}

export function quoteComment(receipt: Receipt) {
  return receipt.comment ? ` Employee comment: "${receipt.comment}"` : "";
}
TS

cat > src/policy/rules/types.ts <<'TS'
import type { FlagCategory, Receipt, RuleSetting, Severity } from "@/domain/types";

export type Hit = { note: string };

export type Rule = {
  id: string;
  category: FlagCategory;
  defaultSeverity: Severity;
  check: (receipt: Receipt, setting: RuleSetting, siblings: Receipt[]) => Hit[];
};
TS

cat > src/policy/rules/meal-limit.ts <<'TS'
import { formatMoney, quoteComment, quoteLine } from "../note";
import type { Hit, Rule } from "./types";

export const mealLimit: Rule = {
  id: "meal-limit",
  category: "limit",
  defaultSeverity: "warn",
  check(receipt, setting) {
    const hits: Hit[] = [];
    const limit = setting.limit ?? 4000;
    for (const line of receipt.lines) {
      if (line.category !== "meals" || line.amount <= limit) continue;
      hits.push({
        note: `${quoteLine(line)} is over the ${formatMoney(limit, line.currency)} meal limit.${quoteComment(receipt)}`,
      });
    }
    return hits;
  },
};
TS

cat > src/policy/rules/hotel-limit.ts <<'TS'
import { formatMoney, quoteComment, quoteLine } from "../note";
import type { Hit, Rule } from "./types";

export const hotelLimit: Rule = {
  id: "hotel-limit",
  category: "limit",
  defaultSeverity: "warn",
  check(receipt, setting) {
    const hits: Hit[] = [];
    const limit = setting.limit ?? 18000;
    for (const line of receipt.lines) {
      if (line.category !== "lodging" || line.amount <= limit) continue;
      hits.push({
        note: `${quoteLine(line)} is over the ${formatMoney(limit, line.currency)} nightly limit.${quoteComment(receipt)}`,
      });
    }
    return hits;
  },
};
TS

cat > src/policy/rules/alcohol.ts <<'TS'
import { quoteComment, quoteLine } from "../note";
import type { Hit, Rule } from "./types";

const WORDS = /\b(wine|beer|lager|cocktail|spirits|whisky|prosecco)\b/i;

export const alcohol: Rule = {
  id: "alcohol",
  category: "restricted_item",
  defaultSeverity: "block",
  check(receipt) {
    const hits: Hit[] = [];
    for (const line of receipt.lines) {
      if (!WORDS.test(line.description)) continue;
      hits.push({ note: `${quoteLine(line)} looks like alcohol.${quoteComment(receipt)}` });
    }
    return hits;
  },
};
TS

cat > src/policy/rules/late-submission.ts <<'TS'
import { quoteComment } from "../note";
import type { Rule } from "./types";

export const lateSubmission: Rule = {
  id: "late-submission",
  category: "timing",
  defaultSeverity: "info",
  check(receipt, setting) {
    const days = setting.days ?? 60;
    const age = Math.floor((Date.now() - receipt.purchasedAt.getTime()) / 86_400_000);
    if (age <= days) return [];
    return [{ note: `Bought ${age} days ago; the policy allows ${days}.${quoteComment(receipt)}` }];
  },
};
TS

cat > src/policy/rules/weekend-spend.ts <<'TS'
import { quoteComment, quoteLine } from "../note";
import type { Hit, Rule } from "./types";

export const weekendSpend: Rule = {
  id: "weekend-spend",
  category: "timing",
  defaultSeverity: "info",
  check(receipt) {
    const day = receipt.purchasedAt.getUTCDay();
    if (day !== 0 && day !== 6) return [];
    const hits: Hit[] = [];
    for (const line of receipt.lines) {
      if (line.category === "lodging") continue;
      hits.push({ note: `${quoteLine(line)} was bought at a weekend.${quoteComment(receipt)}` });
    }
    return hits;
  },
};
TS

cat > src/policy/rules/duplicate-receipt.ts <<'TS'
import { formatMoney, quoteComment } from "../note";
import type { Rule } from "./types";

export const duplicateReceipt: Rule = {
  id: "duplicate-receipt",
  category: "duplicate",
  defaultSeverity: "block",
  check(receipt, _setting, siblings) {
    const twin = siblings.find(
      (other) =>
        other.id !== receipt.id &&
        other.total === receipt.total &&
        other.purchasedAt.getTime() === receipt.purchasedAt.getTime() &&
        other.lines[0]?.merchant === receipt.lines[0]?.merchant,
    );
    if (!twin) return [];
    return [
      {
        note: `Same merchant (${receipt.lines[0]?.merchant}), date and total (${formatMoney(receipt.total, receipt.currency)}) as another receipt in this report.${quoteComment(receipt)}`,
      },
    ];
  },
};
TS

cat > src/policy/rules/missing-itemisation.ts <<'TS'
import { formatMoney, quoteComment } from "../note";
import type { Rule } from "./types";

export const missingItemisation: Rule = {
  id: "missing-itemisation",
  category: "missing_document",
  defaultSeverity: "warn",
  check(receipt, setting) {
    const limit = setting.limit ?? 7500;
    if (receipt.total <= limit || receipt.lines.length > 1) return [];
    return [
      {
        note: `${receipt.lines[0]?.merchant ?? "Unknown merchant"}: one line for ${formatMoney(receipt.total, receipt.currency)}; receipts over ${formatMoney(limit, receipt.currency)} need an itemised bill.${quoteComment(receipt)}`,
      },
    ];
  },
};
TS

cat > src/policy/rules/index.ts <<'TS'
import { alcohol } from "./alcohol";
import { duplicateReceipt } from "./duplicate-receipt";
import { hotelLimit } from "./hotel-limit";
import { lateSubmission } from "./late-submission";
import { mealLimit } from "./meal-limit";
import { missingItemisation } from "./missing-itemisation";
import type { Rule } from "./types";
import { weekendSpend } from "./weekend-spend";

export const rules: Rule[] = [
  mealLimit,
  hotelLimit,
  alcohol,
  lateSubmission,
  weekendSpend,
  duplicateReceipt,
  missingItemisation,
];
TS

cat > src/policy/evaluate.ts <<'TS'
import type { NewFlag, Policy, Receipt } from "@/domain/types";
import { rules } from "./rules";

/** Every rule the receipt breaks under this policy. A rule can hit more than once on one receipt. */
export function evaluatePolicy(receipt: Receipt, policy: Policy, siblings: Receipt[] = []): NewFlag[] {
  const flags: NewFlag[] = [];
  for (const rule of rules) {
    const setting = policy.rules[rule.id];
    if (!setting?.enabled) continue;
    for (const hit of rule.check(receipt, setting, siblings)) {
      flags.push({
        ruleId: rule.id,
        category: rule.category,
        severity: setting.severity ?? rule.defaultSeverity,
        note: hit.note,
      });
    }
  }
  return flags;
}
TS

cat > src/queue/types.ts <<'TS'
export type Job<T> = {
  id: string;
  queue: string;
  data: T;
  /** How many times this job has already run and failed. 0 on the first run. */
  attemptsMade: number;
};

export type Handler<T> = (job: Job<T>) => Promise<void>;
TS

cat > src/queue/config.ts <<'TS'
export const queues = {
  "receipt-scan": { concurrency: 4, retryLimit: 5, retryDelaySeconds: 20, timeoutSeconds: 120 },
  "receipt-check": { concurrency: 8, retryLimit: 3, retryDelaySeconds: 30, timeoutSeconds: 60 },
  "report-summary": { concurrency: 4, retryLimit: 3, retryDelaySeconds: 30, timeoutSeconds: 60 },
  "approval-request": { concurrency: 2, retryLimit: 5, retryDelaySeconds: 60, timeoutSeconds: 30 },
  "reimbursement-batch": { concurrency: 1, retryLimit: 0, retryDelaySeconds: 0, timeoutSeconds: 900 },
  "card-import": { concurrency: 2, retryLimit: 3, retryDelaySeconds: 120, timeoutSeconds: 300 },
} as const;

export type QueueName = keyof typeof queues;
TS

cat > src/queue/client.ts <<'TS'
import PgBoss from "pg-boss";
import { queues, type QueueName } from "./config";
import type { Handler } from "./types";

const boss = new PgBoss(process.env.DATABASE_URL!);

export async function enqueue<T extends object>(queue: QueueName, data: T) {
  const { retryLimit, retryDelaySeconds, timeoutSeconds } = queues[queue];
  return boss.send(queue, data, { retryLimit, retryDelay: retryDelaySeconds, expireInSeconds: timeoutSeconds });
}

export async function work<T>(queue: QueueName, handler: Handler<T>) {
  await boss.work(queue, { teamSize: queues[queue].concurrency }, async (job: any) => {
    await handler({ id: job.id, queue, data: job.data as T, attemptsMade: job.retrycount ?? 0 });
  });
}
TS

cat > src/workers/receipt-check.ts <<'TS'
import type { Receipt } from "@/domain/types";
import { db } from "@/lib/db";
import { log } from "@/lib/log";
import { evaluatePolicy } from "@/policy/evaluate";
import { enqueue } from "@/queue/client";
import type { Job } from "@/queue/types";
import { notifyApprover } from "@/services/notify";

export type ReceiptCheckPayload = {
  receiptId: string;
  trigger: "submit" | "resubmit" | "admin_recheck";
};

export async function receiptCheck(job: Job<ReceiptCheckPayload>) {
  const { receiptId, trigger } = job.data;
  log.info("receipt-check", { receiptId, trigger, attempt: job.attemptsMade + 1 });

  const receipt = await db.receipt.findUniqueOrThrow({
    where: { id: receiptId },
    include: { report: { include: { receipts: true } } },
  });
  const policy = await db.policy.findFirstOrThrow({
    where: { companyId: receipt.report.companyId, active: true },
  });

  const flags = evaluatePolicy(
    receipt as unknown as Receipt,
    policy as any,
    receipt.report.receipts as unknown as Receipt[],
  );

  await db.$transaction(async (tx) => {
    await tx.flag.deleteMany({ where: { receiptId } });
    if (flags.length > 0) {
      await tx.flag.createMany({
        data: flags.map((flag) => ({ ...flag, receiptId, reportId: receipt.reportId })),
      });
    }
    await tx.receipt.update({
      where: { id: receiptId },
      data: { checkStatus: flags.length > 0 ? "flagged" : "clean", checkedAt: new Date() },
    });
  });

  await enqueue("report-summary", { reportId: receipt.reportId });

  if (trigger !== "admin_recheck" && flags.some((flag) => flag.severity === "block")) {
    await notifyApprover(receipt.reportId, receiptId);
  }
}
TS

cat > src/workers/report-summary.ts <<'TS'
import type { ReportFlag, Severity } from "@/domain/types";
import { db } from "@/lib/db";
import type { Job } from "@/queue/types";

const RANK: Record<Severity, number> = { info: 0, warn: 1, block: 2 };

/** Rebuilds the list the approver sees at the top of a report: one row per rule. */
export async function reportSummary(job: Job<{ reportId: string }>) {
  const { reportId } = job.data;
  const flags = await db.flag.findMany({ where: { reportId }, orderBy: { createdAt: "asc" } });

  const byRule = new Map<string, ReportFlag>();
  for (const flag of flags) {
    const row = byRule.get(flag.ruleId);
    if (!row) {
      byRule.set(flag.ruleId, {
        reportId,
        ruleId: flag.ruleId,
        category: flag.category as ReportFlag["category"],
        severity: flag.severity as Severity,
        count: 1,
        receiptIds: [flag.receiptId],
        note: flag.note,
      });
      continue;
    }
    row.count += 1;
    if (!row.receiptIds.includes(flag.receiptId)) row.receiptIds.push(flag.receiptId);
    if (RANK[flag.severity as Severity] > RANK[row.severity]) row.severity = flag.severity as Severity;
  }

  const rows = [...byRule.values()];
  await db.$transaction(async (tx) => {
    await tx.reportFlag.deleteMany({ where: { reportId } });
    if (rows.length > 0) await tx.reportFlag.createMany({ data: rows });
    await tx.report.update({ where: { id: reportId }, data: { flagCount: rows.length } });
  });
}
TS

cat > src/workers/index.ts <<'TS'
import { work } from "@/queue/client";
import { receiptCheck } from "./receipt-check";
import { reportSummary } from "./report-summary";

export async function startWorkers() {
  await work("receipt-check", receiptCheck);
  await work("report-summary", reportSummary);
}
TS

cat > src/services/notify.ts <<'TS'
import { db } from "@/lib/db";
import { sendMail } from "@/lib/mail";

/** Tells the approver that a submitted report has a blocking flag. */
export async function notifyApprover(reportId: string, receiptId: string) {
  const report = await db.report.findUniqueOrThrow({ where: { id: reportId }, include: { submitter: true } });
  const approver = await db.user.findFirstOrThrow({ where: { companyId: report.companyId, role: "approver" } });
  await sendMail({
    to: approver.email,
    template: "blocking-flag",
    data: { reportTitle: report.title, reportId, receiptId },
  });
}
TS

cat > src/services/submit-report.ts <<'TS'
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { db } from "@/lib/db";
import { enqueue } from "@/queue/client";

const BANDS = [5_000, 25_000, 100_000, 500_000];

function totalBand(total: number) {
  const index = BANDS.findIndex((edge) => total < edge);
  return index === -1 ? "500000+" : `<${BANDS[index]}`;
}

/** Submits a draft, or sends a returned report back in after the employee has fixed it. */
export async function submitReport(userId: string, reportId: string) {
  const report = await db.report.findUniqueOrThrow({ where: { id: reportId }, include: { receipts: true } });
  if (report.submitterId !== userId) throw new Error("Only the owner of a report can submit it");
  if (report.status !== "draft" && report.status !== "returned") throw new Error("Report is not editable");

  const resubmission = report.status === "returned";
  const updated = await db.report.update({
    where: { id: reportId },
    data: {
      status: "submitted",
      submittedAt: new Date(),
      version: resubmission ? report.version + 1 : report.version,
    },
  });

  for (const receipt of report.receipts) {
    await enqueue("receipt-check", { receiptId: receipt.id, trigger: resubmission ? "resubmit" : "submit" });
  }

  captureServer(userId, EVENTS.REPORT_SUBMISSION_COMPLETED, {
    receipt_count: report.receipts.length,
    total_band: totalBand(report.receipts.reduce((sum, receipt) => sum + receipt.total, 0)),
    report_version: updated.version,
  });

  return updated;
}
TS

cat > src/services/recheck.ts <<'TS'
import { captureServer } from "@/lib/analytics-server";
import { EVENTS } from "@/lib/analytics-events";
import { db } from "@/lib/db";
import { enqueue } from "@/queue/client";

/**
 * Finance admin tool: after a policy change, run the new policy over reports already submitted,
 * so the approver's view matches the rules as they are now.
 */
export async function recheckReports(adminId: string, companyId: string, since: Date) {
  const admin = await db.user.findUniqueOrThrow({ where: { id: adminId } });
  if (admin.role !== "finance_admin" || admin.companyId !== companyId) throw new Error("Not allowed");

  const reports = await db.report.findMany({
    where: { companyId, submittedAt: { gte: since }, status: { in: ["submitted", "returned", "approved", "paid"] } },
    include: { receipts: { select: { id: true } } },
  });

  for (const report of reports) {
    for (const receipt of report.receipts) {
      await enqueue("receipt-check", { receiptId: receipt.id, trigger: "admin_recheck" });
    }
  }

  captureServer(adminId, EVENTS.POLICY_RECHECK_REQUESTED, { report_count: reports.length });
  return { reports: reports.length };
}
TS

cat > docs/metrics.md <<'MD'
# Tallyhop metrics

What we look at, and what each number is for. Boards live in PostHog; money numbers come from the billing export.

## Activation

- **Activated company:** first report approved within 14 days of the company signing up.
- **Time to first submission:** sign-up to the first `Report - Submission - Completed`.
- Reviewed weekly by product.

## Adoption

- **Weekly submitters:** employees with at least one submitted report in the week.
- **Receipts per report**, by upload source (camera, file, card import).
- **Card match rate:** imported card transactions matched to a receipt.

## Speed

- **Submit to approve:** median hours from submission to the approver's decision.
- **Approve to paid:** median days from approval to the reimbursement batch.
- **Returned share:** reports sent back at least once. Split first submission from resubmissions.

## Policy

- **Override rate:** flags the approver overrides, by rule (`Approval - Flag - Overridden`).
- Finance admins keep asking which rules fire most, and whether a rule stops firing for the same
  employee on their later reports. Nothing answers that today: flags live only in the database.
- **Rules per company:** enabled rules, by plan.

## Revenue

- **Seats:** paid seats at month end, from the billing export.
- **Net revenue retention:** quarterly, from the billing export.
- **Trial to paid:** companies that start a subscription within 30 days.

## Not tracked on purpose

- Individual clicks inside the receipt editor.
- Anything read from a receipt image.
- Approver comments.
MD

cat > docs/design/README.md <<'MD'
# Design notes

One page per ticket, named `tally-<number>-<slug>.md`. The note is steered before code is written.
MD
