#!/bin/sh
# Compiles the files in order, one Lean process at a time; Theorem45 and Theorem34 print the axioms of the main theorems.
# Needs an existing Lake project with Mathlib v4.33.1 already built (Lean v4.33.1).
#   sh build.sh /path/to/that/project [output folder]
# The largest file needs about 6 GB of memory; all files together take about 25 minutes.
[ -d "$1" ] || { echo "usage: sh build.sh PROJECT [OUT]"; exit 2; }
here=$(cd "$(dirname "$0")" && pwd)
out=${2:-$here/.build}
mkdir -p "$out/Bars050T4" && out=$(cd "$out" && pwd) || exit 1
cd "$1" || exit 1
for m in Cert45 Basic Theorem45 Cert34Data Cert34A Cert34K0 Cert34K1 Cert34K2 Cert34K3 Cert34K4 Cert34 Theorem34; do
  echo "== Bars050T4/$m"
  lake env sh -c 'LEAN_PATH="$LEAN_PATH:$2" lean -R "$1" -o "$2/Bars050T4/$3.olean" "$1/Bars050T4/$3.lean"' sh "$here" "$out" "$m" || { echo "FAILED $m"; exit 1; }
done
echo "all files built"
