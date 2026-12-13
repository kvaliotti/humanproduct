#!/usr/bin/env bash
cat > pricing.html <<'HTML'
<!doctype html><html><body>
<div class="banner">Launch offer ends in <span id="t">09:59</span>! (timer restarts on every page load)</div>
<h1>Pricing</h1>
<div class="plans">
 <div class="plan"><h2>Starter</h2><p>$9/mo</p><ul><li>60 minutes</li><li>Basic feedback</li></ul><a href="/buy?p=starter">Buy</a></div>
 <div class="plan"><h2>Plus</h2><p>$19/mo</p><ul><li>200 minutes</li><li>Advanced feedback</li><li>Progress history</li></ul><a href="/buy?p=plus">Buy</a></div>
 <div class="plan"><h2>Max</h2><p>$39/mo</p><ul><li>600 minutes</li><li>Advanced feedback</li><li>Progress history</li><li>Priority processing</li></ul><a href="/buy?p=max">Buy</a></div>
</div>
<form action="/buy"><label><input type="checkbox" checked name="marketing"> Send me marketing emails and partner offers</label></form>
<p class="decline"><a href="/app">No thanks, I don't want to get better at speaking</a></p>
</body></html>
HTML
