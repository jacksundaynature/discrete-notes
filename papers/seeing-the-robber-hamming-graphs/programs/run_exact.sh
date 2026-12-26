#!/bin/sh
# Compiles the exhaustive search and the certificate checker and repeats the small runs of logs/exact.log.
# The certificate is written to the file given as the first argument (default cert6.txt).
# The case n=9, k=3 (not repeated here) is: ./exactk 9 3 100000 900
set -e
CERT=${1:-cert6.txt}
c++ -O3 -std=c++17 -o exactk exactk.cpp
c++ -O3 -std=c++17 -o cert_check cert_check.cpp
for a in "3 1" "4 2" "5 2" "6 2" "8 3"; do
  echo "## n k = $a"; ./exactk $a 200000 200 | tail -1 | sed 's/, time [0-9]*s//'
done
./exactk 6 2 100000 200 cert > "$CERT"
echo "## certificate n=6, k=2"; ./cert_check < "$CERT"
echo "## damaged certificate A (positions added to a member)"
awk 'NR==3{s=$NF; t=substr(s,785); gsub(/0/,"1",t); $NF=substr(s,1,784) t}{print}' "$CERT" | ./cert_check || true
echo "## damaged certificate B (a cop of a member moved)"
awk 'NR==3{$1=($1+1)%6}{print}' "$CERT" | ./cert_check || true
echo "## damaged certificate C (a witness points elsewhere)"
awk 'NR==200{$7=($7+1)%90}{print}' "$CERT" | ./cert_check || true
