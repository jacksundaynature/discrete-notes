#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
unset PYTHONOPTIMIZE
for name in fibres slopes; do
    actual=$(python3 -B "programs/$name.py")
    expected=$(cat "output/$name.txt")
    if [ "$actual" != "$expected" ]; then
        echo "Output mismatch for $name" >&2
        exit 1
    fi
    echo "$name matches saved output"
done
echo "All checks passed"
