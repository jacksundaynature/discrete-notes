#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d ./sweep.XXXXXXXX)
export TMPDIR="$PWD/${work#./}"
trap 'rm -rf "$work"' EXIT
"${CXX:-c++}" -O3 -std=c++17 programs/test.cpp -o "$work/test"
for n in 9 10
do
    case "$n" in
        9) label=nine ;;
        10) label=ten ;;
    esac
    nice -n 15 "${GENG:-geng}" -cq "$n" > "$work/$n.g6"
    nice -n 15 "$work/test" "$n" < "$work/$n.g6" > "$work/$label.txt"
    diff -u "output/$label.txt" "$work/$label.txt"
done
echo "Both sweeps passed."
