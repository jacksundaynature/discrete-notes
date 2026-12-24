#!/usr/bin/env python3
"""The construction of the lower bound: blocks for all words over 1..q, q=m-3, in lexicographic order of the types.
The orders are built, every pair of points is compared with the intended type, and the largest configuration is computed."""
import itertools
from functools import cmp_to_key
from check_kappa_k import analyse
def build(k,m,low_only=False):
    q=m-3; E=list(itertools.product((1,-1),repeat=k-1)); K=len(E); X=[]
    for a in itertools.product(range(1,q+1),repeat=K):
        J=[e for e in range(K) if a[e] in (1,q)]; X+=[(a,i,J) for i in range(len(J)+1)]
    def rel(x,y):
        """(type, +1 if x is below y)"""
        if x[0]!=y[0]:
            e=next(e for e in range(K) if x[0][e]!=y[0][e]); return e,1 if x[0][e]<y[0][e] else -1
        c=max(x[1],y[1]); e=x[2][c-1]; centre_below=x[0][e]==1 or low_only
        return e,(1 if (x[1]==c)==centre_below else -1)
    P=[]
    for i in range(k):
        def cmp(x,y):
            if x is y: return 0
            e,d=rel(x,y); return -d*(1 if i==0 else E[e][i-1])
        o=sorted(range(len(X)),key=cmp_to_key(lambda u,v:cmp(X[u],X[v]))); r=[0]*len(X)
        for n,u in enumerate(o): r[u]=n
        P.append(r)
    if len(X)<=800:
        for u in range(len(X)):
            for v in range(u):
                e,d=rel(X[u],X[v]); assert (P[0][u]<P[0][v])==(d>0) and all((P[i][u]<P[i][v])==(d*E[e][i-1]>0) for i in range(1,k))
    return P
if __name__=='__main__':
    print('k m | points, (m-3)^(K-1) (m-3+2^k) | largest configuration (must be m-1)')
    for k,m in ((2,5),(2,6),(2,7),(2,8),(3,5),(3,6),(3,7),(4,5)):
        P=build(k,m); n=len(P[0]); K=2**(k-1); b=analyse(P)[0]; assert n==(m-3)**(K-1)*(m-3+2**k) and b==m-1; print(k,m,'|',n,'|',b)
    for k,m in ((2,5),(3,5)):
        print('CONTROL all centres below, k m',k,m,': largest configuration',analyse(build(k,m,True))[0])
    for K in (2,4,8,16):
        for m in range(5,30):
            q=m-3; f=lambda g:sum(__import__('math').comb(K,j)*2**j*(q-2)**(K-j)*g(j) for j in range(K+1))
            assert f(lambda j:1+j)==q**(K-1)*(q+2*K) and f(lambda j:max(1,2*j))==(q-2)**K+4*K*q**(K-1)
    print('sums over the assignments agree with the closed forms, K = 2,4,8,16, m < 30')
