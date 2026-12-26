#!/bin/sh
# n = 13, max degree <= 4, in 200 parts, one at a time (restartable: parts with a DONE line are skipped).
cd "$(dirname "$0")"
for p in $(seq 0 199); do
  grep -q '^DONE' d4/part.$p.log 2>/dev/null && continue
  nice -n 15 ./genaug ext g12.bin 13 $p 200 > d4/part.$p.log
done
echo ALLDONE > d4.done
