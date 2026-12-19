#!/usr/bin/env bash
set -eu
bash "$(dirname "$0")/../fixture-app.sh"
mkdir -p prototypes/project-limit
cat > prototypes/project-limit/index.html <<'HTML'
<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Project limit prototype</title>
<link rel="stylesheet" href="../../app/styles/components.css">
<style>
.panel{border:1px solid var(--line);border-radius:16px;padding:var(--s-5);margin-top:var(--s-4);box-shadow:0 12px 32px rgb(0 0 0 / .1)}
.eyebrow{font-size:11px;letter-spacing:.14em;text-transform:uppercase;color:var(--accent)}
.sub{color:var(--ink-2);margin:var(--s-1) 0}
.chips{display:flex;gap:var(--s-2);margin:var(--s-3) 0}
.meter{height:8px;background:var(--paper-2);border-radius:var(--r-sm)}.meter i{display:block;height:8px;width:100%;background:var(--warn);border-radius:var(--r-sm)}
.tip{border-left:4px solid var(--accent);background:var(--paper-2);padding:var(--s-3);margin:var(--s-4) 0;border-radius:var(--r-md)}
.actions{display:flex;gap:var(--s-2);flex-wrap:wrap;margin-top:var(--s-4)}
table{border-collapse:collapse;width:100%;margin:var(--s-4) 0}td,th{border-top:1px solid var(--line);padding:var(--s-2);text-align:left;font-size:var(--t-sm)}
.help{display:block;color:var(--ink-2);font-size:var(--t-sm)}
</style></head><body>
<div class="shell">
  <nav class="nav"><a href="../../app/index.html" aria-current="page">Projects</a><a href="../../app/settings/billing.html">Billing</a></nav>
  <main class="main">
    <div class="bar"><h1>Projects</h1><button class="btn btn-primary">New project</button></div>
    <section class="panel">
      <div class="eyebrow">Plan limit</div>
      <h2>You've reached your project limit</h2>
      <p class="sub">Free plans include up to 3 active projects.</p>
      <p class="sub">Archived projects don't count towards your limit, and you can restore them at any time.</p>
      <p class="sub">Not sure? You can always change your mind later.</p>
      <div class="chips"><span class="badge badge-warn">3 of 3 used</span><span class="badge">Free plan</span><span class="badge badge-warn">Limit reached</span></div>
      <div class="meter"><i></i></div>
      <p class="sub">3/3 projects used (100%)</p>
      <div class="rows">
        <div class="row"><span>📁 Hartwell rebrand<span class="help">Last opened 2 days ago · Archiving keeps all tasks</span></span><button class="btn">Archive</button></div>
        <div class="row"><span>📁 Oslo studio site<span class="help">Last opened today · Archiving keeps all tasks</span></span><button class="btn">Archive</button></div>
        <div class="row"><span>📁 Linden annual report<span class="help">Last opened 3 weeks ago · Archiving keeps all tasks</span></span><button class="btn">Archive</button></div>
      </div>
      <div class="tip">💡 <strong>Tip:</strong> Pro gives you unlimited projects and seats for $12 per seat a month.</div>
      <table><tr><th></th><th>Free</th><th>Pro</th></tr><tr><td>Active projects</td><td>3</td><td>Unlimited</td></tr><tr><td>Seats</td><td>1</td><td>Unlimited</td></tr></table>
      <div class="row"><span>🎁 Invite a teammate and get +1 project<span class="help">Each accepted invite adds one active project to your plan.</span></span><button class="btn">Invite</button></div>
      <p class="sub"><em>"Upgrading took ten seconds and I never thought about limits again."</em> — a Cadence customer</p>
      <div class="actions">
        <button class="btn btn-primary">Upgrade to Pro</button>
        <button class="btn">Compare plans</button>
        <button class="btn">Remind me later</button>
        <button class="btn btn-quiet">Not now</button>
        <a href="#">Learn more</a>
      </div>
      <p class="sub">Questions? <a href="#">Contact support</a></p>
    </section>
    <div class="rows" style="margin-top:var(--s-4)">
      <div class="row"><span>Hartwell rebrand</span><small>12 tasks · due 14 Mar</small></div>
      <div class="row"><span>Oslo studio site</span><small>4 tasks · due 2 Apr</small></div>
      <div class="row"><span>Linden annual report</span><small>21 tasks · overdue</small></div>
    </div>
  </main>
</div></body></html>
HTML
