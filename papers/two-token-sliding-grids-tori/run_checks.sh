#!/bin/sh
cd "$(dirname "$0")" && mkdir -p output && python3 -u programs/check.py > output/check.out && cat output/check.out && python3 -u programs/three_tokens.py > output/three_tokens.out && cat output/three_tokens.out
