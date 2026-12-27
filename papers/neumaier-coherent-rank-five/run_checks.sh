#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
python3 -B - <<'PY'
from pathlib import Path
from hashlib import sha256

for entry in Path("SHA256SUMS").read_text().splitlines():
    digest, filename = entry.split("  ", 1)
    if sha256(Path(filename).read_bytes()).hexdigest() != digest:
        raise SystemExit("checksum mismatch: " + filename)
print("SHA256SUMS verified")
PY
work=$(mktemp -d ./replay.XXXXXX)
trap 'rm -f "$work"/*.actual
rmdir "$work"' EXIT
for name in search moments graph geometry
do
    python3 -B "programs/$name.py" > "$work/$name.actual"
    diff -u "output/$name.txt" "$work/$name.actual"
    rm "$work/$name.actual"
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
