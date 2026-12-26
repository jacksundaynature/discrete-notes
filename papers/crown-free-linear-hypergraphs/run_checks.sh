#!/bin/sh
set -e
cd "$(dirname "$0")"
tmp=$(mktemp -d)
python3 -I programs/verify.py > "$tmp/verify.out"
c++ -std=c++17 -O3 -o "$tmp/check" programs/check.cpp
"$tmp/check" > "$tmp/check.out"
"$tmp/check" nobound > "$tmp/nobound.all"
tail -1 "$tmp/nobound.all" > "$tmp/check_nobound.out"
c++ -std=c++17 -O3 -o "$tmp/recount" programs/recount.cpp
"$tmp/recount" > "$tmp/recount.out"
python3 -I programs/sharp.py > "$tmp/sharp.out"
for f in verify check check_nobound recount sharp; do
  cmp "$tmp/$f.out" "output/$f.out"
  echo "$f ok"
done
