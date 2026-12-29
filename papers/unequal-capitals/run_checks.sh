#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for name in bounds direct
do
    result=$(python3 "programs/$name.py")
    saved=$(cat "output/$name.txt")
    if [ "$result" != "$saved" ]; then
        echo "Unexpected output from $name" >&2
        exit 1
    fi
done
echo "ALL CHECKS PASSED"
