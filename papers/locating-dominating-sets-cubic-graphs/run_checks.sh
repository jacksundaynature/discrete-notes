#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
shasum -a 256 -c SHA256SUMS > /dev/null
work=$(mktemp -d ./.checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/$work"
export CLANG_MODULE_CACHE_PATH="$TMPDIR/modules"

for name in direct hit
do
    "${CXX:-c++}" -O3 -std=c++17 "programs/$name.cpp" -o "$work/$name"
done
"$work/direct" < data/cubic.g6 > "$work/sets.txt"
awk '{print $4}' "$work/sets.txt" > "$work/decoded.g6"
cmp data/cubic.g6 "$work/decoded.g6"
"$work/hit" < "$work/sets.txt" > "$work/hit.txt"
for n in 12 18
do
    awk -v n="$n" 'substr($4,1,1)==sprintf("%c",63+n) {last=$0} END {print last}' "$work/sets.txt" > "$work/last"
    if "$work/hit" control < "$work/last" >> "$work/hit.txt"
    then
        echo "Control unexpectedly passed the lower-bound test" >&2
        exit 1
    else
        test "$?" -eq 1
    fi
done
python3 -B programs/check.py < "$work/sets.txt" > "$work/check.txt"
diff -u output/hit.txt "$work/hit.txt"
diff -u output/check.txt "$work/check.txt"
echo "ALL CHECKS PASSED"
