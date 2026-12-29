#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for name in counts integrate
do
    result=$(python3 -B "programs/$name.py")
    expected=$(cat "output/$name.txt")
    if [ "$result" != "$expected" ]; then
        echo "Output mismatch for $name" >&2
        exit 1
    fi
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
