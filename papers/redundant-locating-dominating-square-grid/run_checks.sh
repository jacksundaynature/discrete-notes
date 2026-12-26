#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 -I programs/check.py > .check.actual
diff -u output/check.txt .check.actual
cat .check.actual
rm .check.actual
python3 -I programs/torus.py > .torus.actual
diff -u output/torus.txt .torus.actual
rm .torus.actual
echo "All checks passed"
