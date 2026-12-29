#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c SHA256SUMS
for name in vertex source flatten
do
    actual=$(python3 "programs/$name.py")
    expected=$(cat "output/$name.txt")
    if [ "$actual" != "$expected" ]; then
        echo "Mismatch for $name" >&2
        exit 1
    fi
    echo "$name reproduced"
done
echo "ALL CHECKS PASSED"
