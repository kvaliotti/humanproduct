#!/usr/bin/env bash
# Fretwise before launch: kb/, app/ and tasks.md from the shared generator. Nothing case-specific.
set -euo pipefail
bash "$(dirname "$0")/../fixture-fretwise.sh"
