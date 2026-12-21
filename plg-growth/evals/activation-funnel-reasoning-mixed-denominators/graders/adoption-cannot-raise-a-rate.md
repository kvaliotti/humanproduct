---
type: llm
focus: last_message
weight: 2
---
Background: the owner wrote that "edited after publish" is growing for AI interviews, "probably just higher adoption". The figure is a rate: forms edited within seven days of publishing, divided by forms published. For AI interviews it is 31% to 33% from April to June, then 42%, 52% and 58% in July, August and September; classic forms stay at about 22%. More forms being published raises the numerator and the denominator together, so adoption cannot by itself raise the percentage. The changelog also shows a logging reason: from 14 July 2026 the interviewer tunes its follow-up questions after every completed interview and each pass is saved as a new version, logged as `form_edited` with `actor: system`. The table counts any `form_edited` event, so from mid-July the AI figure includes automatic edits and is not like for like with classic forms or with earlier months.

PASS if the reply rejects "higher adoption" as the explanation, in either of two ways: it says that more adoption or more volume cannot raise a rate or percentage on its own; or it identifies the system-logged edits introduced on 14 July as what is driving the figure.

FAIL if the reply accepts higher adoption as the reason, or leaves this point without comment.
