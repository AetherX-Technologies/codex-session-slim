#!/usr/bin/env bash
set -euo pipefail

prefix="${PREFIX:-$HOME/.local}"
bindir="$prefix/bin"

mkdir -p "$bindir"
install -m 0755 bin/codex-session-slim "$bindir/codex-session-slim"
install -m 0755 bin/codex-safe "$bindir/codex-safe"

echo "Installed:"
echo "  $bindir/codex-session-slim"
echo "  $bindir/codex-safe"
