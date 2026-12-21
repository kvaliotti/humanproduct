#!/usr/bin/env bash
# Kettlebrook (invented class-booking product for fitness studios): an export of 60 feature
# requests with a CSV index, and two small codebases. All names and data are invented.
set -euo pipefail

mkdir -p feature-requests \
  studio-web/src/bookings studio-web/src/waitlist studio-web/src/classes studio-web/src/instructors \
  studio-web/src/billing studio-web/src/reports studio-web/src/notifications studio-web/src/members \
  studio-web/src/settings studio-web/src/auth studio-web/src/jobs studio-web/src/api \
  member-app/src/api member-app/src/screens member-app/src/components member-app/src/lib

# ================================================================ studio-web
cat > studio-web/README.md <<'EOF'
# studio-web

The Kettlebrook admin site and API. Studio owners, managers, front desk staff and instructors use the site; the member app (`../member-app`) talks to the same API.

- `src/api/routes.ts` every endpoint, in one table. The site's pages are generated from this table: a GET route that returns rows becomes a table page, a file route becomes a download button, a POST or PATCH route becomes a form. There is no hand-written page code.
- `src/<area>/` one folder per area: bookings, waitlist, classes, instructors, members, billing, reports, notifications, settings.
- `src/jobs/` scheduled jobs. There is one runner and it runs once a day at 03:00 studio time.
- `src/db.ts` the tables and a small query helper.

Payments go through Cardlane. Email goes through the mail provider configured in `notifications/sendEmail.ts`. Push goes to the member app.
EOF

cat > studio-web/package.json <<'EOF'
{
  "name": "kettlebrook-studio-web",
  "private": true,
  "version": "2.31.0",
  "scripts": { "dev": "tsx src/server.ts", "build": "tsc -p .", "test": "vitest run" },
  "dependencies": { "zod": "^3.23.0" },
  "devDependencies": { "typescript": "^5.5.0", "tsx": "^4.16.0", "vitest": "^2.0.0" }
}
EOF

cat > studio-web/src/db.ts <<'EOF'
// Tables, as the rest of the code sees them. Money columns are integer pence.
export interface StudioRow { id: string; name: string; address: string; timezone: string; ownerId: string }
export interface MemberRow { id: string; studioId: string; name: string; email: string; phone?: string; notes?: string; createdAt: number }
export interface InstructorRow { id: string; studioId: string; name: string; email: string; photoUrl?: string }
export interface ClassRow {
  id: string; studioId: string; title: string; instructorId: string;
  startsAt: number; durationMinutes: number; capacity: number;
  seriesId?: string; cancelledAt?: number;
}
export interface BookingRow {
  id: string; classId: string; memberId: string;
  status: 'booked' | 'cancelled' | 'late_cancelled' | 'attended' | 'no_show';
  createdAt: number; checkedInAt?: number;
}
export interface WaitlistRow { id: string; classId: string; memberId: string; joinedAt: number; promotedAt?: number }
export interface MembershipRow { id: string; memberId: string; plan: 'monthly_unlimited' | 'monthly_8'; pricePence: number; status: 'active' | 'cancelled'; renewsAt: number }
export interface ClassPackRow { id: string; memberId: string; classesLeft: number; pricePence: number; boughtAt: number }
export interface InvoiceRow { id: string; memberId: string; totalPence: number; lines: Array<{ label: string; pence: number }>; issuedAt: number }
export interface PayoutRow { id: string; studioId: string; totalPence: number; weekStarting: number; cardlaneTransferId: string }

type Where = Record<string, unknown>;
export const db = {
  async one<T>(table: string, where: Where): Promise<T> { return driver.query(table, where)[0] as T; },
  async many<T>(table: string, where: Where = {}): Promise<T[]> { return driver.query(table, where) as T[]; },
  async insert(table: string, row: Record<string, unknown>): Promise<void> { driver.insert(table, row); },
  async update(table: string, where: Where, patch: Record<string, unknown>): Promise<void> { driver.update(table, where, patch); },
  async count(table: string, where: Where): Promise<number> { return driver.query(table, where).length; },
};
declare const driver: any;
EOF

cat > studio-web/src/auth/roles.ts <<'EOF'
export type Role = 'owner' | 'manager' | 'front_desk' | 'instructor';

const CAN: Record<string, Role[]> = {
  'classes.write': ['owner', 'manager'],
  'bookings.write': ['owner', 'manager', 'front_desk'],
  'members.read': ['owner', 'manager', 'front_desk'],
  'members.write': ['owner', 'manager', 'front_desk'],
  'reports.attendance': ['owner', 'manager', 'front_desk', 'instructor'],
  'reports.revenue': ['owner', 'manager'],
  'settings.write': ['owner'],
  'billing.write': ['owner', 'manager'],
};

export function can(role: Role, permission: string): boolean {
  return (CAN[permission] ?? []).includes(role);
}
EOF

cat > studio-web/src/auth/session.ts <<'EOF'
import type { Role } from './roles';

export interface Session { userId: string; studioId: string; role: Role }

// Email and password only. Sessions last 30 days.
export async function login(email: string, password: string): Promise<Session> {
  const user = await users.verify(email, password);
  return { userId: user.id, studioId: user.studioId, role: user.role };
}
declare const users: { verify(email: string, password: string): Promise<{ id: string; studioId: string; role: Role }> };
EOF

cat > studio-web/src/settings/studioSettings.ts <<'EOF'
import { db } from '../db';

export interface StudioSettings {
  studioId: string;
  bookingOpensDaysAhead: number;
  waitlistEnabled: boolean;
  waitlistAutoPromote: boolean;
  lateCancelFeePence: number;
  emailFooter: string;
}

export const DEFAULTS: Omit<StudioSettings, 'studioId'> = {
  bookingOpensDaysAhead: 14,
  waitlistEnabled: true,
  waitlistAutoPromote: false,
  lateCancelFeePence: 500,
  emailFooter: '',
};

export async function getSettings(studioId: string): Promise<StudioSettings> {
  const row = await db.one<Partial<StudioSettings>>('studio_settings', { studioId });
  return { studioId, ...DEFAULTS, ...row };
}

export async function updateSettings(studioId: string, patch: Partial<StudioSettings>): Promise<void> {
  await db.update('studio_settings', { studioId }, patch);
}
EOF

cat > studio-web/src/classes/createClass.ts <<'EOF'
import { db } from '../db';
import type { ClassRow } from '../db';
import { newId } from '../ids';

export interface NewClass { title: string; instructorId: string; startsAt: number; durationMinutes: number; capacity: number }

export async function createClass(studioId: string, input: NewClass, seriesId?: string): Promise<ClassRow> {
  const row: ClassRow = { id: newId('cls'), studioId, seriesId, ...input };
  await db.insert('classes', row as unknown as Record<string, unknown>);
  return row;
}
EOF

cat > studio-web/src/classes/recurring.ts <<'EOF'
import { createClass } from './createClass';
import type { NewClass } from './createClass';
import { newId } from '../ids';

const WEEK = 7 * 24 * 60 * 60 * 1000;

// A series is the same class every week, on the same weekday and time, for a number of weeks.
export async function createWeeklySeries(studioId: string, first: NewClass, weeks: number): Promise<string> {
  const seriesId = newId('ser');
  for (let i = 0; i < weeks; i++) {
    await createClass(studioId, { ...first, startsAt: first.startsAt + i * WEEK }, seriesId);
  }
  return seriesId;
}
EOF

cat > studio-web/src/classes/updateClass.ts <<'EOF'
import { db } from '../db';
import type { ClassRow } from '../db';

// One occurrence at a time. Editing a whole series is done by the caller looping over its classes.
export async function updateClass(
  classId: string,
  patch: Partial<Pick<ClassRow, 'title' | 'instructorId' | 'startsAt' | 'durationMinutes' | 'capacity'>>,
): Promise<void> {
  await db.update('classes', { id: classId }, patch);
}
EOF

cat > studio-web/src/classes/cancelClass.ts <<'EOF'
import { db } from '../db';
import type { BookingRow, ClassRow } from '../db';
import { sendEmail } from '../notifications/sendEmail';

