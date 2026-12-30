#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
unset PYTHONOPTIMIZE
if command -v sha256sum >/dev/null 2>&1
then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
tmp=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$tmp/current.txt"
      rmdir "$tmp"' EXIT
for name in bounds graphs phase
do
    python3 -B -I "programs/$name.py" > "$tmp/current.txt"
    diff -u "output/$name.txt" "$tmp/current.txt"
    echo "$name reproduced"
done
echo "ALL CHECKS PASSED"
