#!/bin/sh
# Python 3 with pycosat. Arguments: largest n for Lemma 1 and for Lemma 2.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
python3 -u check.py 12 20
