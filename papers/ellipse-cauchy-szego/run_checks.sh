#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
for check in bounds geometry; do
    python3 "programs/$check.py" > "$work/$check.txt"
    diff -u "output/$check.txt" "$work/$check.txt"
done
reject() {
    if python3 "programs/$1.py" "$2" > "$work/log" 2>&1; then
        echo "Unexpected success for $2" >&2
        exit 1
    fi
    grep -Fqx "AssertionError: $3" "$work/log"
    echo "Rejected $2 ($3)"
}
reject bounds multiplicity 'comparison at the circle'
reject bounds printed 'quartic coefficient'
reject geometry nome 'kernel normalization'
echo "ALL CHECKS PASSED"
