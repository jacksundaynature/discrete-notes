#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .check.XXXXXXXX)
trap 'rm -f "$work/pairs" "$work/rows" "$work/left" "$work/right"; rmdir "$work"' EXIT
python3 programs/pairs.py > "$work/pairs"
diff -u output/pairs.txt "$work/pairs"
python3 programs/rows.py > "$work/rows"
diff -u output/rows.txt "$work/rows"
for file in pairs rows
do
    sed -e '/^rejected /d' -e '/^ordered /d' -e '/^exhaustive /d' -e '/^slices /d' "$work/$file" > "$work/left"
    if test "$file" = pairs
    then
        cp "$work/left" "$work/right"
    else
        diff -u "$work/right" "$work/left"
    fi
done
echo "ALL CHECKS PASSED"
