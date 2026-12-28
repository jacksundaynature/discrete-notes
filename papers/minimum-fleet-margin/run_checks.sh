#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./.verify.XXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/$work"
export PYTHONDONTWRITEBYTECODE=1
"${CXX:-c++}" -std=c++17 -O3 programs/search.cpp -o "$work/search"
nice -n 15 "$work/search" > "$work/search.txt"
diff -u output/search.txt "$work/search.txt"
python3 programs/windows.py > "$work/windows.txt"
diff -u output/windows.txt "$work/windows.txt"
for reason in simple repetition pair
do
    if python3 programs/windows.py "$reason" > "$work/reject" 2>&1
    then
        echo "unexpected acceptance of $reason"
        exit 1
    fi
    grep -Fx "AssertionError: $reason" "$work/reject" > /dev/null
    echo "rejected $reason"
done
echo "ALL CHECKS PASSED"
