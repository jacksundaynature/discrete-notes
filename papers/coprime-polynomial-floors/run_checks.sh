#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
python3 -B programs/check.py > output/.actual.$$
trap 'rm -f "output/.actual.$$" "output/.failure.$$"' EXIT
diff -u output/check.txt output/.actual.$$
for variant in shift omit orbit density denominator; do
    case "$variant" in
        shift|omit) reason='column transformation' ;;
        orbit) reason='collapsed orbit' ;;
        density) reason='dependent pair' ;;
        denominator) reason='integer-valued quadratic' ;;
    esac
    if python3 -B programs/check.py "$variant" > "output/.failure.$$" 2>&1; then
        echo "Unexpected success for $variant"
        exit 1
    else
        code=$?
        test "$code" -eq 1
        grep -Fx "AssertionError: $reason" "output/.failure.$$" >/dev/null
        echo "Rejected $variant ($reason)"
    fi
done
echo "ALL CHECKS PASSED"
