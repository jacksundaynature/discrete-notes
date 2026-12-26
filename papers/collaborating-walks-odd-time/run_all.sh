#!/bin/sh
set -e
cd "$(dirname "$0")/programs"
export OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
for f in constants enumerate_paths lemmas t3_certificates t3_assemble; do python3 $f.py > output/$f.txt; tail -1 output/$f.txt; done
