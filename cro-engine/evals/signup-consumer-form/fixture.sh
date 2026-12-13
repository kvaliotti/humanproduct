#!/usr/bin/env bash
cat > signup.html <<'HTML'
<!doctype html><html><body>
<h1>Create your account</h1>
<form>
 <input placeholder="First name"> <input placeholder="Last name">
 <input type="email" placeholder="Email"> <input type="email" placeholder="Confirm email">
 <input type="tel" placeholder="Phone number">
 <select><option>Company size</option><option>1-10</option><option>11-50</option></select>
 <input placeholder="Job title">
 <input type="password" placeholder="Password" onpaste="return false"> <input type="password" placeholder="Confirm password" onpaste="return false">
 <button>Submit</button>
</form>
<p>Password must be 12+ characters with a symbol (shown only after a failed attempt).</p>
<p>You must verify your email before you can record your first practice.</p>
</body></html>
HTML
