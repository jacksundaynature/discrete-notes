#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/$work"
export CLANG_MODULE_CACHE_PATH="$TMPDIR/modules"
export PYTHONDONTWRITEBYTECODE=1
python3 programs/bounds.py > "$work/bounds.txt"
diff -u output/bounds.txt "$work/bounds.txt"
python3 programs/identities.py > "$work/identities.txt"
diff -u output/identities.txt "$work/identities.txt"
"${CXX:-c++}" -std=c++17 -O2 programs/eight.cpp -o "$work/eight"
"$work/eight" > "$work/eight.txt"
diff -u output/eight.txt "$work/eight.txt"
reject() {
    clue=$1
    shift
    if "$@" > "$work/failure" 2>&1; then
        echo "Unexpected success for $*"
        exit 1
    else
        test "$?" -eq 1
    fi
    grep -F "$clue" "$work/failure"
}
reject 'Opposite pair certificate fails' python3 programs/bounds.py pair
reject 'Failure certificate fails' python3 programs/bounds.py gap
reject 'Same-side correction fails' python3 programs/identities.py same
reject 'Double-edge coefficient rejected' python3 programs/identities.py overlap
reject 'No match in 3 trials' "$work/eight" three
echo 'All checks passed'
