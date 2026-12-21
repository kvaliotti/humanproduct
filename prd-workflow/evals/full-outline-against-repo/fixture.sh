#!/usr/bin/env bash
# Matloop: an invented class-booking product. A small codebase and docs the PRD writer can read.
mkdir -p docs src/routes db test

cat > README.md <<'MD'
# Matloop

Booking for independent yoga and pilates studios. Members book classes from their studio's page. Studio staff run
the timetable from the admin screens.

Stage: live with 14 studios and about 2,300 active members. One developer. Changes ship straight to production.

## Stack

Node 20, Express, SQLite (better-sqlite3), server-rendered EJS views. Tests: `npm test` (node:test).

## Layout

- `src/config.js`: the product rules that are numbers
- `src/bookings.js`: booking and cancelling
- `src/notifications.js`: everything we send to members
- `src/routes/member.js`, `src/routes/admin.js`
- `db/schema.sql`
- `docs/product-rules.md`: how the product behaves today, in words
- `docs/decisions.md`: what we decided and why
MD

cat > docs/product-rules.md <<'MD'
# Product rules (current behaviour)

## Paying for classes

- Members hold class credits (packs of 5, 10 or 20) or an Unlimited monthly plan.
- Booking a regular class takes one credit at the moment of booking. Unlimited members are not charged credits.
- There are two kinds of class: regular classes and workshops. Workshops are paid for by card at checkout and never
  use credits.

## Cancelling

- Free cancellation closes 12 hours before the class starts. Cancel before that and the credit comes back.
- Cancel after that (a "late cancel") and the credit is not returned. Unlimited members pay a £5 late fee instead.
  The spot is released straight away and someone else can book it.
