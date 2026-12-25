#!/bin/sh
# usage: run.sh SECONDS COMMAND... -- memory limit 3 GB (resident, sampled every 0.5 s), time limit; prints the largest sampled value
T=$1; shift
nice -n 15 "$@" & P=$!
i=0; X=0; while kill -0 $P 2>/dev/null; do
 M=$(ps -o rss= -p $P 2>/dev/null | tr -d ' '); [ -n "$M" ] && [ "$M" -gt $X ] && X=$M
 [ $X -gt 3000000 ] && { kill $P; echo "stopped: memory $X KB" >&2; wait $P 2>/dev/null; exit 3; }
 i=$((i+1)); [ $i -gt $((T*2)) ] && { kill $P; echo "stopped: time, largest memory $X KB" >&2; wait $P 2>/dev/null; exit 4; }; sleep 0.5; done
wait $P; R=$?; echo "largest memory $X KB" >&2; exit $R
