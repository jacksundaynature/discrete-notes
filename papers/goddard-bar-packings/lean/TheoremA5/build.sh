#!/bin/sh
# Compiles the files of the Lean proof of Theorem A (b) for m >= 5 in order, one Lean process at a time.
# Needs an existing Lake project with Mathlib v4.33.1 already built (Lean v4.33.1).
#   sh build.sh /path/to/that/project [output folder]
# The largest file needs about 4.6 GB of memory; the whole build takes about 1.7 hours on one core.
[ -d "$1" ] || { echo "usage: sh build.sh PROJECT [OUT]"; exit 2; }
here=$(cd "$(dirname "$0")" && pwd)
out=${2:-$here/.build}
mkdir -p "$out/B037" && out=$(cd "$out" && pwd) || exit 1
cd "$1" || exit 1
for m in Defs Shrink Check Data Cover Cert00 Cert01 Cert02a Cert02b Cert03a Cert03b Cert04a Cert04b Cert05a Cert05b \
    Cert06a Cert06b Prop5 Plane Sum TabK Tables Main Final; do
  echo "== B037/$m"
  lake env sh -c 'LEAN_PATH="$LEAN_PATH:$2" lean -R "$1" -o "$2/B037/$3.olean" "$1/B037/$3.lean"' sh "$here" "$out" "$m" ||
    { echo "FAILED $m"; exit 1; }
done
echo "all files built"
