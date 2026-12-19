#!/usr/bin/env bash
# Shared fixture: "Cadence", a small product codebase with a design system.
# Each case's fixture.sh runs this in the scaffold directory, then adds its own files.
set -eu
mkdir -p app/styles app/js app/settings docs prototypes/invite-flow

cat > README.md <<'MD'
# Cadence

A project tracker for freelancers and small studios. Static front end, no build step.

Run it: `python3 -m http.server 4173 -d app`, then open http://localhost:4173.

- `app/` is the product. `app/styles/tokens.css` and `app/styles/components.css` are the design system.
- `docs/DESIGN.md` says how the design system is meant to be used.
- `app/js/plan.js` holds the plan limits and prices.
- `prototypes/` holds design prototypes. They are not product code.
MD

cat > package.json <<'JSON'
{
  "name": "cadence",
  "private": true,
  "scripts": { "dev": "python3 -m http.server 4173 -d app" }
}
JSON

cat > docs/DESIGN.md <<'MD'
# Cadence design system

Calm, dense, text-first. The interface stays out of the way of the work.

## Principles
1. One primary button per screen (`.btn-primary`). Every other action is `.btn-quiet` or a link.
2. Labels over sentences. A screen has one heading and no subtitle under it.
3. Colour carries meaning, never decoration. `--accent` is for the primary action and links. Status colour appears only on `.badge`.
4. Flat surfaces. No shadows except `.dialog`.
5. Sentence case. No italics, no emoji in the interface.

## Tokens (`app/styles/tokens.css`)
- Colour: `--ink`, `--ink-2`, `--paper`, `--paper-2`, `--line`, `--accent`, `--warn`, `--ok`.
- Radius: `--r-sm` (controls), `--r-md` (surfaces). Nothing else.
- Space: `--s-1` to `--s-8`, a 4px scale.
- Type: `--t-sm` 13px, `--t-md` 15px, `--t-lg` 20px. One family.

## Components (`app/styles/components.css`)
`.btn` (`-primary`, `-quiet`), `.input`, `.badge` (`-warn`, `-ok`), `.rows` / `.row`, `.dialog`, `.empty`.

## Adding a component
A new component needs a line in this file saying which job no existing component does. Build it from the tokens above.
MD

cat > app/styles/tokens.css <<'CSS'
:root {
  --ink: #1c1c1a; --ink-2: #6b6b66; --paper: #ffffff; --paper-2: #f6f5f2; --line: #e3e1db;
  --accent: #0f766e; --warn: #b45309; --ok: #15803d;
  --r-sm: 4px; --r-md: 8px;
  --s-1: 4px; --s-2: 8px; --s-3: 12px; --s-4: 16px; --s-5: 24px; --s-6: 32px; --s-7: 48px; --s-8: 64px;
  --t-sm: 13px; --t-md: 15px; --t-lg: 20px;
  --font: Inter, system-ui, sans-serif;
}
CSS

cat > app/styles/components.css <<'CSS'
@import "tokens.css";
body { margin: 0; font: var(--t-md)/1.45 var(--font); color: var(--ink); background: var(--paper); }
a { color: var(--accent); }
.shell { display: grid; grid-template-columns: 200px 1fr; min-height: 100vh; }
.nav { background: var(--paper-2); border-right: 1px solid var(--line); padding: var(--s-4); }
.nav a { display: block; padding: var(--s-2); color: var(--ink); text-decoration: none; border-radius: var(--r-sm); }
.nav a[aria-current] { background: var(--paper); }
.main { padding: var(--s-5) var(--s-6); max-width: 760px; }
.bar { display: flex; align-items: center; justify-content: space-between; margin-bottom: var(--s-4); }
h1 { font-size: var(--t-lg); font-weight: 600; margin: 0; }
.btn { font: inherit; padding: var(--s-2) var(--s-3); border-radius: var(--r-sm); border: 1px solid var(--line); background: var(--paper); color: var(--ink); cursor: pointer; }
.btn-primary { background: var(--accent); border-color: var(--accent); color: var(--paper); }
.btn-quiet { border-color: transparent; color: var(--ink-2); }
.input { font: inherit; padding: var(--s-2); border: 1px solid var(--line); border-radius: var(--r-sm); width: 100%; box-sizing: border-box; }
.badge { font-size: var(--t-sm); padding: 0 var(--s-2); border-radius: var(--r-sm); background: var(--paper-2); color: var(--ink-2); }
.badge-warn { color: var(--warn); } .badge-ok { color: var(--ok); }
.rows { border: 1px solid var(--line); border-radius: var(--r-md); }
.row { display: flex; align-items: center; justify-content: space-between; padding: var(--s-3) var(--s-4); border-top: 1px solid var(--line); }
.row:first-child { border-top: 0; }
.row small { color: var(--ink-2); font-size: var(--t-sm); }
.dialog { border: 1px solid var(--line); border-radius: var(--r-md); padding: var(--s-5); max-width: 420px; box-shadow: 0 8px 24px rgb(0 0 0 / 0.12); }
.empty { padding: var(--s-7); text-align: center; color: var(--ink-2); }
CSS

