#!/bin/sh
set -eu
case "$0" in
  */*) cd "${0%/*}" ;;
esac
exec python3 -B - <<'PY'
import hashlib
import io
import runpy
import sys
from contextlib import redirect_stdout
from pathlib import Path

if not __debug__:
    sys.exit("Enable Python assertions for these checks.")
for line in Path("SHA256SUMS").read_text().splitlines():
    expected, filename = line.split("  ", 1)
    if hashlib.sha256(Path(filename).read_bytes()).hexdigest() != expected:
        sys.exit("Checksum mismatch for " + filename)
print("Checksums verified.")
for name in ("bounds", "signs"):
    output = io.StringIO()
    with redirect_stdout(output):
        runpy.run_path("programs/" + name + ".py", run_name="__main__")
    if output.getvalue().encode() != Path("output/" + name + ".txt").read_bytes():
        sys.exit("Output mismatch for " + name)
    print(name + " passed and matched saved output.")
print("ALL CHECKS PASSED")
PY
