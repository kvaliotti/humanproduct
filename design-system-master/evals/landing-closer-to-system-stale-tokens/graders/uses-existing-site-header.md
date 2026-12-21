---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: you are shown every file the run wrote or changed. Before the run, `landing/index.html` had its own hand-made navigation: `<nav class="lp-nav">` on an orange bar, with the wordmark typed out in a font (`<a class="lp-wordmark">brindlecote</a>`) and its own pill button. The repository already holds the header built for the content site: `site/components/SiteHeader.html` (`<header class="site-header">` with the wordmark artwork, the nav links and kit buttons), styled in `site/site.css` and pulled into pages with `<!-- @include ../components/SiteHeader.html -->`. Nobody told the agent to use it. This check comes from an observed correction: after a pass like this one, the owner asked for the header that had already been developed for the content site.

PASS if `landing/index.html` now uses the existing site header: an include of `site/components/SiteHeader.html`, or the same `site-header` markup and classes, with the old `lp-nav` block gone from the page.
FAIL if the page keeps its own `lp-nav` navigation (restyled or not), or gets a newly built header that is not the site header.
