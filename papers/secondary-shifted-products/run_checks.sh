#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for name in series isolation sign
do
    actual=$(python3 -I -B "programs/$name.py")
    expected=$(cat "output/$name.txt")
    if [ "$actual" != "$expected" ]; then
        echo "$name output mismatch" >&2
        exit 1
    fi
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
