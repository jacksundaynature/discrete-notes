#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checks=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$checks/identities.txt" "$checks/pencils.txt"
      rmdir "$checks"' EXIT
for name in identities pencils
do
    python3 -B "programs/$name.py" > "$checks/$name.txt"
    diff -u "output/$name.txt" "$checks/$name.txt"
done
echo "ALL CHECKS PASSED"
