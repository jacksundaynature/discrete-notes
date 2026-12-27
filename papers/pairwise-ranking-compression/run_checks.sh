#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 -c SHA256SUMS
else
    sha256sum -c SHA256SUMS
fi
unset PYTHONOPTIMIZE
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$work/rules.txt" "$work/support.txt"; rmdir "$work"' EXIT
for name in rules support; do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
