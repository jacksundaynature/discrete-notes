#!/bin/sh
# Compiles the damaged and the unchanged copies, one Lean process at a time, against the files built by ../build.sh.
#   sh run.sh PROJECT OUT      OUT: the output folder of build.sh
# Prints the exit status of Lean and the first error for each copy. Ends with 0 only if all Bad copies fail and all Good copies compile.
[ -d "$1" ] && [ -d "$2/Bars037" ] || { echo "usage: sh run.sh PROJECT OUT"; exit 2; }
here=$(cd "$(dirname "$0")" && pwd); out=$(cd "$2" && pwd); c=$out/controls
mkdir -p "$c" && python3 "$here/damaged.py" "$c" > "$c/list.txt" || exit 1
cd "$1" || exit 1
wrong=0
while read -r name what; do
  lake env sh -c 'LEAN_PATH="$LEAN_PATH:$1" lean "$2"' sh "$out" "$c/$name.lean" > "$c/$name.log" 2>&1; e=$?
  echo "$name $what -> exit $e"
  grep -m1 -A1 'error' "$c/$name.log" | sed "s|^.*/$name.lean|    $name.lean|; s|^\([^ ]\)|      \1|" | cut -c1-200
  case $name in Bad*) [ $e -ne 0 ] || wrong=$((wrong+1));; *) [ $e -eq 0 ] || wrong=$((wrong+1));; esac
done < "$c/list.txt"
echo "copies with an unexpected result: $wrong"
[ $wrong -eq 0 ]
