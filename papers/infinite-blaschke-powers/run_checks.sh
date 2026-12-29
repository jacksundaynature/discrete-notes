#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v shasum >/dev/null 2>&1
then
    shasum -a 256 -c SHA256SUMS
else
    sha256sum -c SHA256SUMS
fi
unset PYTHONOPTIMIZE
result=$(mktemp ./check.XXXXXXXX)
trap 'rm -f "$result"' EXIT
for test in contact groups
do
    python3 -B "programs/$test.py" > "$result"
    cmp "output/$test.txt" "$result"
    cat "$result"
done
echo "ALL CHECKS PASSED"