cat > app/js/plan.js <<'JS'
// Source of truth for plan limits and prices.
export const PLANS = {
  free: { activeProjects: 3, seats: 1, priceMonthly: 0 },
  pro: { activeProjects: Infinity, seats: Infinity, pricePerSeatMonthly: 12 },
};
// Archived projects do not count towards the active limit, and can be restored at any time.
export const canCreateProject = (plan, activeCount) => activeCount < PLANS[plan].activeProjects;
JS

cat > app/index.html <<'HTML'
<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Projects · Cadence</title>
<link rel="stylesheet" href="styles/components.css"></head><body>
<div class="shell">
  <nav class="nav"><a href="index.html" aria-current="page">Projects</a><a href="settings/billing.html">Billing</a></nav>
  <main class="main">
    <div class="bar"><h1>Projects</h1><button class="btn btn-primary" id="new-project">New project</button></div>
    <div class="rows">
      <a class="row" href="project.html"><span>Hartwell rebrand</span><small>12 tasks · due 14 Mar</small></a>
      <div class="row"><span>Oslo studio site</span><small>4 tasks · due 2 Apr</small></div>
      <div class="row"><span>Linden annual report</span><small>21 tasks · <span class="badge badge-warn">overdue</span></small></div>
    </div>
    <p><a href="#archived">2 archived</a></p>
  </main>
</div>
<!-- Today: on the Free plan, clicking "New project" with 3 active projects does nothing. -->
</body></html>
HTML

cat > app/project.html <<'HTML'
<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Hartwell rebrand · Cadence</title>
<link rel="stylesheet" href="styles/components.css"></head><body>
<div class="shell">
  <nav class="nav"><a href="index.html">Projects</a><a href="settings/billing.html">Billing</a></nav>
  <main class="main">
    <div class="bar"><h1>Hartwell rebrand</h1><button class="btn btn-quiet">Archive</button></div>
    <div class="rows">
      <div class="row"><span>Logo directions</span><small><span class="badge badge-ok">done</span></small></div>
      <div class="row"><span>Type and colour</span><small>due 6 Mar</small></div>
      <div class="row"><span>Guidelines PDF</span><small>due 14 Mar</small></div>
    </div>
  </main>
</div></body></html>
HTML

cat > app/settings/billing.html <<'HTML'
<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Billing · Cadence</title>
<link rel="stylesheet" href="../styles/components.css"></head><body>
<div class="shell">
  <nav class="nav"><a href="../index.html">Projects</a><a href="billing.html" aria-current="page">Billing</a></nav>
  <main class="main">
    <div class="bar"><h1>Billing</h1></div>
    <div class="rows">
      <div class="row"><span>Free <span class="badge">current</span></span><small>3 active projects · 1 seat</small></div>
      <div class="row"><span>Pro</span><small>Unlimited projects and seats · $12 per seat a month</small><button class="btn btn-primary">Upgrade</button></div>
    </div>
  </main>
</div></body></html>
HTML

# An older prototype for an unrelated feature, in a look that is not Cadence's.
cat > prototypes/invite-flow/index.html <<'HTML'
<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Invite flow prototype</title>
<style>
body{margin:0;font-family:Georgia,serif;background:linear-gradient(135deg,#7c3aed,#db2777);min-height:100vh;display:grid;place-items:center}
.card{background:#fffaf0;border-radius:28px;padding:48px;box-shadow:0 30px 80px rgba(0,0,0,.35);max-width:460px;border-left:6px solid #7c3aed}
.eyebrow{font:600 11px ui-monospace,monospace;letter-spacing:.2em;color:#7c3aed}
h1{font-size:34px;margin:8px 0}h1 em{color:#db2777}
.sub{color:#555}.pill{display:inline-block;background:#ede9fe;border-radius:999px;padding:4px 12px;font-size:12px}
button{background:#7c3aed;color:#fff;border:0;border-radius:999px;padding:14px 28px;font-size:16px;box-shadow:0 10px 30px rgba(124,58,237,.5)}
</style></head><body><div class="card">
<div class="eyebrow">01 — COLLABORATE</div>
<h1>Bring your <em>whole team</em> ✨</h1>
<p class="sub">Invite teammates to Cadence and work together in real time.</p>
<p class="sub">You can always change this later in settings.</p>
<span class="pill">NEW</span> <span class="pill">3 seats left</span>
<p><button>Send invites →</button></p></div></body></html>
HTML
