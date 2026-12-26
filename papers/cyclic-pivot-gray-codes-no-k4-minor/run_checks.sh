#!/bin/sh
set -e
cd "$(dirname "$0")"
python3 programs/construct.py 10 > output/construct10.out
python3 programs/prism.py > output/prism.out
python3 programs/hcT.py 10 > output/hcT.out
python3 -u programs/random_test.py 2 150 7 > output/random.out
python3 -u programs/noncyc.py 1 420 > output/noncyc.out