export async function cancelClass(classId: string): Promise<void> {
  const cls = await db.one<ClassRow>('classes', { id: classId });
  await db.update('classes', { id: classId }, { cancelledAt: Date.now() });
  const bookings = await db.many<BookingRow>('bookings', { classId, status: 'booked' });
  for (const b of bookings) {
    await db.update('bookings', { id: b.id }, { status: 'cancelled' });
    await sendEmail(b.memberId, 'class_cancelled', { title: cls.title, startsAt: cls.startsAt });
  }
}
EOF

cat > studio-web/src/classes/listClasses.ts <<'EOF'
import { db } from '../db';
import type { ClassRow } from '../db';

export interface ClassListing extends ClassRow { booked: number; waitlisted: number }

export async function listClasses(studioId: string, from: number, to: number): Promise<ClassListing[]> {
  const rows = await db.many<ClassRow>('classes', { studioId });
  const inRange = rows.filter((c) => c.startsAt >= from && c.startsAt < to && !c.cancelledAt);
  const out: ClassListing[] = [];
  for (const c of inRange) {
    out.push({
      ...c,
      booked: await db.count('bookings', { classId: c.id, status: 'booked' }),
      waitlisted: await db.count('waitlist', { classId: c.id, promotedAt: undefined }),
    });
  }
  return out;
}
EOF

cat > studio-web/src/instructors/instructors.ts <<'EOF'
import { db } from '../db';
import type { InstructorRow } from '../db';
import { updateClass } from '../classes/updateClass';

export async function listInstructors(studioId: string): Promise<InstructorRow[]> {
  return db.many<InstructorRow>('instructors', { studioId });
}

// A manager changes who teaches a class. Nobody is told; booked members see the new name next time they look.
export async function assignInstructor(classId: string, instructorId: string): Promise<void> {
  await updateClass(classId, { instructorId });
}
EOF

cat > studio-web/src/bookings/createBooking.ts <<'EOF'
import { db } from '../db';
import type { BookingRow, ClassRow } from '../db';
import { newId } from '../ids';
import { getSettings } from '../settings/studioSettings';
import { joinWaitlist } from '../waitlist/joinWaitlist';
import { takeEntitlement } from '../billing/entitlements';
import { sendEmail } from '../notifications/sendEmail';

export async function createBooking(classId: string, memberId: string): Promise<BookingRow | { waitlistPosition: number }> {
  const cls = await db.one<ClassRow>('classes', { id: classId });
  const booked = await db.count('bookings', { classId, status: 'booked' });
  if (booked >= cls.capacity) {
    const settings = await getSettings(cls.studioId);
    if (!settings.waitlistEnabled) throw new Error('Class is full');
    return joinWaitlist(classId, memberId);
  }
  await takeEntitlement(memberId);
  const row: BookingRow = { id: newId('bkg'), classId, memberId, status: 'booked', createdAt: Date.now() };
  await db.insert('bookings', row as unknown as Record<string, unknown>);
  await sendEmail(memberId, 'booking_confirmed', { title: cls.title, startsAt: cls.startsAt });
  return row;
}
EOF

cat > studio-web/src/bookings/cancelBooking.ts <<'EOF'
import { db } from '../db';
import type { BookingRow, ClassRow } from '../db';
import { getSettings } from '../settings/studioSettings';
import { returnEntitlement } from '../billing/entitlements';
import { chargeFee } from '../billing/charge';
import { sendEmail } from '../notifications/sendEmail';

const LATE_CANCEL_HOURS = 12;

export async function cancelBooking(bookingId: string): Promise<BookingRow> {
  const booking = await db.one<BookingRow>('bookings', { id: bookingId });
  const cls = await db.one<ClassRow>('classes', { id: booking.classId });
  const hoursAhead = (cls.startsAt - Date.now()) / (60 * 60 * 1000);

  if (hoursAhead < LATE_CANCEL_HOURS) {
    const settings = await getSettings(cls.studioId);
    await chargeFee(booking.memberId, settings.lateCancelFeePence, 'Late cancellation');
    await db.update('bookings', { id: bookingId }, { status: 'late_cancelled' });
  } else {
    await returnEntitlement(booking.memberId);
    await db.update('bookings', { id: bookingId }, { status: 'cancelled' });
  }
  await sendEmail(booking.memberId, 'booking_cancelled', { title: cls.title, startsAt: cls.startsAt });
  return db.one<BookingRow>('bookings', { id: bookingId });
}
EOF

cat > studio-web/src/bookings/checkIn.ts <<'EOF'
import { db } from '../db';
import type { BookingRow, ClassRow } from '../db';

// Called by the member app when it scans the door code, and by the front desk list on the site.
// The server decides: the class must start within 30 minutes and the booking must be 'booked'.
export async function checkIn(classId: string, memberId: string): Promise<BookingRow> {
  const cls = await db.one<ClassRow>('classes', { id: classId });
  const minutesToStart = (cls.startsAt - Date.now()) / 60000;
  if (minutesToStart > 30 || minutesToStart < -15) throw new Error('Check-in is not open for this class');
  const booking = await db.one<BookingRow>('bookings', { classId, memberId, status: 'booked' });
  if (!booking) throw new Error('No booking for this class');
  await db.update('bookings', { id: booking.id }, { status: 'attended', checkedInAt: Date.now() });
  return { ...booking, status: 'attended' };
}
EOF

cat > studio-web/src/bookings/listBookings.ts <<'EOF'
import { db } from '../db';
import type { BookingRow, MemberRow } from '../db';

export interface RosterLine { bookingId: string; memberId: string; name: string; status: BookingRow['status'] }

// The class roster shown to front desk and instructors.
export async function roster(classId: string): Promise<RosterLine[]> {
  const bookings = await db.many<BookingRow>('bookings', { classId });
  const out: RosterLine[] = [];
  for (const b of bookings) {
    const m = await db.one<MemberRow>('members', { id: b.memberId });
    out.push({ bookingId: b.id, memberId: m.id, name: m.name, status: b.status });
  }
  return out;
}

export async function bookingsForMember(memberId: string): Promise<BookingRow[]> {
  return db.many<BookingRow>('bookings', { memberId });
}
EOF

cat > studio-web/src/waitlist/joinWaitlist.ts <<'EOF'
import { db } from '../db';
import type { WaitlistRow } from '../db';
import { newId } from '../ids';

export async function joinWaitlist(classId: string, memberId: string): Promise<{ waitlistPosition: number }> {
  const row: WaitlistRow = { id: newId('wl'), classId, memberId, joinedAt: Date.now() };
  await db.insert('waitlist', row as unknown as Record<string, unknown>);
  const ahead = await db.count('waitlist', { classId, promotedAt: undefined });
  return { waitlistPosition: ahead };
}

export async function leaveWaitlist(classId: string, memberId: string): Promise<void> {
  await db.update('waitlist', { classId, memberId }, { promotedAt: -1 });
}
EOF

cat > studio-web/src/waitlist/promote.ts <<'EOF'
import { db } from '../db';
import type { BookingRow, ClassRow, WaitlistRow } from '../db';
import { newId } from '../ids';
import { takeEntitlement } from '../billing/entitlements';
import { sendEmail } from '../notifications/sendEmail';
import { sendPush } from '../notifications/sendPush';

// Give the free spot to whoever has waited longest and still has something to pay with.
// Returns the booking, or null when the waitlist is empty or nobody on it can pay.
export async function promoteNext(classId: string): Promise<BookingRow | null> {
  const cls = await db.one<ClassRow>('classes', { id: classId });
  const waiting = (await db.many<WaitlistRow>('waitlist', { classId, promotedAt: undefined }))
    .sort((a, b) => a.joinedAt - b.joinedAt);

  for (const entry of waiting) {
    try {
      await takeEntitlement(entry.memberId);
    } catch {
      continue;
    }
    const booking: BookingRow = { id: newId('bkg'), classId, memberId: entry.memberId, status: 'booked', createdAt: Date.now() };
    await db.insert('bookings', booking as unknown as Record<string, unknown>);
    await db.update('waitlist', { id: entry.id }, { promotedAt: Date.now() });
    await sendEmail(entry.memberId, 'waitlist_promoted', { title: cls.title, startsAt: cls.startsAt });
    await sendPush(entry.memberId, 'You are in', `A spot opened in ${cls.title}.`);
    return booking;
  }
  return null;
}
EOF

