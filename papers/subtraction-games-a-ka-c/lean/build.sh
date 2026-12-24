#!/bin/sh
# Compiles all files in order, one Lean process at a time, and prints the axioms of the main theorems.
# Needs an existing Lake project with Mathlib v4.33.1 already built (Lean v4.33.1).
#   sh build.sh /path/to/that/project [output folder]
# The largest file needs about 3 GB of memory.
[ -d "$1" ] || { echo "usage: sh build.sh PROJECT [OUT]"; exit 2; }
here=$(cd "$(dirname "$0")" && pwd)
out=${2:-$here/.build}
mkdir -p "$out/Subtr035" && out=$(cd "$out" && pwd) || exit 1
cd "$1" || exit 1
for m in States RowCases Lemma5 Lemma6O Lemma6SPlus Lemma6SMinus Lemma7Rows Lemmas6And7 RowWords RowWordsAll Columns Turns Bands SignCounts BalancedWords Stability Relations Theorem1 Theorem2Of041; do
  echo "== $m"
  lake env sh -c 'LEAN_PATH="$LEAN_PATH:$2" lean -R "$1" -o "$2/Subtr035/$3.olean" "$1/Subtr035/$3.lean"' sh "$here" "$out" "$m" || { echo "FAILED $m"; exit 1; }
done
for m in AxCheck AxCheck041; do
  echo "== $m"
  lake env sh -c 'LEAN_PATH="$LEAN_PATH:$2" lean "$1/$3.lean"' sh "$here" "$out" "$m" || { echo "FAILED $m"; exit 1; }
done
echo "all files built"
