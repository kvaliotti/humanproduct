#!/usr/bin/env bash
set -e
mkdir -p docs src/lib src/features/reports src/features/clients src/features/workspace src/features/dashboard server/billing server/jobs

cat > package.json <<'JSON'
{
  "name": "tessel-app",
  "private": true,
  "version": "3.14.0",
  "dependencies": {
    "@amplitude/analytics-browser": "^2.11.0",
    "@amplitude/analytics-node": "^1.3.0",
    "react": "^18.3.1",
    "react-dom": "^18.3.1"
  }
}
JSON

cat > docs/report-delivery.md <<'MD'
# Report exports and scheduled delivery

Tessel builds client reports for marketing agencies. An agency workspace has members (the agency's staff) and clients. Each report belongs to one client. Analytics tool: Amplitude.

## What ships next sprint

**Export.** A new Export menu on the report page with three buttons: PDF, CSV and Slides. Each one produces a file download.

**Scheduled delivery.** From the report page a member opens "Schedule delivery" and sets:

- frequency: weekly or monthly
- format: PDF attachment, or a link to the live report
- recipients: a list of email addresses. Recipients are often the client's own people, who have no Tessel account.

A server job runs every hour, finds the schedules that are due, renders the report and emails it. Nobody is in the app when this happens. If rendering fails or every recipient bounces, the run is marked failed and the schedule's owner gets an in-app notice.

A member can also press "Send now" on a schedule to send the same email straight away.

The email has a button that opens the live report. A recipient without an account sees it as a guest.

## Questions the data has to answer

1. Which export formats do people use, and what share of workspaces export anything in a month? We will cut Slides export if almost nobody uses it.
2. How many workspaces set up a scheduled delivery, at which frequency, and with how many recipients? Are the recipients inside the agency or at the client?
3. How many deliveries go out each week, and what share of them fail?
4. Do people open the reports they are emailed?
MD

cat > src/lib/analytics.ts <<'TS'
import * as amplitude from '@amplitude/analytics-browser';

amplitude.init(import.meta.env.VITE_AMPLITUDE_KEY);

// Every client-side event goes through this wrapper.
export function track(event: string, props: Record<string, unknown> = {}) {
  amplitude.track(event, props);
}

export function identifyMember(userId: string, workspaceId: string, role: 'owner' | 'admin' | 'member') {
  amplitude.setUserId(userId);
  amplitude.setGroup('workspace', workspaceId);
  const id = new amplitude.Identify();
  id.set('role', role);
  amplitude.identify(id);
}
TS

cat > src/features/reports/ReportEditor.tsx <<'TSX'
import { track } from '../../lib/analytics';
import { api } from '../../lib/api';

export async function createReport(clientId: string, templateId: string | null) {
  const report = await api.createReport({ clientId, templateId });
  track('Report Created', { reportId: report.id, clientId, templateId });
  return report;
}

export async function publishReport(report: Report) {
  await api.publishReport(report.id);
  track('Report Published', {
    reportId: report.id,
    clientId: report.clientId,
    widgetCount: report.widgets.length,
  });
}
TSX

cat > src/features/reports/ReportPage.tsx <<'TSX'
import { useEffect } from 'react';
import { track } from '../../lib/analytics';
import { useSession } from '../../lib/session';
import { ExportMenu } from './ExportMenu';
import { ScheduleDialog } from './ScheduleDialog';

// `src` on the URL says where the visit came from.
type ViewSource = 'dashboard' | 'search' | 'shared_link';

export function ReportPage({ report }: { report: Report }) {
  const { user } = useSession(); // null for guests opening a shared link
  const source = (new URLSearchParams(location.search).get('src') ?? 'dashboard') as ViewSource;

  useEffect(() => {
    track('Report Viewed', {
      reportId: report.id,
      clientId: report.clientId,
      viewerType: user ? 'member' : 'guest',
      source,
    });
  }, [report.id]);

  return (
    <main>
      <ReportHeader report={report} />
      {user && <ExportMenu report={report} />}
      {user && <ScheduleDialog report={report} />}
      <ReportBody report={report} />
    </main>
  );
}
TSX

cat > src/features/reports/ExportMenu.tsx <<'TSX'
import { api } from '../../lib/api';
import { download } from '../../lib/download';

// New in this sprint. No tracking yet.
export function ExportMenu({ report }: { report: Report }) {
  async function exportPdf() {
    const file = await api.exportReport(report.id, 'pdf');
    download(file);
    // TODO(analytics): PDF Exported
  }

  async function exportCsv() {
    const file = await api.exportReport(report.id, 'csv');
    download(file);
    // TODO(analytics): CSV Exported
  }

  async function exportSlides() {
    const file = await api.exportReport(report.id, 'slides');
    download(file);
    // TODO(analytics): Slides Exported
  }

  return (
    <Menu label="Export">
      <MenuItem onSelect={exportPdf}>PDF</MenuItem>
      <MenuItem onSelect={exportCsv}>CSV</MenuItem>
      <MenuItem onSelect={exportSlides}>Slides</MenuItem>
    </Menu>
  );
}
TSX

cat > src/features/reports/ScheduleDialog.tsx <<'TSX'
import { useState } from 'react';
import { api } from '../../lib/api';

type Frequency = 'weekly' | 'monthly';
type DeliveryFormat = 'pdf' | 'link';

// New in this sprint. No tracking yet.
export function ScheduleDialog({ report }: { report: Report }) {
  const [frequency, setFrequency] = useState<Frequency>('weekly');
  const [format, setFormat] = useState<DeliveryFormat>('pdf');
  const [recipients, setRecipients] = useState<string[]>([]); // email addresses

  async function save() {
    const schedule = await api.createSchedule({ reportId: report.id, frequency, format, recipients });
    // TODO(analytics): track this. Include the recipients so we can see who gets these?
    return schedule;
  }

  async function sendNow(scheduleId: string) {
    // Same email as the hourly job sends, triggered by the member.
    await api.sendScheduleNow(scheduleId);
    // TODO(analytics)
  }

  return (
    <Dialog title="Schedule delivery">
      <FrequencyPicker value={frequency} onChange={setFrequency} />
      <FormatPicker value={format} onChange={setFormat} />
      <EmailListInput value={recipients} onChange={setRecipients} />
      <Button onClick={save}>Save schedule</Button>
    </Dialog>
  );
}
TSX

cat > src/features/clients/ClientForm.tsx <<'TSX'
import { track } from '../../lib/analytics';
import { api } from '../../lib/api';

export async function addClient(input: { name: string; industry: string }) {
  const client = await api.createClient(input);
  track('Client Added', { clientId: client.id, industry: input.industry });
  return client;
}
TSX

cat > src/features/workspace/InviteDialog.tsx <<'TSX'
import { track } from '../../lib/analytics';
import { api } from '../../lib/api';

export async function inviteMember(email: string, role: 'admin' | 'member', inviteMethod: 'email' | 'link') {
  await api.inviteMember({ email, role });
  track('Member Invited', { role, inviteMethod });
}
TSX

cat > src/features/dashboard/DashboardFilters.tsx <<'TSX'
import { track } from '../../lib/analytics';

export function applyFilter(filterType: 'client' | 'dateRange' | 'owner', values: string[]) {
  track('Dashboard Filter Applied', { filterType, valueCount: values.length });
}
TSX

cat > server/analytics.ts <<'TS'
import { init, track } from '@amplitude/analytics-node';

init(process.env.AMPLITUDE_KEY!);

// Server-side events. userId is null when no member caused the event.
export function serverTrack(
  userId: string | null,
  workspaceId: string,
  event: string,
  props: Record<string, unknown> = {},
) {
  track(event, props, {
    user_id: userId ?? `workspace:${workspaceId}`,
    groups: { workspace: workspaceId },
  });
}
TS

cat > server/billing/webhooks.ts <<'TS'
import { serverTrack } from '../analytics';

export async function onSubscriptionUpdated(evt: BillingEvent) {
  const { workspaceId, previousPlan, plan, seats } = evt;
  if (rank(plan) > rank(previousPlan)) {
    serverTrack(null, workspaceId, 'Subscription Upgraded', { fromPlan: previousPlan, toPlan: plan, seats });
  }
}

export async function onSubscriptionCancelled(evt: BillingEvent) {
  serverTrack(null, evt.workspaceId, 'Subscription Cancelled', { plan: evt.plan, seats: evt.seats });
}
TS

cat > server/jobs/sendScheduledReports.ts <<'TS'
import { db } from '../db';
import { renderReport } from '../render';
import { mailer } from '../mailer';

// New in this sprint. Runs every hour from cron. No member is involved.
export async function sendScheduledReports(now: Date) {
  const due = await db.schedules.findDue(now);

  for (const schedule of due) {
    try {
      const attachment = schedule.format === 'pdf' ? await renderReport(schedule.reportId, 'pdf') : null;
      const result = await mailer.send({
        to: schedule.recipients, // email addresses
        template: 'scheduled-report',
        // The button in the email opens /reports/:id
        reportUrl: `/reports/${schedule.reportId}`,
        attachment,
      });
      const allBounced = result.bounced.length === schedule.recipients.length;
      await db.scheduleRuns.insert({
        scheduleId: schedule.id,
        status: allBounced ? 'failed' : 'sent',
        failureReason: allBounced ? 'all_bounced' : null,
      });
      // TODO(analytics)
    } catch (err) {
      await db.scheduleRuns.insert({ scheduleId: schedule.id, status: 'failed', failureReason: 'render_error' });
      await notifyOwner(schedule);
      // TODO(analytics)
    }
  }
}
TS
