#!/usr/bin/env bash
cat > paywall.md <<'MD'
# Upgrade prompt behaviour
- Free users get 10 practice minutes a month.
- The modal opens 60 seconds into a user's very first recording, pausing it, and again on every later recording once the free minutes run out.
- Closing the modal discards the recording in progress.
- It shows before the user has seen any feedback on a single answer.
MD
cat > modal.html <<'HTML'
<div class="modal"><h2>Upgrade to Pro — $19/month</h2><p>Pro unlocks unlimited minutes.</p><button>Upgrade now</button></div>
HTML
