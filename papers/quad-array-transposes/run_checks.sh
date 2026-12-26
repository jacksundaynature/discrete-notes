#!/bin/sh
# Run from this directory: sh run_checks.sh
set -e
python3 programs/check.py
c++ -std=c++17 -O2 -o programs/params programs/params.cpp
./programs/params 1500
./programs/params 100000
rm programs/params
