#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./cap-check.XXXXXXXX)
trap 'rm -f "$work/certificates.txt" "$work/quadrature.txt"
      rmdir "$work"' EXIT
python3 -B programs/certify.py > "$work/certificates.txt"
diff -u output/certificates.txt "$work/certificates.txt"
python3 -B programs/quadrature.py > "$work/quadrature.txt"
diff -u output/quadrature.txt "$work/quadrature.txt"
echo "ALL CHECKS PASSED"
