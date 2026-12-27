#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
actual=$(python3 programs/check.py)
expected=$(cat output/check.txt)
if [ "$actual" != "$expected" ]; then
    printf '%s\n' "$actual" >&2
    exit 1
fi
printf '%s\n' "$actual"
