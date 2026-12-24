"""The example of Theorem 2: j=k-2, s=1, a>=m+2 gives E=k-1 and preperiod (k-1)c-m"""
from formula import formula
from states import direct, onset
n = bad = nd = bd = 0
for k in range(4, 21, 2):
    m = k//2
    for a in range(m+2, m+20):
        c = a*((k+1)*6*k + k-2) + 1; n += 1; bad += formula(k, a, c) != ((k-1)*c-m, c+a, k-1, 'S')
        if k <= 8 and a <= m+4:
            c = a*((k+1)*(k+m//2+6) + k-2) + 1; nd += 1; bd += onset(direct(a, k*a, c, (k+3)*c), c+a) != (k-1)*c-m
print('formula: cases', n, 'differences', bad, '| direct computation: cases', nd, 'differences', bd)
print('one less, a=m+1: E and survivor', [formula(k, k//2+1, (k//2+1)*((k+1)*6*k + k-2) + 1)[2:] for k in range(4, 13, 2)])
