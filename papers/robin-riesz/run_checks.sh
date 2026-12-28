#!/bin/sh
set -eu
case "$0" in
    */*) cd "${0%/*}" ;;
esac
exec python3 -B - <<'PY'
from contextlib import redirect_stdout
from hashlib import sha256
from io import StringIO
from pathlib import Path
import runpy

manifest = Path("SHA256SUMS")
listed = set()
for line in manifest.read_text(encoding="utf-8").splitlines():
    digest, name = line.split("  ", 1)
    if sha256(Path(name).read_bytes()).hexdigest() != digest:
        raise SystemExit("Checksum mismatch for " + name)
    listed.add(name)
required = {"paper.md", "README.md", "run_checks.sh"}
for stem in ("algebra", "modes"):
    required.update(("programs/"+stem+".py", "output/"+stem+".txt"))
if listed != required:
    raise SystemExit("Unexpected manifest contents")
print("Checksums passed")
for stem in ("algebra", "modes"):
    recorded = Path("output",stem+".txt").read_bytes()
    stream = StringIO()
    with redirect_stdout(stream):
        runpy.run_path("programs/"+stem+".py", run_name="__main__")
    if stream.getvalue().encode("utf-8") != recorded:
        raise SystemExit("Output mismatch for " + stem)
    print(stem + " passed")
print("ALL CHECKS PASSED")
PY
