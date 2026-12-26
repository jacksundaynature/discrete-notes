#!/bin/sh
# Plain Python 3, no packages. wheels.py takes a few minutes.
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1
python3 words.py && python3 circle6.py && python3 wheels.py
