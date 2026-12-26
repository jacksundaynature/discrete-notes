# From the definition: unit steps, state (vertex, destination, visited set); exact rationals.
import sys
from fractions import Fraction as F
from trees import *
def H(k): return sum(F(1,i) for i in range(1,k+1))
def moments(adj):   # mean for every start, and uniform-start mean and variance
    n=len(adj); D=dist(adj); full=(1<<n)-1
    nxt=[[None if i==j else next(u for u in adj[i] if D[u][j]==D[i][j]-1) for j in range(n)] for i in range(n)]
    # process visited sets from large to small; inside one set solve linear system for boundary values
    from functools import lru_cache
    sys.setrecursionlimit(10000)
    memo={}
    def V(S):       # list over i in S : (m1,m2) at a trip boundary with visited set S
        if S==full: return {i:(F(0),F(0)) for i in range(n)}
        if S in memo: return memo[S]
        I=[i for i in range(n) if S>>i&1]; N=len(I); ix={v:a for a,v in enumerate(I)}
        A=[[F(int(a==b)) for b in range(N)] for a in range(N)]; info=[]
        for i in I:
            row=[]
            for j in range(n):
                if j==i: continue
                v=i; T=S; t=0
                while v!=j and T!=full: v=nxt[v][j]; T|=1<<v; t+=1
                row.append((j,T,t))
                if T==S: A[ix[i]][ix[j]]-=F(1,n-1)
            info.append(row)
        def run(rhs):
            M=[r[:]+[x] for r,x in zip(A,rhs)]
            for c in range(N):
                p=next(r for r in range(c,N) if M[r][c]!=0); M[c],M[p]=M[p],M[c]
                iv=1/M[c][c]; M[c]=[x*iv for x in M[c]]
                for r in range(N):
                    if r!=c and M[r][c]!=0:
                        f=M[r][c]; M[r]=[x-f*y for x,y in zip(M[r],M[c])]
            return [M[r][N] for r in range(N)]
        def out(j,T): return (F(0),F(0)) if T==full else V(T)[j]
        m1=run([sum((t+(0 if T==S else out(j,T)[0])) for j,T,t in row)/F(n-1) for row in info])
        g=lambda j,T:(m1[ix[j]],F(0)) if T==S else out(j,T)
        m2=run([sum(t*t+2*t*g(j,T)[0]+g(j,T)[1] for j,T,t in row)/F(n-1) for row in info])
        memo[S]={i:(m1[a],m2[a]) for a,i in enumerate(I)}; return memo[S]
    r=[V(1<<i)[i] for i in range(n)]
    m=sum(x[0] for x in r)/n; return [x[0] for x in r],m,sum(x[1] for x in r)/n-m*m
def formula(adj):
    n=len(adj); D=dist(adj); s=[sum(d) for d in D]; S=sum(s); L=[v for v in range(n) if len(adj[v])==1]
    st=[]
    for i in range(n):
        K=[v for v in L if v!=i]; st.append((s[i]+S*H(len(K))-F(sum(s[v] for v in K),len(K)))/n)
    return st,(S*H(len(L))-F(sum(s[v] for v in L),len(L)))/n
if __name__=="__main__":
    bad=0
    for n in range(2,9):
        T=trees(n)
        for a in T:
            x,m,v=moments(a); y,mm=formula(a); bad+= x!=y or m!=mm
        P=[[j for j in (i-1,i+1) if 0<=j<n] for i in range(n)]; _,m,v=moments(P)
        ok= m==F(n*(n-1),2) and v==F((n-2)*(n-1)*(n+1)*(25*n*n-22*n-24),180*n); bad+=not ok
        print(n,'trees',len(T),'path mean,var',m,v,'bad',bad,flush=True)
    sys.exit(bad>0)
