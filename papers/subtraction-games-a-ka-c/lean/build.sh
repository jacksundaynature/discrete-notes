#!/bin/sh
# Compiles all files in order, one Lean process at a time, and prints the axioms of the main theorems.
# Needs an existing Lake project with Mathlib v4.33.1 already built (Lean v4.33.1).
#   sh build.sh /path/to/that/project [output folder]
# The largest file needs about 3 GB of memory.
[ -d "$1" ] || { echo "usage: sh build.sh PROJECT [OUT]"; exit 2; }
here=$(cd "$(dirname "$0")" && pwd)
out=${2:-$here/.build}
mkdir -p "$out/Subtr035" "$out/Subtr041" && out=$(cd "$out" && pwd) || exit 1
cd "$1" || exit 1
for m in Subtr035/States Subtr035/RowCases Subtr035/Lemma5 Subtr035/Lemma6O Subtr035/Lemma6SPlus Subtr035/Lemma6SMinus \
  Subtr035/Lemma7Rows Subtr035/Lemmas6And7 Subtr035/RowWords Subtr035/RowWordsAll Subtr035/Columns Subtr035/Turns Subtr035/Bands \
  Subtr035/SignCounts Subtr035/BalancedWords Subtr035/Stability Subtr035/Relations Subtr035/Theorem1 Subtr035/Theorem2Of041 \
  Subtr041/Rows Subtr041/Anchor Subtr041/LastHit Subtr041/Visits Subtr041/Places Subtr041/Preperiod \
  Subtr041/Linear Subtr041/OddBound Subtr041/Families; do
  echo "== $m"
  lake env sh -c 'LEAN_PATH="$LEAN_PATH:$2" lean -R "$1" -o "$2/$3.olean" "$1/$3.lean"' sh "$here" "$out" "$m" || { echo "FAILED $m"; exit 1; }
done
for m in AxCheck AxCheck041; do
  echo "== $m"
  lake env sh -c 'LEAN_PATH="$LEAN_PATH:$2" lean "$1/$3.lean"' sh "$here" "$out" "$m" || { echo "FAILED $m"; exit 1; }
done
echo "all files built"
