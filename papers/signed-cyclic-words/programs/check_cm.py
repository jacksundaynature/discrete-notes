"""Section 9. (P1) Theorem 9.3 = the definition of c_m(d) by D_1, D_2. (P3) Corollary 9.6 for 8 final words: the product has no terms in the highest computed degrees. control: without the last factor. usage: check_cm.py B"""
import sys
from collections import Counter
from blocks import cm,ends,formula
B=int(sys.argv[1]); C=Counter()
def ops(m,d):
    g=Counter({(d,0,0):1})                                  # eta, zeta, t
    for _ in range(m):
        f=Counter()
        for (i,j,a),c in g.items():
            for s in range(i): f[i-1-s,j+s,a]+=c
        g=Counter()
        for (i,j,a),c in f.items():
            for s in range(j): g[i+s,j-1-s,a+s]+=c
    r=Counter()
    for (i,j,a),c in g.items(): r[a]+=c
    return tuple(r[a] for a in range(max(r)+1)) if r else (0,)
for m in range(5):
    for d in range(0,2*m+7): C['(P1)',ops(m,d)==cm(m,d)]+=1
rg=[(a,b) for a in range(B+1) for b in range(B+1)]
def top(f,l,rho,m,less=None):
    e=[1]*(l-2*rho)+[rho+i for i in range(m+1) for _ in range(m-i+1)]
    if less in e: e.remove(less)
    for n in e: f=Counter({k:f[k]-f[k[0]-n,k[1]-n] for k in rg})
    return max(max(k) for k,v in f.items() if v)
ex=None
for w in ((-1,-1,-1,1,1,1),(-1,-1,1,1,1,1),(-1,1,1,1,1,1),(-1,1,-1,1,1,1),(-1,-1,1,-1,1,1),(-1,-1,-1,1,1,1,1),(-1,-1,-1,-1,1,1,1,1),(-1,-1,1,1,-1,-1,1,1)):
    l=len(w); rho=len(ends(w))//2; f=formula(w,B)
    for m in f:
        C['(P3) degree < B-1 in p and in q',top(f[m],l,rho,m)<B-1]+=1; C['control (P3): without the last factor',top(f[m],l,rho,m,rho+m)<B-1]+=1
    if ex is None: ex={m:[f[m][j,j] for j in range(9)] for m in f}
print('--- +++, J+=J-=0..8, by lost pairs:',ex); print('all:',[sum(ex[m][j] for m in ex) for j in range(9)])
for k in sorted(C): print(' ',k,C[k])
