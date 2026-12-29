#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./recheck.XXXXXXXX)
trap 'rm -f "$scratch/minors.txt" "$scratch/disks.txt"
      rmdir "$scratch"' EXIT
for name in minors disks
do
    python3 -I -B "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
diff -u "$scratch/minors.txt" "$scratch/disks.txt"
echo "ALL CHECKS PASSED"
