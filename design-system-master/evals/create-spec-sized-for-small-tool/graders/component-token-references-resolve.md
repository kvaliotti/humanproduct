---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
This file is a design system spec. Its components should be built from its tokens, and every token a component refers to should exist.

Go through the component definitions. A reference is anything that points at a token by name, for example `{colors.surface-1}`, `{typography.code}`, `var(--color-border)` or a token name in a table cell.

PASS if the components refer to tokens, and every reference names a token that the spec defines.
FAIL if any component refers to a token that is not defined anywhere in the spec (name the first one you find), or if the components use only raw hex and pixel values and refer to no tokens at all, or if the spec has no component definitions.
