#!/bin/bash
cd "$(dirname "$0")/programs" && PYTHONDONTWRITEBYTECODE=1 python3 check_ap4.py