- A no-show is treated like a late cancel, except that the spot is never released.
- Late cancels and no-shows are the largest source of support email from members ("I was charged for a class I
  didn't go to"): 64 of 171 support emails in November.

## Full classes

- Each class has a capacity set by the studio (default 12). When it is reached, the Book button is replaced by the
  words "Class full". There is no waitlist.

## Messages to members

- Email only: booking confirmation, cancellation confirmation, and a reminder 24 hours before class.
- A phone number is optional at sign-up. About 4 in 10 members have given one.

## Unlimited plan

- Booking opens 7 days ahead for everyone. Unlimited members can book 9 days ahead.
MD

cat > docs/decisions.md <<'MD'
# Decisions

**2026-03-18. Dropped SMS.** We sent class reminders by text through a gateway at about £0.04 a message. Studios
would not pay for it and we were covering about £310 a month. The gateway account is closed and the sending code is
removed. Email only until a studio is willing to pay for texts.

**2026-05-02. The free-cancellation window stays at 12 hours for every studio.** Two studios asked for 2 hours. We
said no for now: the window is one global number in `src/config.js`, and per-studio settings are not built.

**2026-08-21. Admin screens are frozen** until the timetable rewrite lands (planned for Q1 2027). Bug fixes only.
MD

cat > src/config.js <<'JS'
// Product rules that are numbers. Change one here and it changes for every studio.
module.exports = {
  FREE_CANCEL_HOURS: 12, // free cancellation closes this many hours before the class starts
  DEFAULT_CAPACITY: 12,
  BOOKING_OPENS_DAYS: 7,
  UNLIMITED_EARLY_DAYS: 2, // Unlimited members can book this many days earlier
  LATE_FEE_PENCE: 500, // Unlimited members only
  REMINDER_HOURS_BEFORE: 24,
};
JS

cat > src/bookings.js <<'JS'
const db = require('./db');
const config = require('./config');
const notify = require('./notifications');

function spotsTaken(classId) {
  return db
    .prepare("SELECT COUNT(*) AS n FROM bookings WHERE class_id = ? AND status IN ('booked', 'no_show')")
    .get(classId).n;
}

function bookingIsOpen(cls, member, now) {
  const days = config.BOOKING_OPENS_DAYS + (member.plan === 'unlimited' ? config.UNLIMITED_EARLY_DAYS : 0);
  return new Date(cls.starts_at) - now <= days * 24 * 36e5;
}

function book(memberId, classId, now = new Date()) {
  const cls = db.prepare('SELECT * FROM classes WHERE id = ?').get(classId);
  const member = db.prepare('SELECT * FROM members WHERE id = ?').get(memberId);
  if (!cls) throw new Error('CLASS_NOT_FOUND');
  if (new Date(cls.starts_at) <= now) throw new Error('CLASS_STARTED');
  if (!bookingIsOpen(cls, member, now)) throw new Error('BOOKING_NOT_OPEN');
  if (spotsTaken(classId) >= cls.capacity) throw new Error('CLASS_FULL');

  // Workshops are paid by card at checkout (routes/member.js). Regular classes take a credit now.
  if (cls.kind === 'regular' && member.plan !== 'unlimited') {
    if (member.credits < 1) throw new Error('NO_CREDITS');
    db.prepare('UPDATE members SET credits = credits - 1 WHERE id = ?').run(memberId);
  }

  const info = db
    .prepare("INSERT INTO bookings (member_id, class_id, status, created_at) VALUES (?, ?, 'booked', ?)")
    .run(memberId, classId, now.toISOString());
  notify.bookingConfirmed(member, cls);
  return info.lastInsertRowid;
}

function cancel(bookingId, now = new Date()) {
  const booking = db.prepare('SELECT * FROM bookings WHERE id = ?').get(bookingId);
  if (!booking || booking.status !== 'booked') throw new Error('NOT_BOOKED');
  const cls = db.prepare('SELECT * FROM classes WHERE id = ?').get(booking.class_id);
  const member = db.prepare('SELECT * FROM members WHERE id = ?').get(booking.member_id);

  const hoursLeft = (new Date(cls.starts_at) - now) / 36e5;
  const late = hoursLeft < config.FREE_CANCEL_HOURS;

  if (!late) {
    db.prepare("UPDATE bookings SET status = 'cancelled' WHERE id = ?").run(bookingId);
    if (cls.kind === 'regular' && member.plan !== 'unlimited') {
      db.prepare('UPDATE members SET credits = credits + 1 WHERE id = ?').run(member.id);
    }
  } else {
    // Late cancel: the credit is kept. Unlimited members get the late fee.
    db.prepare("UPDATE bookings SET status = 'late_cancelled' WHERE id = ?").run(bookingId);
    if (member.plan === 'unlimited') {
      db.prepare('INSERT INTO fees (member_id, pence, reason, created_at) VALUES (?, ?, ?, ?)')
        .run(member.id, config.LATE_FEE_PENCE, 'late_cancel', now.toISOString());
    }
  }
  // Either way the spot is free again: spotsTaken() does not count cancelled or late_cancelled.
  notify.cancellationConfirmed(member, cls, late);
  return late ? 'late_cancelled' : 'cancelled';
}

module.exports = { book, cancel, spotsTaken, bookingIsOpen };
JS

cat > src/notifications.js <<'JS'
// Everything we send to members. Email only.
// SMS was removed on 2026-03-18 (docs/decisions.md): there is no gateway account and no sending code.
const mailer = require('./mailer');

function bookingConfirmed(member, cls) {
  mailer.send(member.email, 'booking-confirmed', { name: member.name, title: cls.title, startsAt: cls.starts_at });
}

function cancellationConfirmed(member, cls, late) {
  mailer.send(member.email, late ? 'late-cancel' : 'cancelled', { name: member.name, title: cls.title });
}

function classReminder(member, cls) {
  mailer.send(member.email, 'reminder-24h', { name: member.name, title: cls.title, startsAt: cls.starts_at });
}

module.exports = { bookingConfirmed, cancellationConfirmed, classReminder };
JS

cat > src/mailer.js <<'JS'
// Thin wrapper over the transactional email provider. Templates live in the provider's dashboard.
const client = require('./vendor/mail-client');

function send(to, template, vars) {
  return client.sendTemplate({ to, template, vars, from: 'bookings@matloop.example' });
}

module.exports = { send };
JS

cat > src/routes/member.js <<'JS'
const express = require('express');
const bookings = require('../bookings');
const db = require('../db');
const router = express.Router();

// Timetable for the member's studio. A full class renders "Class full" instead of the Book button.
router.get('/classes', (req, res) => {
  const classes = db.prepare('SELECT * FROM classes WHERE studio_id = ? AND starts_at > ? ORDER BY starts_at')
    .all(req.member.studio_id, new Date().toISOString())
    .map((c) => ({ ...c, full: bookings.spotsTaken(c.id) >= c.capacity }));
  res.render('member/classes', { classes, member: req.member });
});

router.post('/classes/:id/book', (req, res) => {
  try {
    bookings.book(req.member.id, Number(req.params.id));
    res.redirect('/my-bookings');
  } catch (err) {
    res.status(409).render('member/book-error', { code: err.message });
  }
});

router.get('/my-bookings', (req, res) => {
  const rows = db.prepare(
    "SELECT b.*, c.title, c.starts_at FROM bookings b JOIN classes c ON c.id = b.class_id WHERE b.member_id = ? AND b.status = 'booked' ORDER BY c.starts_at"
  ).all(req.member.id);
  res.render('member/my-bookings', { rows });
});

router.post('/bookings/:id/cancel', (req, res) => {
  const result = bookings.cancel(Number(req.params.id));
  res.render('member/cancelled', { late: result === 'late_cancelled' });
});

module.exports = router;
JS

cat > src/routes/admin.js <<'JS'
// Studio staff screens. Frozen until the timetable rewrite (docs/decisions.md, 2026-08-21): bug fixes only.
const express = require('express');
const db = require('../db');
const router = express.Router();

router.get('/admin/timetable', (req, res) => {
  const classes = db.prepare('SELECT * FROM classes WHERE studio_id = ? ORDER BY starts_at').all(req.staff.studio_id);
  res.render('admin/timetable', { classes });
});

// Roster for one class: who is booked, who cancelled late, who did not show.
router.get('/admin/classes/:id/roster', (req, res) => {
  const rows = db.prepare(
    'SELECT b.status, m.name, m.email FROM bookings b JOIN members m ON m.id = b.member_id WHERE b.class_id = ? ORDER BY b.created_at'
  ).all(Number(req.params.id));
  res.render('admin/roster', { rows });
});

router.post('/admin/classes/:id/capacity', (req, res) => {
  db.prepare('UPDATE classes SET capacity = ? WHERE id = ?').run(Number(req.body.capacity), Number(req.params.id));
  res.redirect('/admin/timetable');
});

router.post('/admin/bookings/:id/no-show', (req, res) => {
  db.prepare("UPDATE bookings SET status = 'no_show' WHERE id = ?").run(Number(req.params.id));
  res.redirect('back');
});

module.exports = router;
JS

cat > db/schema.sql <<'SQL'
CREATE TABLE studios (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE members (
  id INTEGER PRIMARY KEY,
  studio_id INTEGER NOT NULL REFERENCES studios(id),
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT,                              -- optional at sign-up
  plan TEXT NOT NULL DEFAULT 'credits',    -- 'credits' | 'unlimited'
  credits INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE classes (
  id INTEGER PRIMARY KEY,
  studio_id INTEGER NOT NULL REFERENCES studios(id),
  title TEXT NOT NULL,
  kind TEXT NOT NULL DEFAULT 'regular',    -- 'regular' | 'workshop'
  starts_at TEXT NOT NULL,                 -- ISO 8601, UTC
  capacity INTEGER NOT NULL DEFAULT 12
);

CREATE TABLE bookings (
  id INTEGER PRIMARY KEY,
  member_id INTEGER NOT NULL REFERENCES members(id),
  class_id INTEGER NOT NULL REFERENCES classes(id),
  status TEXT NOT NULL,                    -- 'booked' | 'cancelled' | 'late_cancelled' | 'no_show'
  created_at TEXT NOT NULL
);

CREATE TABLE fees (
  id INTEGER PRIMARY KEY,
  member_id INTEGER NOT NULL REFERENCES members(id),
  pence INTEGER NOT NULL,
  reason TEXT NOT NULL,
  created_at TEXT NOT NULL
);
SQL

cat > test/bookings.test.js <<'JS'
const test = require('node:test');
const assert = require('node:assert');
const { seed, at } = require('./helpers');
const bookings = require('../src/bookings');

test('a full class refuses a booking', () => {
  const { cls, members } = seed({ capacity: 2, members: 3 });
  bookings.book(members[0].id, cls.id, at(cls, -48));
  bookings.book(members[1].id, cls.id, at(cls, -48));
  assert.throws(() => bookings.book(members[2].id, cls.id, at(cls, -47)), /CLASS_FULL/);
});

test('cancelling 13 hours before returns the credit', () => {
  const { cls, members } = seed({ capacity: 2, members: 1, credits: 1 });
  const id = bookings.book(members[0].id, cls.id, at(cls, -48));
  assert.equal(bookings.cancel(id, at(cls, -13)), 'cancelled');
  assert.equal(seed.credits(members[0].id), 1);
});

test('cancelling 3 hours before keeps the credit and frees the spot', () => {
  const { cls, members } = seed({ capacity: 1, members: 2, credits: 1 });
  const id = bookings.book(members[0].id, cls.id, at(cls, -48));
  assert.equal(bookings.cancel(id, at(cls, -3)), 'late_cancelled');
  assert.equal(seed.credits(members[0].id), 0);
  assert.equal(bookings.spotsTaken(cls.id), 0);
  bookings.book(members[1].id, cls.id, at(cls, -2));
});
JS