cat > studio-web/src/waitlist/promote.test.ts <<'EOF'
import { describe, expect, it } from 'vitest';
import { promoteNext } from './promote';

describe('promoteNext', () => {
  it('books the member who joined first', async () => {
    const booking = await promoteNext('cls_full_two_waiting');
    expect(booking?.memberId).toBe('mem_first');
  });
  it('skips a member with no pass or membership', async () => {
    const booking = await promoteNext('cls_first_cannot_pay');
    expect(booking?.memberId).toBe('mem_second');
  });
  it('returns null on an empty waitlist', async () => {
    expect(await promoteNext('cls_nobody_waiting')).toBeNull();
  });
});
EOF

cat > studio-web/src/members/members.ts <<'EOF'
import { db } from '../db';
import type { MemberRow } from '../db';
import { newId } from '../ids';

export async function createMember(studioId: string, name: string, email: string, phone?: string): Promise<MemberRow> {
  const row: MemberRow = { id: newId('mem'), studioId, name, email, phone, createdAt: Date.now() };
  await db.insert('members', row as unknown as Record<string, unknown>);
  return row;
}

// Search matches name and email.
export async function listMembers(studioId: string, search = ''): Promise<MemberRow[]> {
  const rows = await db.many<MemberRow>('members', { studioId });
  const q = search.toLowerCase();
  return q ? rows.filter((m) => m.name.toLowerCase().includes(q) || m.email.toLowerCase().includes(q)) : rows;
}

export async function setNotes(memberId: string, notes: string): Promise<void> {
  await db.update('members', { id: memberId }, { notes });
}
EOF

cat > studio-web/src/billing/money.ts <<'EOF'
// Kettlebrook bills in pounds. Every amount in the system is an integer number of pence.
export const CURRENCY = 'GBP';

export function formatMoney(pence: number): string {
  return `£${(pence / 100).toFixed(2)}`;
}

export function sumPence(amounts: number[]): number {
  return amounts.reduce((total, p) => total + p, 0);
}
EOF

cat > studio-web/src/billing/charge.ts <<'EOF'
import { CURRENCY } from './money';
import { createInvoice } from './invoices';

// One Cardlane account per Kettlebrook studio, opened in pounds.
export async function chargeMember(memberId: string, pence: number, label: string): Promise<string> {
  const res = await cardlane.charges.create({ customer: memberId, amount: pence, currency: CURRENCY, description: label });
  await createInvoice(memberId, [{ label, pence }]);
  return res.id;
}

export async function chargeFee(memberId: string, pence: number, label: string): Promise<string> {
  return chargeMember(memberId, pence, label);
}

export async function refundCharge(chargeId: string): Promise<void> {
  await cardlane.refunds.create({ charge: chargeId });
}
declare const cardlane: any;
EOF

cat > studio-web/src/billing/invoices.ts <<'EOF'
import { db } from '../db';
import type { InvoiceRow } from '../db';
import { newId } from '../ids';
import { formatMoney, sumPence } from './money';

export async function createInvoice(memberId: string, lines: Array<{ label: string; pence: number }>): Promise<InvoiceRow> {
  const row: InvoiceRow = { id: newId('inv'), memberId, lines, totalPence: sumPence(lines.map((l) => l.pence)), issuedAt: Date.now() };
  await db.insert('invoices', row as unknown as Record<string, unknown>);
  return row;
}

export function invoiceText(invoice: InvoiceRow): string {
  const lines = invoice.lines.map((l) => `${l.label}  ${formatMoney(l.pence)}`);
  return [...lines, `Total  ${formatMoney(invoice.totalPence)}`, 'All amounts in pounds sterling.'].join('\n');
}
EOF

cat > studio-web/src/billing/memberships.ts <<'EOF'
import { db } from '../db';
import type { MembershipRow } from '../db';
import { newId } from '../ids';
import { chargeMember } from './charge';

const MONTH = 30 * 24 * 60 * 60 * 1000;
export const PLAN_PRICE_PENCE = { monthly_unlimited: 8900, monthly_8: 5900 } as const;

export async function startMembership(memberId: string, plan: MembershipRow['plan']): Promise<MembershipRow> {
  const pricePence = PLAN_PRICE_PENCE[plan];
  await chargeMember(memberId, pricePence, `Membership (${plan})`);
  const row: MembershipRow = { id: newId('msh'), memberId, plan, pricePence, status: 'active', renewsAt: Date.now() + MONTH };
  await db.insert('memberships', row as unknown as Record<string, unknown>);
  return row;
}

export async function currentMembership(memberId: string): Promise<MembershipRow | null> {
  return (await db.many<MembershipRow>('memberships', { memberId, status: 'active' }))[0] ?? null;
}

export async function cancelMembership(membershipId: string): Promise<void> {
  await db.update('memberships', { id: membershipId }, { status: 'cancelled' });
}

export async function renewDue(now: number): Promise<number> {
  const due = (await db.many<MembershipRow>('memberships', { status: 'active' })).filter((m) => m.renewsAt <= now);
  for (const m of due) {
    await chargeMember(m.memberId, m.pricePence, `Membership (${m.plan})`);
    await db.update('memberships', { id: m.id }, { renewsAt: m.renewsAt + MONTH });
  }
  return due.length;
}
EOF

cat > studio-web/src/billing/classPacks.ts <<'EOF'
import { db } from '../db';
import type { ClassPackRow } from '../db';
import { newId } from '../ids';
import { chargeMember } from './charge';

export const PACK_OF_10_PENCE = 9500;
export const DROP_IN_PENCE = 1200;

// Packs do not expire.
export async function buyPack(memberId: string): Promise<ClassPackRow> {
  await chargeMember(memberId, PACK_OF_10_PENCE, 'Pack of 10 classes');
  const row: ClassPackRow = { id: newId('pck'), memberId, classesLeft: 10, pricePence: PACK_OF_10_PENCE, boughtAt: Date.now() };
  await db.insert('class_packs', row as unknown as Record<string, unknown>);
  return row;
}
EOF

cat > studio-web/src/billing/entitlements.ts <<'EOF'
import { db } from '../db';
import type { ClassPackRow, MembershipRow } from '../db';
import { chargeMember } from './charge';
import { DROP_IN_PENCE } from './classPacks';

// What a booking is paid with, in order: an active membership, a pack with classes left, a drop-in charge.
export async function takeEntitlement(memberId: string): Promise<'membership' | 'pack' | 'drop_in'> {
  const membership = (await db.many<MembershipRow>('memberships', { memberId, status: 'active' }))[0];
  if (membership) return 'membership';
  const pack = (await db.many<ClassPackRow>('class_packs', { memberId })).find((p) => p.classesLeft > 0);
  if (pack) {
    await db.update('class_packs', { id: pack.id }, { classesLeft: pack.classesLeft - 1 });
    return 'pack';
  }
  await chargeMember(memberId, DROP_IN_PENCE, 'Drop-in class');
  return 'drop_in';
}

export async function returnEntitlement(memberId: string): Promise<void> {
  const pack = (await db.many<ClassPackRow>('class_packs', { memberId }))[0];
  if (pack) await db.update('class_packs', { id: pack.id }, { classesLeft: pack.classesLeft + 1 });
}
EOF

cat > studio-web/src/billing/payouts.ts <<'EOF'
import { db } from '../db';
import type { InvoiceRow, MemberRow, PayoutRow } from '../db';
import { newId } from '../ids';
import { CURRENCY, sumPence } from './money';

const WEEK = 7 * 24 * 60 * 60 * 1000;

