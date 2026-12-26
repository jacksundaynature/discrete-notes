#!/bin/sh
# n = 13, max degree 5, in 12 parts, two at a time. Restartable: finished H are skipped.
cd "$(dirname "$0")"
seq 0 11 | xargs -P 2 -I P sh -c 'nice -n 15 ./lemma13 13 5 P 12 > d5.P.log'
echo ALLDONE > d5.done
