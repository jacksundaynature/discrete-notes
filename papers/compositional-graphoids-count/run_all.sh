#!/bin/sh
set -e
cd "$(dirname "$0")/programs"
PYTHONDONTWRITEBYTECODE=1 python3 verify.py > verify.out
cat verify.out