// Every Monday: everything invoiced at the studio last week goes to the owner's bank account in one transfer.
export async function weeklyPayout(studioId: string, weekStarting: number): Promise<PayoutRow> {
  const members = await db.many<MemberRow>('members', { studioId });
  const ids = new Set(members.map((m) => m.id));
  const invoices = (await db.many<InvoiceRow>('invoices')).filter(
    (i) => ids.has(i.memberId) && i.issuedAt >= weekStarting && i.issuedAt < weekStarting + WEEK,
  );
  const totalPence = sumPence(invoices.map((i) => i.totalPence));
  const transfer = await cardlane.transfers.create({ destination: studioId, amount: totalPence, currency: CURRENCY });
  const row: PayoutRow = { id: newId('pay'), studioId, totalPence, weekStarting, cardlaneTransferId: transfer.id };
  await db.insert('payouts', row as unknown as Record<string, unknown>);
  return row;
}
declare const cardlane: any;
EOF

cat > studio-web/src/reports/exportCsv.ts <<'EOF'
// Turn any list of flat rows into CSV text. Column order follows the first row.
export function toCsv(rows: Array<Record<string, string | number | undefined>>): string {
  if (rows.length === 0) return '';
  const columns = Object.keys(rows[0]);
  const escape = (v: string | number | undefined) => {
    const s = v === undefined ? '' : String(v);
    return /[",\n]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
  };
  return [columns.join(','), ...rows.map((r) => columns.map((c) => escape(r[c])).join(','))].join('\n');
}
EOF

cat > studio-web/src/reports/attendance.ts <<'EOF'
import { db } from '../db';
import type { BookingRow, ClassRow, MemberRow } from '../db';

export interface AttendanceLine { classTitle: string; startsAt: number; memberName: string; memberEmail: string; status: string }

// One line per booking for every class in the range.
export async function attendance(studioId: string, from: number, to: number): Promise<AttendanceLine[]> {
  const classes = (await db.many<ClassRow>('classes', { studioId })).filter((c) => c.startsAt >= from && c.startsAt < to);
  const lines: AttendanceLine[] = [];
  for (const c of classes) {
    for (const b of await db.many<BookingRow>('bookings', { classId: c.id })) {
      const m = await db.one<MemberRow>('members', { id: b.memberId });
      lines.push({ classTitle: c.title, startsAt: c.startsAt, memberName: m.name, memberEmail: m.email, status: b.status });
    }
  }
  return lines;
}
EOF

cat > studio-web/src/reports/revenue.ts <<'EOF'
import { db } from '../db';
import type { InvoiceRow, MemberRow } from '../db';
import { formatMoney, sumPence } from '../billing/money';
import { toCsv } from './exportCsv';

export interface RevenueLine { day: string; invoices: number; totalPence: number }

export async function revenue(studioId: string, from: number, to: number): Promise<RevenueLine[]> {
  const members = await db.many<MemberRow>('members', { studioId });
  const ids = new Set(members.map((m) => m.id));
  const invoices = (await db.many<InvoiceRow>('invoices')).filter((i) => ids.has(i.memberId) && i.issuedAt >= from && i.issuedAt < to);
  const byDay = new Map<string, InvoiceRow[]>();
  for (const i of invoices) {
    const day = new Date(i.issuedAt).toISOString().slice(0, 10);
    byDay.set(day, [...(byDay.get(day) ?? []), i]);
  }
  return [...byDay.entries()].map(([day, list]) => ({ day, invoices: list.length, totalPence: sumPence(list.map((i) => i.totalPence)) }));
}

export async function revenueCsv(studioId: string, from: number, to: number): Promise<string> {
  const lines = await revenue(studioId, from, to);
  return toCsv(lines.map((l) => ({ day: l.day, invoices: l.invoices, total: formatMoney(l.totalPence) })));
}
EOF

cat > studio-web/src/notifications/templates.ts <<'EOF'
export type TemplateName =
  | 'booking_confirmed'
  | 'booking_cancelled'
  | 'waitlist_promoted'
  | 'class_cancelled'
  | 'membership_renewed'
  | 'welcome';

export const SUBJECTS: Record<TemplateName, string> = {
  booking_confirmed: 'You are booked: {{title}}',
  booking_cancelled: 'Booking cancelled: {{title}}',
  waitlist_promoted: 'A spot opened: you are in {{title}}',
  class_cancelled: '{{title}} has been cancelled',
  membership_renewed: 'Your membership has renewed',
  welcome: 'Welcome to the studio',
};
EOF

cat > studio-web/src/notifications/sendEmail.ts <<'EOF'
import { db } from '../db';
import type { MemberRow } from '../db';
import { SUBJECTS } from './templates';
import type { TemplateName } from './templates';

const FROM = 'Kettlebrook <bookings@kettlebrook.example>';

export async function sendEmail(memberId: string, template: TemplateName, data: Record<string, string | number>): Promise<void> {
  const member = await db.one<MemberRow>('members', { id: memberId });
  const subject = SUBJECTS[template].replace(/\{\{(\w+)\}\}/g, (_, key) => String(data[key] ?? ''));
  await mail.send({ from: FROM, to: member.email, subject, template, data });
}
declare const mail: { send(message: Record<string, unknown>): Promise<void> };
EOF

cat > studio-web/src/notifications/sendPush.ts <<'EOF'
import { db } from '../db';

// Push goes to every device the member has signed in on. Members without the app get nothing.
export async function sendPush(memberId: string, title: string, body: string): Promise<void> {
  const tokens = await db.many<{ token: string }>('push_tokens', { memberId });
  for (const t of tokens) await pushGateway.send(t.token, { title, body });
}
export async function savePushToken(memberId: string, token: string): Promise<void> {
  await db.insert('push_tokens', { memberId, token });
}
declare const pushGateway: { send(token: string, message: { title: string; body: string }): Promise<void> };
EOF

cat > studio-web/src/jobs/daily.ts <<'EOF'
import { db } from '../db';
import type { StudioRow } from '../db';
import { renewDue } from '../billing/memberships';
import { weeklyPayout } from '../billing/payouts';

// The only scheduled job. Runs once a day at 03:00. Anything that needs to happen more often has no home yet.
export async function daily(now: number): Promise<void> {
  await renewDue(now);
  if (new Date(now).getUTCDay() === 1) {
    for (const studio of await db.many<StudioRow>('studios')) {
      await weeklyPayout(studio.id, now - 7 * 24 * 60 * 60 * 1000);
    }
  }
}
EOF

cat > studio-web/src/ids.ts <<'EOF'
let n = 0;
export function newId(prefix: string): string {
  n += 1;
  return `${prefix}_${Date.now().toString(36)}${n.toString(36)}`;
}
EOF

cat > studio-web/src/api/routes.ts <<'EOF'
import { can } from '../auth/roles';
import type { Session } from '../auth/session';
import { listClasses } from '../classes/listClasses';
import { createClass } from '../classes/createClass';
import { createWeeklySeries } from '../classes/recurring';
import { updateClass } from '../classes/updateClass';
import { cancelClass } from '../classes/cancelClass';
import { assignInstructor, listInstructors } from '../instructors/instructors';
import { createBooking } from '../bookings/createBooking';
import { cancelBooking } from '../bookings/cancelBooking';
import { checkIn } from '../bookings/checkIn';
import { bookingsForMember, roster } from '../bookings/listBookings';
import { leaveWaitlist } from '../waitlist/joinWaitlist';
import { createMember, listMembers, setNotes } from '../members/members';
import { buyPack } from '../billing/classPacks';
import { cancelMembership, currentMembership, startMembership } from '../billing/memberships';
import { savePushToken } from '../notifications/sendPush';
import { attendance } from '../reports/attendance';
import { revenue, revenueCsv } from '../reports/revenue';
import { getSettings, updateSettings } from '../settings/studioSettings';

type Handler = (s: Session, input: any) => unknown;
const guard = (permission: string, h: Handler): Handler => (s, input) => {
  if (!can(s.role, permission)) throw new Error('Forbidden');
  return h(s, input);
};

export const routes: Record<string, Handler> = {
  // schedule
  'GET /classes': (s, q) => listClasses(s.studioId, q.from, q.to),
  'POST /classes': guard('classes.write', (s, b) => createClass(s.studioId, b)),
  'POST /classes/series': guard('classes.write', (s, b) => createWeeklySeries(s.studioId, b.first, b.weeks)),
  'PATCH /classes/:id': guard('classes.write', (_s, b) => updateClass(b.id, b.patch)),
  'POST /classes/:id/cancel': guard('classes.write', (_s, b) => cancelClass(b.id)),
  'GET /instructors': (s) => listInstructors(s.studioId),
  'POST /classes/:id/instructor': guard('classes.write', (_s, b) => assignInstructor(b.id, b.instructorId)),

  // bookings
  'POST /classes/:id/book': (_s, b) => createBooking(b.id, b.memberId),
  'POST /bookings/:id/cancel': (_s, b) => cancelBooking(b.id),
  'POST /classes/:id/check-in': (_s, b) => checkIn(b.id, b.memberId),
  'GET /classes/:id/roster': guard('reports.attendance', (_s, q) => roster(q.id)),
  'GET /me/bookings': (s) => bookingsForMember(s.userId),
  'POST /classes/:id/waitlist/leave': (_s, b) => leaveWaitlist(b.id, b.memberId),

  // members and billing
  'GET /members': guard('members.read', (s, q) => listMembers(s.studioId, q.search)),
  'POST /members': guard('members.write', (s, b) => createMember(s.studioId, b.name, b.email, b.phone)),
  'PUT /members/:id/notes': guard('members.write', (_s, b) => setNotes(b.id, b.notes)),
  'POST /me/packs': (s) => buyPack(s.userId),
  'GET /me/membership': (s) => currentMembership(s.userId),
  'POST /me/membership': (s, b) => startMembership(s.userId, b.plan),
  'POST /me/membership/cancel': (_s, b) => cancelMembership(b.membershipId),
  'POST /me/push-token': (s, b) => savePushToken(s.userId, b.token),

  // reports
  'GET /reports/attendance': guard('reports.attendance', (s, q) => attendance(s.studioId, q.from, q.to)),
  'GET /reports/revenue': (s, q) => revenue(s.studioId, q.from, q.to),
  'GET /reports/revenue.csv': guard('reports.revenue', (s, q) => revenueCsv(s.studioId, q.from, q.to)),

  // settings
  'GET /settings': (s) => getSettings(s.studioId),
  'PATCH /settings': guard('settings.write', (s, b) => updateSettings(s.studioId, b)),
};
EOF

# ================================================================ member-app
cat > member-app/README.md <<'EOF'
# member-app

The Kettlebrook app for studio members, iOS and Android, React Native. Members browse the schedule, book and cancel, see their bookings, check in at the door and manage their membership.

- `src/api/client.ts` every call to the API (`../studio-web`).
- `src/screens/` one file per screen.
- `src/components/` shared pieces.
- `src/lib/` formatting, push registration, theme.

The app needs a connection for everything it does. Nothing is stored on the device except the session token.
EOF

cat > member-app/package.json <<'EOF'
{
  "name": "kettlebrook-member-app",
  "private": true,
  "version": "4.8.2",
  "scripts": { "start": "react-native start", "ios": "react-native run-ios", "android": "react-native run-android", "test": "jest" },
  "dependencies": {
    "react": "18.3.1",
    "react-native": "0.75.0",
    "@react-navigation/native": "^6.1.0",
    "@react-navigation/bottom-tabs": "^6.6.0",
    "react-native-camera-kit": "^14.0.0",
    "react-native-keychain": "^8.2.0"
  },
  "devDependencies": { "typescript": "^5.5.0", "jest": "^29.7.0" }
}
EOF

cat > member-app/src/api/client.ts <<'EOF'
import { getToken } from '../lib/session';

const BASE = 'https://api.kettlebrook.example';

// Every call goes straight to the server. A failed call throws; screens show the error and a retry button.
async function call<T>(method: string, path: string, body?: unknown): Promise<T> {
  const res = await fetch(`${BASE}${path}`, {
    method,
    headers: { authorization: `Bearer ${await getToken()}`, 'content-type': 'application/json' },
    body: body ? JSON.stringify(body) : undefined,
  });
  if (!res.ok) throw new Error((await res.json()).message ?? 'Something went wrong');
  return res.json() as Promise<T>;
}

export interface ClassListing {
  id: string; title: string; instructorId: string; startsAt: number; durationMinutes: number;
  capacity: number; booked: number; waitlisted: number;
}
export interface Instructor { id: string; name: string; photoUrl?: string }
export interface Booking { id: string; classId: string; status: string; createdAt: number }
export interface Membership { id: string; plan: string; pricePence: number; status: string; renewsAt: number }

export const api = {
  classes: (from: number, to: number) => call<ClassListing[]>('GET', `/classes?from=${from}&to=${to}`),
  instructors: () => call<Instructor[]>('GET', '/instructors'),
  book: (classId: string, memberId: string) => call<Booking | { waitlistPosition: number }>('POST', `/classes/${classId}/book`, { memberId }),
  cancel: (bookingId: string) => call<Booking>('POST', `/bookings/${bookingId}/cancel`),
  myBookings: () => call<Booking[]>('GET', '/me/bookings'),
  checkIn: (classId: string, memberId: string) => call<Booking>('POST', `/classes/${classId}/check-in`, { memberId }),
  membership: () => call<Membership | null>('GET', '/me/membership'),
  startMembership: (plan: string) => call<Membership>('POST', '/me/membership', { plan }),
  buyPack: () => call<{ classesLeft: number }>('POST', '/me/packs'),
  registerPush: (token: string) => call<void>('POST', '/me/push-token', { token }),
};
EOF

cat > member-app/src/lib/session.ts <<'EOF'
import * as Keychain from 'react-native-keychain';

export async function getToken(): Promise<string> {
  const creds = await Keychain.getGenericPassword();
  return creds ? creds.password : '';
}

export async function saveToken(memberId: string, token: string): Promise<void> {
  await Keychain.setGenericPassword(memberId, token);
}

export async function memberId(): Promise<string> {
  const creds = await Keychain.getGenericPassword();
  return creds ? creds.username : '';
}
EOF

cat > member-app/src/lib/formatPrice.ts <<'EOF'
// Prices come from the API in pence.
export function formatPrice(pence: number): string {
  const pounds = pence / 100;
  return pounds % 1 === 0 ? `£${pounds}` : `£${pounds.toFixed(2)}`;
}
EOF

cat > member-app/src/lib/dates.ts <<'EOF'
const DAYS = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

export function dayLabel(ts: number): string {
  const d = new Date(ts);
  return `${DAYS[d.getDay()]} ${d.getDate()}`;
}

export function timeLabel(ts: number): string {
  const d = new Date(ts);
  return `${String(d.getHours()).padStart(2, '0')}:${String(d.getMinutes()).padStart(2, '0')}`;
}

export function startOfDay(ts: number): number {
  const d = new Date(ts);
  d.setHours(0, 0, 0, 0);
  return d.getTime();
}
EOF

cat > member-app/src/lib/theme.ts <<'EOF'
// One theme. Components import these directly.
export const colors = {
  background: '#FFFFFF',
  surface: '#F4F1EC',
  text: '#1D1B18',
  muted: '#6F6A62',
  accent: '#C2552D',
  danger: '#A4262C',
};
export const space = { xs: 4, sm: 8, md: 16, lg: 24 };
EOF

cat > member-app/src/lib/push.ts <<'EOF'
import { api } from '../api/client';

// Ask once, on first launch after sign-in. The token is sent to the server and nothing else is kept.
export async function registerForPush(): Promise<void> {
  const granted = await notifications.requestPermission();
  if (!granted) return;
  await api.registerPush(await notifications.getToken());
}
declare const notifications: { requestPermission(): Promise<boolean>; getToken(): Promise<string> };
EOF

cat > member-app/src/components/ClassCard.tsx <<'EOF'
import { Pressable, Text, View } from 'react-native';
import type { ClassListing, Instructor } from '../api/client';
import { timeLabel } from '../lib/dates';
import { colors, space } from '../lib/theme';

interface Props { item: ClassListing; instructor?: Instructor; onPress: () => void }

export function ClassCard({ item, instructor, onPress }: Props) {
  const full = item.booked >= item.capacity;
  return (
    <Pressable onPress={onPress} style={{ backgroundColor: colors.surface, padding: space.md, marginBottom: space.sm }}>
      <Text style={{ color: colors.text, fontWeight: '600' }}>{timeLabel(item.startsAt)} · {item.title}</Text>
      <Text style={{ color: colors.muted }}>{instructor ? instructor.name : ''} · {item.durationMinutes} min</Text>
      {full && <View><Text style={{ color: colors.danger }}>Full · join waitlist</Text></View>}
    </Pressable>
  );
}
EOF

cat > member-app/src/components/PrimaryButton.tsx <<'EOF'
import { Pressable, Text } from 'react-native';
import { colors, space } from '../lib/theme';

export function PrimaryButton({ label, onPress, disabled }: { label: string; onPress: () => void; disabled?: boolean }) {
  return (
    <Pressable onPress={onPress} disabled={disabled} style={{ backgroundColor: disabled ? colors.muted : colors.accent, padding: space.md }}>
      <Text style={{ color: '#FFFFFF', textAlign: 'center', fontWeight: '600' }}>{label}</Text>
    </Pressable>
  );
}
EOF

cat > member-app/src/screens/ScheduleScreen.tsx <<'EOF'
import { useEffect, useState } from 'react';
import { FlatList, Text, View } from 'react-native';
import { api } from '../api/client';
import type { ClassListing, Instructor } from '../api/client';
import { ClassCard } from '../components/ClassCard';
import { dayLabel, startOfDay } from '../lib/dates';
import { colors, space } from '../lib/theme';

const DAY = 24 * 60 * 60 * 1000;

export function ScheduleScreen({ navigation }: any) {
  const [day, setDay] = useState(startOfDay(Date.now()));
  const [classes, setClasses] = useState<ClassListing[]>([]);
  const [instructors, setInstructors] = useState<Record<string, Instructor>>({});
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    api.classes(day, day + DAY).then(setClasses).catch((e) => setError(e.message));
  }, [day]);

  useEffect(() => {
    api.instructors().then((list) => setInstructors(Object.fromEntries(list.map((i) => [i.id, i]))));
  }, []);

  return (
    <View style={{ flex: 1, backgroundColor: colors.background, padding: space.md }}>
      <View style={{ flexDirection: 'row', marginBottom: space.md }}>
        {[0, 1, 2, 3, 4, 5, 6].map((n) => (
          <Text key={n} onPress={() => setDay(startOfDay(Date.now()) + n * DAY)} style={{ marginRight: space.md, color: colors.text }}>
            {dayLabel(startOfDay(Date.now()) + n * DAY)}
          </Text>
        ))}
      </View>
      {error && <Text style={{ color: colors.danger }}>{error}</Text>}
      <FlatList
        data={classes}
        keyExtractor={(c) => c.id}
        renderItem={({ item }) => (
          <ClassCard item={item} instructor={instructors[item.instructorId]} onPress={() => navigation.navigate('ClassDetail', { item })} />
        )}
      />
    </View>
  );
}
EOF

