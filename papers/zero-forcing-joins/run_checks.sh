#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
tmpdir_check=".check-$$"
mkdir "$tmpdir_check"
trap 'rm -f "$tmpdir_check/audit" "$tmpdir_check/layers" "$tmpdir_check/audit.txt" "$tmpdir_check/check.txt"
      rm -f "$tmpdir_check/xcrun_db"
      rmdir "$tmpdir_check"' EXIT
export TMPDIR="$PWD/$tmpdir_check"
"${CXX:-c++}" -O3 -std=c++17 -Wall -Wextra programs/audit.cpp -o "$tmpdir_check/audit"
"$tmpdir_check/audit" "$tmpdir_check/layers" > "$tmpdir_check/audit.txt"
diff -u output/audit.txt "$tmpdir_check/audit.txt"
python3 -B programs/check.py "$tmpdir_check/layers" > "$tmpdir_check/check.txt"
diff -u output/check.txt "$tmpdir_check/check.txt"
echo "ALL CHECKS PASSED"
