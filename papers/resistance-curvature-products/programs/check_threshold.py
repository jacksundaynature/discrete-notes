"""Theorem 1 against a direct decision of RP / SRN / no for G x H (no use of the theorem)."""
import sys; from rc import *
from collections import Counter
NM = int(sys.argv[1]); Gs = {n: graphs(n) for n in range(2, 7)}; print('classes', {n: len(g) for n, g in Gs.items()})
L = {(n, i): lam(n, g)[0] for n in Gs for i, g in enumerate(Gs[n])}
cnt = Counter(); bad = 0; nonuni = []; same = 0
for m in (2, 3, 4, 5, 6):
    for j, h in enumerate(Gs[m]):
        U = minmaxdeg(m, h)[0] == F(2*(m-1), m)
        for n in Gs:
            if n*m > NM: continue
            for i, g in enumerate(Gs[n]):
                ty, M, a = classify(n*m, product(n, g, m, h)); pred = L[n, i] < m
                cnt[m, 'uniform' if U else 'other', 'lam<m' if pred else 'lam>=m', ty] += 1
                if U and (ty == 'RP') != pred or U and ty == 'SRN': bad += 1; print('BAD', g, h, ty, L[n, i])
                if ty != 'no' and not pred: bad += 1; print('BAD necessity', g, h, ty)
                if not U and pred and ty == 'no': nonuni.append((n, g, m, h, str(L[n, i]), str(M)))
for k in sorted(cnt): print(*k, cnt[k])
print('pairs', sum(cnt.values()), 'violations of Theorem 1:', bad)
print('control: non-uniform H with lambda(G)<m and product not RN:', len(nonuni)); print(' first:', nonuni[:2])
assert bad == 0 and nonuni