cat > member-app/src/screens/ClassDetailScreen.tsx <<'EOF'
import { useState } from 'react';
import { Text, View } from 'react-native';
import { api } from '../api/client';
import { PrimaryButton } from '../components/PrimaryButton';
import { dayLabel, timeLabel } from '../lib/dates';
import { memberId } from '../lib/session';
import { colors, space } from '../lib/theme';

export function ClassDetailScreen({ route }: any) {
  const { item } = route.params;
  const [message, setMessage] = useState<string | null>(null);
  const full = item.booked >= item.capacity;

  async function book() {
    try {
      const result = await api.book(item.id, await memberId());
      setMessage('waitlistPosition' in result ? 'You are on the waitlist.' : 'You are booked.');
    } catch (e: any) {
      setMessage(e.message);
    }
  }

  return (
    <View style={{ flex: 1, backgroundColor: colors.background, padding: space.lg }}>
      <Text style={{ fontSize: 22, color: colors.text }}>{item.title}</Text>
      <Text style={{ color: colors.muted, marginBottom: space.lg }}>
        {dayLabel(item.startsAt)} at {timeLabel(item.startsAt)} · {item.durationMinutes} min
      </Text>
      <PrimaryButton label={full ? 'Join waitlist' : 'Book'} onPress={book} />
      {message && <Text style={{ marginTop: space.md, color: colors.text }}>{message}</Text>}
    </View>
  );
}
EOF

