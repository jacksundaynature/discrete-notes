#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec python3 -B - <<'PY'
import contextlib
import difflib
import hashlib
import io
from pathlib import Path
import runpy

for line in Path("SHA256SUMS").read_text().splitlines():
    digest, name = line.split("  ", 1)
    if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
        raise SystemExit("Checksum mismatch: " + name)
print("Checksums verified")
for stem in ("boxes", "counts"):
    stream = io.StringIO()
    with contextlib.redirect_stdout(stream):
        runpy.run_path("programs/" + stem + ".py", run_name="__main__")
    expected = Path("output", stem + ".txt").read_bytes()
    actual = stream.getvalue().encode()
    if expected != actual:
        print("".join(difflib.unified_diff(expected.decode().splitlines(True),
                                           actual.decode().splitlines(True))))
        raise SystemExit("Output mismatch: " + stem)
    print(stem + ": output matches")
print("ALL CHECKS PASSED")
PY
