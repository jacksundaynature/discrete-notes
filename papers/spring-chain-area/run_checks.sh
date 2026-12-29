#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
if command -v sha256sum >/dev/null; then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
d=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$d"' EXIT
export TMPDIR="$d"
if [ -z "${GMP_PREFIX:-}" ] && command -v brew >/dev/null; then
    GMP_PREFIX=$(dirname "$(dirname "$(command -v brew)")")
fi
if [ -n "${GMP_PREFIX:-}" ]; then
    export CPLUS_INCLUDE_PATH="$GMP_PREFIX/include${CPLUS_INCLUDE_PATH:+:$CPLUS_INCLUDE_PATH}"
    export LIBRARY_PATH="$GMP_PREFIX/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
fi
build() {
    "${CXX:-c++}" -O3 -std=c++17 -ffp-contract=off \
        "programs/$1.cpp" -lgmpxx -lgmp -o "$d/$1"
}
build nodes
nice -n 15 "$d/nodes" 3 80 80 >"$d/row"
sed -n '18001,18225p' output/grid3 >"$d/reference"
cmp "$d/row" "$d/reference"
build control
for n in 2 3; do
    nice -n 15 "$d/control" "$n" <"output/grid$n" >"$d/control$n.txt"
done
build long
nice -n 15 "$d/long" >"$d/matrices"
cmp "$d/matrices" output/matrices
python3 programs/spectrum.py "$d/matrices" >"$d/spectrum.txt"
sh programs/areas.sh "$d"
python3 programs/compare.py "$d" >"$d/comparison.txt"
for f in control2 control3 spectrum area2 area3 comparison; do
    diff -u "output/$f.txt" "$d/$f.txt"
done
echo "ALL CHECKS PASSED"