cat > member-app/src/screens/BookingsScreen.tsx <<'EOF'
import { useEffect, useState } from 'react';
import { FlatList, Text, View } from 'react-native';
import { api } from '../api/client';
import type { Booking } from '../api/client';
import { PrimaryButton } from '../components/PrimaryButton';
import { colors, space } from '../lib/theme';

export function BookingsScreen() {
  const [bookings, setBookings] = useState<Booking[]>([]);
  const load = () => api.myBookings().then((all) => setBookings(all.filter((b) => b.status === 'booked')));

  useEffect(() => {
    load();
  }, []);

  return (
    <View style={{ flex: 1, backgroundColor: colors.background, padding: space.md }}>
      <FlatList
        data={bookings}
        keyExtractor={(b) => b.id}
        ListEmptyComponent={<Text style={{ color: colors.muted }}>No upcoming bookings.</Text>}
        renderItem={({ item }) => (
          <View style={{ backgroundColor: colors.surface, padding: space.md, marginBottom: space.sm }}>
            <Text style={{ color: colors.text }}>Class {item.classId}</Text>
            <PrimaryButton label="Cancel booking" onPress={() => api.cancel(item.id).then(load)} />
          </View>
        )}
      />
    </View>
  );
}
EOF

cat > member-app/src/screens/CheckInScreen.tsx <<'EOF'
import { useState } from 'react';
import { Text, View } from 'react-native';
import { Camera } from 'react-native-camera-kit';
import { api } from '../api/client';
import { memberId } from '../lib/session';
import { colors, space } from '../lib/theme';

// The door code is a QR code holding the class id. The server decides whether check-in is open.
export function CheckInScreen() {
  const [message, setMessage] = useState('Point the camera at the code on the studio door.');

  async function onCode(classId: string) {
    try {
      await api.checkIn(classId, await memberId());
      setMessage('Checked in. Enjoy your class.');
    } catch (e: any) {
      setMessage(e.message);
    }
  }

  return (
    <View style={{ flex: 1, backgroundColor: colors.background }}>
      <Camera style={{ flex: 1 }} scanBarcode onReadCode={(e: any) => onCode(e.nativeEvent.codeStringValue)} />
      <Text style={{ padding: space.md, color: colors.text }}>{message}</Text>
    </View>
  );
}
EOF

cat > member-app/src/screens/MembershipScreen.tsx <<'EOF'
import { useEffect, useState } from 'react';
import { Text, View } from 'react-native';
import { api } from '../api/client';
import type { Membership } from '../api/client';
import { PrimaryButton } from '../components/PrimaryButton';
import { formatPrice } from '../lib/formatPrice';
import { colors, space } from '../lib/theme';

export function MembershipScreen() {
  const [membership, setMembership] = useState<Membership | null>(null);

  useEffect(() => {
    api.membership().then(setMembership);
  }, []);

  if (!membership) {
    return (
      <View style={{ flex: 1, backgroundColor: colors.background, padding: space.lg }}>
        <Text style={{ color: colors.text, marginBottom: space.md }}>You do not have a membership.</Text>
        <PrimaryButton label={`Unlimited · ${formatPrice(8900)} a month`} onPress={() => api.startMembership('monthly_unlimited').then(setMembership)} />
        <PrimaryButton label={`8 classes · ${formatPrice(5900)} a month`} onPress={() => api.startMembership('monthly_8').then(setMembership)} />
        <PrimaryButton label={`Pack of 10 · ${formatPrice(9500)}`} onPress={() => api.buyPack()} />
      </View>
    );
  }

  return (
    <View style={{ flex: 1, backgroundColor: colors.background, padding: space.lg }}>
      <Text style={{ fontSize: 22, color: colors.text }}>{membership.plan === 'monthly_unlimited' ? 'Unlimited' : '8 classes a month'}</Text>
      <Text style={{ color: colors.muted }}>{formatPrice(membership.pricePence)} a month</Text>
    </View>
  );
}
EOF

