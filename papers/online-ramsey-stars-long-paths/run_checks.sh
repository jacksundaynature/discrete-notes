#!/bin/sh
# Plain Python 3, no packages. About a minute or two.
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1
python3 painter.py && python3 builder.py
