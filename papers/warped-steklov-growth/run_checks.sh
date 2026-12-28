#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for test in forms scales
do
    result=$(python3 -B "programs/$test.py")
    expected=$(cat "output/$test.txt")
    if [ "$result" != "$expected" ]; then
        echo "Output mismatch for $test" >&2
        exit 1
    fi
    echo "$test passed"
done
echo "ALL CHECKS PASSED"
