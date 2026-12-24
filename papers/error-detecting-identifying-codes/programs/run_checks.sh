#!/bin/bash
# exit status 0 only if every check passes and every control fails.  Python 3, standard library only.
# The output is also written to output/ ; if that is not possible, a temporary folder is used.
set -eo pipefail
OUT=output
if ! { mkdir -p "$OUT" && touch "$OUT"/*.out "$OUT/.w" && rm -f "$OUT/.w"; } 2>/dev/null || [ -n "$(find "$OUT" -name '*.out' ! -perm -u+w)" ]; then OUT=$(mktemp -d); echo "output folder: $OUT"; fi
python3 check_cubic_1.py | tee "$OUT/check_cubic_1.out"
python3 check_cubic_2.py | tee "$OUT/check_cubic_2.out"
python3 check_relations.py | tee "$OUT/check_relations.out"
python3 check_codes.py | tee "$OUT/check_codes.out"
for f in hex_3x3 sqr_5x5 tri_5x4 kng_5x4; do
  python3 check_cert.py ../data/$f.json | tee "$OUT/check_cert_$f.out"
  if python3 check_cert.py ../data/$f.json control > "$OUT/control_$f.out"; then echo "control not detected: $f"; exit 1; fi
  cat "$OUT/control_$f.out"
done
echo "ALL CHECKS PASSED"
