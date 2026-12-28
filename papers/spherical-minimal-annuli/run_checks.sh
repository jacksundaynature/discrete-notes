#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
export PYTHONDONTWRITEBYTECODE=1
check_output() {
    actual=$(python3 "programs/$1.py")
    expected=$(cat "output/$1.txt")
    test "$actual" = "$expected"
    printf '%s\n' "$actual"
}
check_output identities
check_output enclose
reject() {
    if diagnostic=$(python3 -u -c "$1" 2>&1); then
        echo "unexpected acceptance of $2"
        exit 1
    fi
    case "$diagnostic" in
        *"ArithmeticError: $2"*) echo "rejected $2" ;;
        *) echo "$diagnostic"; exit 1 ;;
    esac
}
reject 'from programs.identities import main; main("auxiliary")' 'auxiliary'
reject 'from programs.identities import main; main("integral")' 'transport'
reject 'from programs.identities import main; main("limit")' 'critical derivative'
reject 'from programs.enclose import Q, check; check(Q("0.79572489"), Q("16.637580270"), Q("16.637580275"), True)' 'shooting bracket'
reject 'from programs.enclose import Q, check; check(Q("0.79572490"), Q("16.637581325"), Q("16.637581335"), True)' 'derivative sign'
echo "ALL CHECKS PASSED"
