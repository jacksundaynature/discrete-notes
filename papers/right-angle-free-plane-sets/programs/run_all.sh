#!/bin/sh
# usage: sh run_all.sh outdir    (fast part, a few minutes, one process)
P=$(cd "$(dirname "$0")" && pwd); O=$1; mkdir -p "$O"
c++ -std=c++17 -O3 -Wno-empty-body -o "$O/ex3" "$P/ex3.cpp"; c++ -std=c++17 -O3 -Wno-empty-body -o "$O/ex2" "$P/ex2.cpp"
python3 -B "$P/bounds.py" > "$O/bounds.txt"
python3 -B "$P/char2.py" > "$O/char2.txt"
python3 -B "$P/graphs.py" > "$O/graphs.txt"
python3 -B "$P/identities.py" > "$O/identities.txt"
c++ -std=c++17 -O3 -o "$O/wsearch" "$P/wsearch.cpp"
{ for a in "2 4" "2 5" "3 12" "3 13" "4 24" "4 25"; do "$O/wsearch" $a; done; } > "$O/wsearch.txt"; rm -f "$O/wsearch"
{ for a in "2 1 3" "3 -1 4" "3 -2 4" "3 -2 5" "4 1 5" "5 -1 6" "5 -2 6" "7 -1 8" "7 -2 8" "7 -2 9" "8 1 9" "9 -1 11" "9 -1 12" "9 -2 10" "11 -1 12" "11 -2 12" "13 -1 14" "13 -2 14" "16 1 17" "17 -1 18" "17 -2 18" "19 -1 20" "19 -2 20"; do "$O/ex3" $a; done
echo "# noncollinear sets of size q"
for a in "3 -1" "3 -2" "4 1" "5 -1" "5 -2" "7 -1" "7 -2" "8 1" "9 -1" "9 -2" "11 -1" "11 -2" "13 -1" "13 -2" "16 1" "17 -1" "17 -2" "19 -1" "19 -2"; do set -- $a; "$O/ex3" $1 $2 $1 1; done; } > "$O/exact_small.txt"
{ for a in "3 2 1 4" "3 1 1 5" "4 1 1 5" "5 2 1 6" "5 1 1 6" "7 3 1 8" "7 1 1 9" "8 1 1 9" "9 4 1 12" "9 1 1 10" "11 2 1 12" "11 1 1 12" "13 2 1 14" "13 1 1 14"; do "$O/ex2" $a; done
echo "# right triangles only (W)"
for a in "4 1 0 5" "8 1 0 12" "8 1 0 13" "3 1 0 5" "5 1 0 6" "7 1 0 10" "7 1 0 11" "9 1 0 10" "11 1 0 12" "13 1 0 16" "13 1 0 17"; do "$O/ex2" $a; done; } > "$O/second_program.txt"
{ for a in "3 dot 4" "3 other 5" "4 dot 5" "5 dot 6" "5 other 6" "7 dot 8" "7 other 9" "8 dot 9" "9 dot 10" "9 other 12" "11 dot 12" "11 other 12"; do python3 -B "$P/search.py" $a; done
for a in 3 5 7 9 11; do python3 -B "$P/noncol.py" $a dot; python3 -B "$P/noncol.py" $a other; done; } > "$O/python_exact.txt"
C="python3 -B $P/verify.py"
{ $C 3 c=1 0,0 1,0 2,1 2,2; $C 7 c=1 0,0 1,0 2,0 3,0 5,2 5,3 5,4 5,5; $C 9 c=4 0,0 1,0 3,0 5,0 7,1 8,1 2,3 4,3 6,5 6,7 6,8
echo "# controls, must fail"; $C 9 c=4 0,0 1,0 3,0 5,0 7,1 8,1 2,3 4,3 6,5 6,7 6,0; $C 7 dot 0,0 1,0 2,0 3,0 5,2 5,3 5,4 5,5; $C 5 dot 0,0 1,2 2,4; } > "$O/witnesses.txt"
rm -f "$O/ex2" "$O/ex3"
