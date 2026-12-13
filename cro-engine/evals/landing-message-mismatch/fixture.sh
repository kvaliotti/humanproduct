#!/usr/bin/env bash
cat > landing.html <<'HTML'
<!doctype html><html><head><title>Talkwise</title></head><body>
<nav><a href="/">Talkwise</a> <a href="/features">Features</a> <a href="/pricing">Pricing</a> <a href="/blog">Blog</a> <a href="/about">About</a> <a href="/login">Log in</a></nav>
<header>
  <h1>Unlock your full communication potential with AI</h1>
  <p>Talkwise is the all-in-one platform for public speaking, presentations, small talk, negotiation and interviews.</p>
  <a class="btn" href="/signup">Get started</a> <a class="btn" href="/demo">Book a demo</a> <a class="btn" href="/tour">Take the tour</a> <a href="/newsletter">Join our newsletter</a>
</header>
<section><h2>Features</h2><ul><li>Presentation coach</li><li>Small-talk trainer</li><li>Negotiation simulator</li><li>Interview practice</li><li>Filler-word counter</li><li>Pace meter</li></ul></section>
<section><h2>How it works</h2><p>Pick a track, record yourself, get feedback.</p></section>
<footer><p>"I got the job after a week of practice." — Priya S., product manager</p><p>Used by 12,000 learners</p></footer>
</body></html>
HTML
