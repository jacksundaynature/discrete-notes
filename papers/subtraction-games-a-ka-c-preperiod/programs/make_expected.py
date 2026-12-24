"""Writes the list replay_expected.tsv that codex_checks/replay_independent.cpp reads:
k, a, c, preperiod, p0, E, survivor for even k=4..20, a<=12, all residues, with the values c of check_formula.py"""
from check_formula import start
from formula import formula
n = 0
with open('replay_expected.tsv', 'w') as f:
    for k in range(4, 21, 2):
        for a in range(1, 13):
            for c in range(start(k, a), start(k, a) + (k+1)*a): f.write(' '.join(map(str, (k, a, c, *formula(k, a, c)))) + '\n'); n += 1
print('cases', n)
