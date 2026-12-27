#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 -c SHA256SUMS
else
    sha256sum -c SHA256SUMS
fi
unset PYTHONOPTIMIZE
for name in moments pairs states
do
    actual="output/$name.check.$$"
    (set -C; : > "$actual")
    trap 'rm -f "$actual"' EXIT
    python3 -B "programs/$name.py" > "$actual"
    diff -u "output/$name.txt" "$actual"
    rm -f "$actual"
    trap - EXIT
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
