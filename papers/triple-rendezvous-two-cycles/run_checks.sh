#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
python3 programs/check.py > "$work/check.txt"
diff -u output/check.txt "$work/check.txt"
for bad in short permutations early odd
do
    if python3 programs/check.py "$bad" >> "$work/negative.txt"
    then
        echo "Unexpected acceptance of $bad" >&2
        exit 1
    else
        code=$?
        test "$code" -eq 1
    fi
done
diff -u output/negative.txt "$work/negative.txt"
for name in census forward
do
    "${CXX:-c++}" -O3 -std=c++17 -Wall -Wextra programs/"$name".cpp -o "$work/$name"
    "$work/$name" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
awk 'NR>1 {print $1,$3,$6,$7,$8,$9}' "$work/census.txt" > "$work/shared"
awk 'NR>1 {print $0}' "$work/forward.txt" > "$work/other"
# Drop the totals line in the first table before comparing rows.
sed '$d' "$work/shared" > "$work/rows"
diff -u "$work/rows" "$work/other"
echo "ALL CHECKS PASSED"
