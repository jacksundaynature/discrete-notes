#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
date -u
lake --version
lean --version
echo '$ lake build'
time lake build
echo '$ lake env lean Audit.lean'
lake env lean Audit.lean
date -u
