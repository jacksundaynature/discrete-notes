# Exact check of ring.py by unit steps with visited sets (rational), N<=9; ties split 1/2 each.
# full=True: the trip that completes the cover is counted to its end.
from fractions import Fraction as F
from functools import lru_cache
from ring import ring
def ex(N,full_trip=False):
    full=(1<<N)-1; memo={}
    def V(S):
        if S in memo: return memo[S]
        I=[i for i in range(N) if S>>i&1]; m=len(I); ix={v:a for a,v in enumerate(I)}
        M=[[F(int(a==b)) for b in range(m)]+[F(0)] for a in range(m)]
        for i in I:
            for j in range(N):
                if j==i: continue
                d=(j-i)%N; dirs=[1] if 2*d<N else [-1] if 2*d>N else [1,-1]
                for s in dirs:
                    p=F(1,(N-1)*len(dirs)); x=i;T=S;t=0
                    while x!=j and (full_trip or T!=full): x=(x+s)%N; T|=1<<x; t+=1
                    M[ix[i]][m]+=p*t
                    if T==S: M[ix[i]][ix[j]]-=p
                    elif T!=full: M[ix[i]][m]+=p*V(T)[j]
        for c in range(m):
            q=next(r for r in range(c,m) if M[r][c]!=0); M[c],M[q]=M[q],M[c]; iv=1/M[c][c]; M[c]=[z*iv for z in M[c]]
            for r in range(m):
                if r!=c and M[r][c]!=0: f=M[r][c]; M[r]=[z-f*y for z,y in zip(M[r],M[c])]
        memo[S]={v:M[a][m] for v,a in ix.items()}; return memo[S]
    return V(1)[0]
bad=0
for N in range(3,10):
    e=ex(N); g=ex(N,True); bad+=int(abs(float(e)-ring(N))>1e-9)+int(abs(float(g)-ring(N,True))>1e-9); print(N,e,float(e),"full",g,float(g))
print('bad',bad); raise SystemExit(bad>0)
