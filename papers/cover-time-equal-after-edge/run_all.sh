#!/bin/sh
# exact checks, below one minute. The searches of Section 4 are in programs/small_cases.sh
set -e
cd "$(dirname "$0")/programs"
export PYTHONDONTWRITEBYTECODE=1
for f in visited_sets inclusion_exclusion family table_formula; do python3 $f.py > output/$f.txt; tail -1 output/$f.txt; done