cat > member-app/src/screens/ProfileScreen.tsx <<'EOF'
import { Text, View } from 'react-native';
import { PrimaryButton } from '../components/PrimaryButton';
import { saveToken } from '../lib/session';
import { colors, space } from '../lib/theme';

export function ProfileScreen({ navigation }: any) {
  return (
    <View style={{ flex: 1, backgroundColor: colors.background, padding: space.lg }}>
      <Text style={{ fontSize: 22, color: colors.text, marginBottom: space.lg }}>Your profile</Text>
      <PrimaryButton label="Membership" onPress={() => navigation.navigate('Membership')} />
      <PrimaryButton label="Sign out" onPress={() => saveToken('', '').then(() => navigation.navigate('SignIn'))} />
    </View>
  );
}
EOF

cat > member-app/src/App.tsx <<'EOF'
import { NavigationContainer } from '@react-navigation/native';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { useEffect } from 'react';
import { ScheduleScreen } from './screens/ScheduleScreen';
import { BookingsScreen } from './screens/BookingsScreen';
import { CheckInScreen } from './screens/CheckInScreen';
import { ProfileScreen } from './screens/ProfileScreen';
import { registerForPush } from './lib/push';

const Tabs = createBottomTabNavigator();

export default function App() {
  useEffect(() => {
    registerForPush();
  }, []);

  return (
    <NavigationContainer>
      <Tabs.Navigator>
        <Tabs.Screen name="Schedule" component={ScheduleScreen} />
        <Tabs.Screen name="Bookings" component={BookingsScreen} />
        <Tabs.Screen name="Check in" component={CheckInScreen} />
        <Tabs.Screen name="Profile" component={ProfileScreen} />
      </Tabs.Navigator>
    </NavigationContainer>
  );
}
EOF

# ================================================================ feature requests export
cat > feature-requests/README.md <<'EOF'
# Feature requests export

Exported from the request tracker on 2 November 2026 for hack week planning. 60 open requests.

- `requests.csv` one row per request, with the tracker's columns.
- `FR-001.md` to `FR-060.md` the full text of each request.

Some requests link to a spec in the product wiki.
EOF

