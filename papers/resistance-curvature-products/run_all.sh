#!/bin/sh
# exact checks, below one minute; needs Python 3 with numpy and scipy
set -e
cd "$(dirname "$0")/programs"
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1
mkdir -p output
python3 check_lambda.py > output/check_lambda.txt
python3 check_threshold.py 12 > output/check_threshold.txt
python3 check_lift.py 15 > output/check_lift.txt
python3 check_general.py > output/check_general.txt
python3 check_hamilton.py > output/check_hamilton.txt
tail -n 3 output/*.txt
