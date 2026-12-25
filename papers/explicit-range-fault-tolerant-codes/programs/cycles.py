"""Minimum size m(n) of a code of each of the eight kinds on the cycle C_n, for all n, by min-plus transfer matrices.
Window x0..x4 (5 consecutive bits): conditions of vertex 1 and of the pairs (1,2),(1,3). Pairs at distance >=3 have disjoint closed neighbourhoods.
n<=N0: exhaustive search with codes.valid. n>=7: closed walks of length n in the graph on 4-bit states.
All n: A^(n+p)=A^n+q as min-plus matrices for one n implies it for all larger n."""
import sys
from codes import *
INF=float('inf');N0=14
def win(k,x,skip=None):
    D=x;T=lambda i:{j for j in(i-1,i,i+1) if D[j]};B=lambda i:{j for j in(i-1,i+1) if D[j]}
    def dom(i):
        if k=='ID':return len(T(i))>=1
        if k=='LD':return D[i] or len(B(i))>=1
        return len(T(i))>=(3 if k[:3]=='ERR' else 2)
    def pr(u,v):
        s,t,a,b=T(u),T(v),B(u),B(v);j=D[u]+D[v];e={u,v}
        if k=='ID':return s!=t
        if k=='LD':return j>0 or a!=b
        if k=='RED:IC':return len(s^t)>=2
        if k=='ERR:IC':return len(s^t)>=3
        if k=='DET:IC':return len(s-t)>=2 or len(t-s)>=2
        if k=='RED:LD':return j==2 or len((a^b)-e)>=2-j
        if k=='ERR:LD':return len((a^b)-e)>=3-j
        if j==2:return a!=b
        if j==0:return len(a-b)>=2 or len(b-a)>=2
        if D[v]:a,b=b,a                       # a: detector
        return len(b-a)>=2 or len(a-b)>=1
    return dom(1) and pr(1,2) and pr(1,3)
def T5(k):
    A=[[INF]*16 for _ in range(16)]
    for w in range(32):
        x=[w>>(4-i)&1 for i in range(5)]
        if win(k,x):A[w>>1][w&15]=x[4]
    return A
def mul(A,B):
    C=[]
    for r in A:
        nz=[(x,B[i]) for i,x in enumerate(r) if x<INF];C.append([min((x+b[j] for x,b in nz),default=INF) for j in range(16)])
    return C
def brute(k,n):
    N=[1<<((v+1)%n)|1<<((v-1)%n) for v in range(n)];r=None
    for S in range(1,1<<n):
        if (r is None or pc(S)<r) and valid(k,N,S):r=pc(S)
    return r
def table(k,L=80):
    A=T5(k);P=[None,A]
    while len(P)<=L:P.append(mul(P[-1],A))
    m={n:min(P[n][i][i] for i in range(16)) for n in range(7,L+1)};m={n:(None if v==INF else v) for n,v in m.items()}
    per=None
    for n in range(1,41):
        for p in range(1,31):
            if n+p>L:break
            d={P[n+p][i][j]-P[n][i][j] for i in range(16) for j in range(16) if P[n][i][j]<INF or P[n+p][i][j]<INF}
            if len(d)<=1 and INF not in d and -INF not in d:per=(n,p,d.pop() if d else 0);break
        if per:break
    return m,per
if __name__=='__main__':
    for k in KINDS:
        m,per=table(k);b={n:brute(k,n) for n in range(3,N0+1)}
        bad=[n for n in range(7,N0+1) if b[n]!=m[n]]
        if bad:sys.exit('transfer matrix and exhaustive search differ %s %s'%(k,bad))
        m.update({n:b[n] for n in range(3,7)});m=dict(sorted(m.items()))
        print(k,'matrix power: from n,period,increase =',per,'| agrees with exhaustive search 7..%d'%N0)
        print('   ',' '.join('%d:%s'%(n,m[n] if m[n] is not None else '-') for n in range(3,41)))
