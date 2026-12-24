#!/bin/sh
# Appendix A: runs all programs, one after the other, and writes output/unequal_*.out.  Python 3.9 or later, C++17 compiler.
# Stops with an error if a check fails, or if a control does not fail.
set -e
O=output; B=build; mkdir -p $O $B
must_fail() { if "$@"; then echo "control did not fail: $*" >&2; exit 1; fi; }
python3 -B unequal_examples.py selftest > $O/unequal_selftest.out
python3 -B unequal_examples.py > $O/unequal_examples.out
must_fail python3 -B unequal_examples.py control > $O/unequal_examples_control.out
c++ -std=c++17 -O2 -ffp-contract=off unequal_margin.cpp -o $B/unequal_margin
: > $O/unequal_margin.out
for g in "2 3" "2 4" "2 5" "3 4"; do $B/unequal_margin $g 30 >> $O/unequal_margin.out; done
must_fail $B/unequal_margin 2 3 12 1 > $O/unequal_margin_control.out
: > $O/unequal_orders.out
for g in "2 3 6" "2 4 4" "2 5 3" "3 4 2"; do python3 -B unequal_orders.py $g >> $O/unequal_orders.out; done
for g in "2 3 6" "2 4 4" "2 5 3" "3 4 2"; do $B/unequal_margin $g >> $O/unequal_orders.out; done
echo done
