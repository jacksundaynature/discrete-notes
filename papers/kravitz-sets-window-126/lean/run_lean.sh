#!/bin/bash
# usage: LEAN_PATH=<compiled Mathlib and its dependencies> [LEAN_BIN=<bin folder of Lean 4.33.1>] bash run_lean.sh <empty output folder>
# Compiles the checker to native code, runs the four computations (two at a time), then checks the theorems.
cd "$(dirname "$0")" || exit 1
O=$1; [ -d "$O" ] && [ -z "$(ls -A "$O")" ] || { echo "give an empty folder"; exit 1; }
B=${LEAN_BIN:+$LEAN_BIN/}; export LEAN_PATH=$O:$LEAN_PATH
"${B}lean" -o "$O/KravitzCheck.olean" -c "$O/KravitzCheck.c" KravitzCheck.lean &&
"${B}leanc" -c -O3 -DLEAN_EXPORTING -o "$O/kc.o" "$O/KravitzCheck.c" &&
"${B}leanc" -shared -o "$O/libKravitzCheck.dylib" "$O/kc.o" || exit 1
part() { local s=$(date +%s); "${B}lean" --plugin="$O/libKravitzCheck.dylib" -o "$O/KravitzPart$1.olean" "KravitzPart$1.lean" && echo "part $1: accepted, $(( $(date +%s) - s )) s"; }
part 2 & a=$!; { part 1 && part 3 && part 4; } & b=$!
wait $a || exit 1; wait $b || exit 1
for m in KravitzSound KravitzAxioms Kravitz308 Kravitz462; do "${B}lean" -o "$O/$m.olean" $m.lean || exit 1; done
echo "ALL ACCEPTED"
