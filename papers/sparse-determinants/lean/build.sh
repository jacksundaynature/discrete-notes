#!/bin/sh
# Compiles all files in order. Needs an existing Lake project with Mathlib v4.33.1 already built (Lean v4.33.1).
#   sh build.sh /path/to/that/project [output folder]
[ -d "$1" ] || { echo "usage: sh build.sh PROJECT [OUT]"; exit 2; }
here=$(cd "$(dirname "$0")" && pwd)
out=${2:-$here/../../../build/sparse-determinants}
mkdir -p "$out" && out=$(cd "$out" && pwd) || exit 1
cd "$1" || exit 1
for m in Scalar Spec Param RowDet Example Edge Weight CountDet EqScalar EqDet EqStruct EqMain EqExample EqEdge EqCount; do
  echo "== $m"
  lake env sh -c 'LEAN_PATH="$LEAN_PATH:$2" lean -R "$1" -o "$2/$3.olean" "$1/$3.lean"' sh "$here" "$out" "$m" || { echo "FAILED $m"; exit 1; }
done
echo "all files built"