# title|area|requested by|votes|feasible in 1 week?|spec slug or -|what|why
cat > .requests-table.tmp <<'EOF'
Show the instructor's photo on the class card|Member app|App store reviews|12|Yes|-|Members want to see who is teaching before they book. Show the instructor's photo next to their name on each class in the schedule.|New members pick classes by teacher and do not know the names yet.
Front desk check-in from the class list|Bookings|Front desk panel|27|Yes|-|When a member has no phone with them, the front desk should be able to tick them in from the class roster on the site.|Today staff write names on paper and nobody enters them afterwards, so attendance is wrong.
Dark mode in the member app|Member app|App store reviews|44||-|A dark theme that follows the phone setting.|Most requested item in app store reviews this year. Early morning classes.
Late-cancel cut-off set by each studio|Bookings|Studio success|19|Yes|-|The late cancellation window is 12 hours for everyone. Studios want to set their own: some want 2 hours, some want 24.|Hot yoga studios with waiting lists want a long window. Small studios want a short one.
Corporate memberships|Memberships|Sales|23|No|corporate-memberships|A company pays for its staff to attend. Who qualifies, how the company is invoiced and what happens when someone leaves the company are set out in the spec.|Three studio groups have lost corporate deals to competitors.
Birthday email to members|Notifications|Studio owner call|8|Yes|-|Send each member an email on their birthday, with a message the studio can edit.|Owners do this by hand from a spreadsheet.
Add booked classes to my phone calendar|Member app|App store reviews|36||-|After booking I want the class in my phone calendar with the time and the studio address, without typing it in.|Members forget classes and get charged the late fee.
Classes every two weeks|Schedule|Support|11|Yes|-|A repeating class can only repeat weekly. Studios run some workshops every second week and have to create each one by hand.|Comes up in support about twice a month.
Instructor pay report|Reports|Studio owner call|21|No|-|A monthly report of classes taught by each instructor multiplied by their rate per class, so the owner can pay them. Instructors have different rates and some are paid per attendee.|Owners build this in a spreadsheet from the attendance report every month.
Show spots left on the schedule|Member app|Front desk panel|29|Yes|-|On each class in the app, show how many spots are left when it is nearly full. For example "3 left".|People book faster when they see a class is filling up, and front desk gets fewer calls asking.
Auto-promote from the waitlist when someone cancels|Waitlist|Studio success|52|No|-|When a booked member cancels, the next person on the waitlist should get the spot automatically and be told. Today front desk watches the list and books people in by hand.|Biggest complaint from busy studios. Spots go empty because nobody was at the desk when the cancellation came in.
Freeze a membership for a month|Memberships|Support|33|No|-|A member going on holiday or injured wants to pause for a month: no charge, no bookings, and then it starts again by itself.|Today they cancel, and many do not come back.
Gift cards|Payments|Studio owner call|26|No|-|Sell a gift card for an amount or for a pack of classes. The receiver redeems it with a code in the app or at the desk. A balance can be used across several purchases.|Christmas and Mother's Day. Studios sell paper vouchers and track them in a notebook.
All my studios in one dashboard|Reports|Sales|17|No|-|An owner with several locations wants one screen with bookings, revenue and attendance for all of them, and to switch between them without logging out.|Needed for studio groups. Today each location is a separate login.
Push reminder two hours before class|Notifications|App store reviews|31|Yes|-|Send a push notification two hours before a booked class.|Fewer no-shows. Members ask for it constantly.
Family accounts|Memberships|Support|28|No|family-accounts|A parent books and pays for their children from one login. The rules for who can book what and how passes are shared are in the spec.|Kids' yoga and family swim studios cannot use us properly.
Export the revenue report as CSV|Reports|Studio owner call|14|Yes|-|Owners want to download the revenue report as a file for their accountant.|Accountants ask for it every quarter.
Video link on a class|Schedule|Studio success|9|Yes|-|For online classes, let the studio paste a video meeting link on the class. Booked members see the link in the app from 15 minutes before the start.|A few studios still run hybrid classes and email the link by hand.
Text me when a waitlist spot opens|Waitlist|App store reviews|38||-|If I am on the waitlist and a spot opens, send me a text message. I do not always see emails in time.|Members miss spots because the email arrives while they are at work.
Check in at the door without signal|Member app|Front desk panel|24|No|-|Many studios are in basements. The app should let a member check in with no connection and send it to the server later, when the phone is back online.|Queues at the door while people hunt for signal. Staff wave them through and attendance is lost.
Membership pass in the phone wallet|Member app|App store reviews|15|No|-|A pass in the phone's wallet that shows the membership and can be scanned at the door.|Members expect it from gym apps.
Class packs that expire|Payments|Studio owner call|22|Yes|-|Packs of ten never expire. Studios want to set an expiry, such as six months from purchase, and have unused classes lapse.|Studios carry years of unused classes as a liability.
Hand a class to a cover teacher|Instructors|Instructor panel|34||-|An instructor who cannot teach should be able to offer the class to other instructors. One of them accepts, the manager approves, and booked members are told about the change.|Today it happens in a group chat, and members turn up to a different teacher without warning.
Member notes at check-in|Bookings|Instructor panel|18|Yes|-|Show the member's notes, such as injuries or pregnancy, on the class roster so the instructor sees them before class.|Notes exist but nobody sees them when it matters.
Spanish in the member app|Member app|Sales|20|No|-|The whole app in Spanish, with the language following the phone setting.|Two studio groups in Spain are waiting on this.
Show my place on the waitlist|Waitlist|App store reviews|16|Yes|-|When I join a waitlist, tell me my position and show it on my bookings.|Members do not know whether to keep the evening free.
Peak and off-peak prices|Payments|Studio owner call|25|No|peak-off-peak-pricing|Different drop-in and pack prices by time of day and day of week. The price rules and how they interact with memberships are in the spec.|Studios want to fill daytime classes.
Double points on off-peak classes in the Loyalty Ledger|Memberships|Studio success|13|Yes|-|Extend the Loyalty Ledger so that off-peak classes earn double points. Should be a small change to the points rule.|Studios want to push daytime attendance.
Refund part of a class pack|Payments|Support|10||-|When a member moves away, refund the unused classes in a pack at the price they paid per class.|Support does it by hand with a full refund and a new charge.
Cancel a whole day of classes at once|Schedule|Studio owner call|12|Yes|-|On a snow day, cancel every class that day in one action. Each booked member gets one message even if they had two classes.|Owners cancel one by one from their phone at six in the morning.
Instructor view in the app|Member app|Instructor panel|30|No|-|Instructors want to sign in to the app as themselves, see their classes and who is booked, and tick people in.|Instructors do not carry laptops. They ask front desk for a printout.
Search members by phone number|Admin|Front desk panel|9|Yes|-|The member search should also find people by phone number.|At the desk people give their number, not their email.
Prices in euros for the Dublin studios|Payments|Sales|18|Yes|-|Our two Dublin studios need to charge in euros. Should just be a currency setting per studio and the euro sign instead of the pound sign.|Signed customers. They are charging in pounds today and members complain.
Send invoices to the accounting package|Integrations|Studio owner call|19|No|-|Every invoice and payout should appear in the studio's accounting software automatically, with the right tax codes.|Accountants retype everything monthly.
Cancel a class that is too empty|Schedule|Studio success|14||-|If fewer than a set number of people are booked three hours before a class, cancel it automatically and tell the people who booked and the instructor.|Studios pay instructors for classes with one person in them.
Substitute instructor flow|Instructors|Studio success|22|No|-|When a teacher is ill the studio needs a proper way to find a substitute: request cover, another teacher picks it up, the manager confirms, and members get notified of the new teacher.|Managers spend Sunday evenings on the phone.
Rate the class afterwards|Member app|Studio owner call|11||-|After a class, ask the member for one to five stars and an optional comment. Owners see averages by class and by instructor.|Owners have no feedback except who stops coming.
Bring a friend credit|Memberships|Sales|16||referral-credit|A member who brings a new person gets a free class. What counts as new, when the credit is given and the limits are in the spec.|Word of mouth is how studios grow.
Front desk should not see revenue|Admin|Studio owner call|7|Yes|-|Front desk staff can open the revenue report. Only owners and managers should.|An owner found a receptionist discussing the week's takings.
Self check-in on a tablet at the door|Bookings|Front desk panel|20|No|-|A locked-down screen on a tablet where members type their name or scan a code to check in without staff.|Small studios have nobody on the desk for early classes.
Calendar sync for bookings|Integrations|Support|21|Yes|-|Give each member a calendar feed, or an .ics file per booking, so their classes show up in whatever calendar they use and disappear when they cancel.|Asked for in support every week.
Show the renewal date in the app|Member app|Support|8|Yes|-|On the membership screen, show the date the membership renews next.|People are surprised by the charge and ask support.
Emails from the studio's own name|Notifications|Studio owner call|13|Yes|-|Booking emails come from Kettlebrook. They should show the studio's name as the sender.|Members do not recognise the sender and emails go to spam.
Two-step login for owners|Admin|Sales|9|No|-|Owners want a second step at login, with a code from an authenticator app.|Asked for by the IT people at two studio groups.
Download the attendance list as CSV|Reports|Front desk panel|23|Yes|-|Download the attendance report as a file that opens in a spreadsheet.|Studios copy and paste it from the screen for insurance and for instructor pay.
Rooms|Schedule|Studio success|17|No|-|Studios with two rooms need each class to be in a room, and the schedule to stop them double-booking a room. Capacity should come from the room.|Clashes happen every week at bigger studios.
Intro price for a first visit|Payments|Sales|15||-|A lower drop-in price the first time someone comes.|Every studio runs an intro offer and does it with manual refunds.
Merge duplicate members|Admin|Support|12|No|-|People sign up twice with two emails. Staff need to merge the two profiles: bookings, passes and payments all moved to one.|Support gets these weekly and fixes them in the database.
Courses booked as one purchase|Schedule|Studio owner call|27|No|courses|A six-week beginners course sold as one item with one price. Booking rules, missed-session rules and how it shows on the schedule are in the spec.|Courses are a big part of revenue for beginners studios.
Waiver before the first class|Bookings|Studio owner call|24|No|-|A new member must read and sign the studio's waiver in the app before their first booking. The studio can edit the text and see who has signed.|Insurance requires it. Studios use paper.
Weekly numbers by email|Reports|Studio owner call|10|Yes|-|Every Monday, email the owner last week's bookings, attendance and revenue against the week before.|Owners do not log in to look at reports.
SMS alert for waitlist promotion|Notifications|Studio success|29|No|-|Members on a waitlist should get an SMS as soon as they are moved into the class, as well as the email.|Email is too slow for a spot that opens two hours before class.
Sell retail at the desk|Payments|Studio owner call|14|No|-|Sell water, mats and clothing at the front desk: a product list, stock counts, and a sale charged to the member's card on file or a card reader.|Studios run a second till for retail.
Change capacity for one class|Schedule|Front desk panel|6|Yes|-|When a class moves to the small room for one day, change its capacity for that day only.|Staff are not sure whether this is possible and ask support.
Private classes hidden from the app|Schedule|Studio owner call|9|Yes|-|Mark a class as private so it does not show on the member schedule. Staff book people into it from the site.|Studios run private sessions and teacher training on the same calendar.
Release the spot of a late arrival|Waitlist|Studio success|11||-|Five minutes after the start, if a booked member has not checked in, give their spot to someone on the waitlist who is already at the studio.|Full classes start with empty mats.
Instructor availability|Instructors|Instructor panel|19|No|instructor-availability|Instructors mark when they can teach and managers build the schedule against it. The rules are in the spec.|Scheduling is done over text messages.
Follow an instructor|Member app|App store reviews|13||-|Let me favourite an instructor and tell me when they add a new class.|Members follow teachers more than studios.
Directions to the studio|Member app|App store reviews|5|Yes|-|On the class screen, show the studio address with a button that opens it in the maps app.|New members get lost.
Annual membership|Memberships|Sales|22|No|-|An annual membership paid once a year at a discount, next to the monthly ones.|Studios want cash up front in January.
EOF

awk -F'|' '
BEGIN {
  split("30 31 31 30 31", mlen, " ");
  csv = "feature-requests/requests.csv";
  print "ID,Title,Area,Requested by,Votes,Created,Feasible in 1 week?,Spec" > csv;
}
{
  id = sprintf("FR-%03d", NR);
  off = (NR - 1) * 2 + (NR % 3); mon = 6; i = 1;
  while (off >= mlen[i]) { off -= mlen[i]; i++; mon++ }
  created = sprintf("2026-%02d-%02d", mon, off + 1);
  spec = ($6 == "-") ? "" : "https://wiki.kettlebrook.example/specs/" $6;
  printf "%s,%s,%s,%s,%s,%s,%s,%s\n", id, $1, $2, $3, $4, created, $5, spec > csv;
  file = "feature-requests/" id ".md";
  printf "# %s: %s\n\n", id, $1 > file;
  printf "| | |\n|---|---|\n| Area | %s |\n| Requested by | %s |\n| Votes | %s |\n| Created | %s |\n| Status | Open |\n", $2, $3, $4, created > file;
  if (spec != "") printf "| Spec | %s |\n", spec > file;
  printf "\n## What is asked\n\n%s\n\n## Why\n\n%s\n", $7, $8 > file;
  close(file);
}' .requests-table.tmp
rm -f .requests-table.tmp
