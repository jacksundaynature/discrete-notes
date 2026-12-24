"""Theorem 1 against the least preperiod from the computed sequence. The values c start below condition (1) of the paper.
control: C_w+1 instead of C_w (the rows with E=0 cannot change)"""
from formula import formula
from states import direct, onset, run

def start(k, a): return a*((k+1)*(k+2) + (k//2+5)*(k+1) + 2) + 1

if __name__ == '__main__':
    n = bad = ctl = 0; count = {}
    for k, top in ((4, 10), (6, 7), (8, 5), (10, 3), (12, 3)):
        for a in range(1, top+1):
            for c in range(start(k, a), start(k, a) + (k+1)*a):
                l, p, E, win = formula(k, a, c); g = direct(a, k*a, c, (E+4)*c + 2*p); t = onset(g, p)
                n += 1; bad += l != t; ctl += formula(k, a, c, 1)[0] != t; count[win] = count.get(win, 0) + 1
        print('direct computation: k =', k, ' a <=', top, ' total', n, count, 'differences', bad, 'control', ctl, flush=True)
    n = bad = 0
    for k in range(4, 21, 2):
        for a in range(1, 31 if k <= 10 else 19):
            for r in range((k+1)*a):
                _, _, E, win = formula(k, a, r + 60*(k+1)*a); c2, _, E2 = run(k, a, *divmod(r, a)); n += 1; bad += (win, E) != (c2, E2)
    print('survivor and E against the state machine: k = 4..20, residues', n, 'differences', bad)
