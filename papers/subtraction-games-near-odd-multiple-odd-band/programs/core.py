"""Common functions. Notation of paper.md: s = sigma, D, N, I, y, M; J = MN+I, Y = MD+y."""
import subprocess
from math import gcd
MX=[0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,4]
def grundy(a,b,c,n):
    g=bytearray(n)
    for i in range(n):
        x=0
        if i>=a:x=1<<g[i-a]
        if i>=b:x|=1<<g[i-b]
        if i>=c:x|=1<<g[i-c]
        g[i]=MX[x]
    return g
def seq(N,D,J,Y,n):
    """x_K, A_K for K < n: the recurrence (3)"""
    x=[];A=[]
    for K in range(n):
        v=x[K-1] if K else 0
        if K>=N: v=max(v,x[K-N]+D)
        if K>=J+1: v=max(v,x[K-J-1]+Y)
        A.append(v);u=v
        if K>=N-1: u=min(u,A[K-N+1]+D)
        if K>=J: u=min(u,A[K-J]+Y)
        x.append(u)
    return x,A
def game(a,N,s,D,I,y,M): return a,(2*N-1)*a+s*D,M*(2*N*a+s*D)+(2*I+1)*a+s*y
def admissible(a,N,s,D,I,y):
    return D<=a and (s>0 or (N>=2 and D<a and (I<=N-2 or 2*D-y<=a)))
def val(u,K,N,D): return u[K%N]+D*(K//N)
def G(u,N,D,I,y): return [sorted((u[K],val(u,K-I-1,N,D)+y,val(u,K-I,N,D)+y))[1] for K in range(N)]
def orbit(N,D,I,y):
    """T, case (A, B, H; HA, HB for equality) and u^T"""
    u=[0]*N;t=0
    while 1:
        z=G(u,N,D,I,y);al=[val(u,K-I-1,N,D)+y for K in range(N)];be=[val(u,K-I,N,D)+y for K in range(N)]
        k=('H' if z==u else '')+('A' if z==al else '')+('B' if z==be else '')
        if k: return t,k,u
        u=z;t+=1
def states(N,D,I,y,n):
    st=[[0]*N]
    while len(st)<n: st.append(G(st[-1],N,D,I,y))
    return st
def period(a,N,s,D,I,y,c):
    """the table of Theorem 1"""
    b=(2*N-1)*a+s*D;h=a+b;u=N*y-I*D
    if u<0: return b+c
    if u>D: return a+c
    if u==0: return h*gcd(N,I)//N
    if u==D: return h*gcd(N,I+1)//N
    return h
def turns(N,D,I,y):
    """T and the starting cells of the packets that are positive / negative at the time T-1"""
    c=[N-I-1 if w<=y else -I for w in range(1,D+1)];b=[int(w<=y) for w in range(1,D+1)];t=0;P=Q=[]
    while any(c):
        P=[w+1 for w in range(D) if c[w]>0];Q=[w+1 for w in range(D) if c[w]<0];t+=1
        for w in range(D):
            if c[w]:
                v=(w+t*y)%D
                if c[w]>0: c[w],b[v]=c[w]-(1-b[v]),1
                else: c[w],b[v]=c[w]+b[v],0
    return t,P,Q
def ell(a,N,s,D,I,y,c):
    """Theorem 2; for s=-1 it is proved for a>=2D only"""
    T,P,Q=turns(N,D,I,y);b=(2*N-1)*a+s*D;h=a+b;f=[]
    if not T: return 0
    if Q: f.append(T*(b+c)-a-y-(D-max(Q)) if s>0 else T*(b+c)-2*a+D)
    if P: f.append(T*(a+c)+(N-I-3)*h+(2*a if s>0 else a+y+1-min(P)))
    return max(f)
def direct(exe,L):
    """least preperiod and least period from the definition"""
    o=subprocess.run([exe],input='\n'.join('%d %d %d'%q for q in L),capture_output=True,text=True,check=True).stdout
    R=[tuple(map(int,z.split())) for z in o.splitlines()]
    assert [r[:3] for r in R]==[tuple(q) for q in L]
    return R
def show(C):
    for k in sorted(C,key=str): print(*(k if isinstance(k,tuple) else (k,)),C[k],sep=' | ')
