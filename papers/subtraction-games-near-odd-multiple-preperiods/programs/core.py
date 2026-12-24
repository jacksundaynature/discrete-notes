"""Common functions. Notation of paper.md: s = sigma, D, N, I, y, M; J = MN+I, Y = MD+y. The first part is taken over from AMR-2026-048."""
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
    """x_K, A_K for K < n: the recurrence (4)"""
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
def period(a,N,s,D,I,y,c):
    """the least period: Theorem 1 of Part II"""
    b=(2*N-1)*a+s*D;h=a+b;u=N*y-I*D
    if u<0: return b+c
    if u>D: return a+c
    if u==0: return h*gcd(N,I)//N
    if u==D: return h*gcd(N,I+1)//N
    return h
def row(N,D,I,y): return 'A' if N*y>(I+1)*D else 'B' if N*y<I*D else 'H'
def packets(N,D,I,y):
    """the process of Section 1 at the times 0..T: lists of (c, b); c[w] is the value of the packet from w = 1..D, b[cell modulo D]"""
    R=row(N,D,I,y);c=[None]+[N-I-1 if w<=y else -I for w in range(1,D+1)];b=[int(0<v<=y or y==D) for v in range(D)];H=[(c[:],b[:])]
    while not (all(b) if R=='A' else not any(b) if R=='B' else not any(c[1:])):
        t=len(H)
        for w in range(1,D+1):
            v=(w+t*y)%D
            if c[w]>0: c[w],b[v]=c[w]-(1-b[v]),1
            elif c[w]<0: c[w],b[v]=c[w]+b[v],0
        H.append((c[:],b[:]))
    return H
def hits(N,D,I,y,H):
    """T>=1, rows (A),(B): the starting cells H of the packets that change a bit in the last step, and m"""
    T=len(H)-1;c,b=H[-2];z=int(row(N,D,I,y)=='B');h=[w for w in range(1,D+1) if c[w] and b[(w+T*y)%D]==z]
    return h,min(abs(c[w]) for w in h)
def table(a,N,s,D,I,y,c,H=None):
    """the number f of Section 1: Theorem 1 for (A),(B), Theorem 2 of Part II for (H)"""
    H=H or packets(N,D,I,y);T=len(H)-1;R=row(N,D,I,y);b=(2*N-1)*a+s*D;h=a+b;e=N-I-2
    if R=='A' and T<=e: return e*(a+c)+(e-1)*h+(a if s>0 else y) if e else 0
    if T==0: return 0
    v=H[-2][0];W=range(1,D+1)
    if R=='H':
        P=[w for w in W if v[w]>0];Q=[w for w in W if v[w]<0];f=[]
        if Q: f.append(T*(b+c)-a-y-(D-max(Q)) if s>0 else T*(b+c)-2*a+D)
        if P: f.append(T*(a+c)+(e-1)*h+(2*a if s>0 else a+y+1-min(P)))
        return max(f)
    hh,m=hits(N,D,I,y,H);hm=[w for w in hh if abs(v[w])==m]
    if R=='B':
        if s>0: return T*(b+c)-(2*m-1)*a-y-(D-max(w for w in W if v[w]<=-m))
        return T*(b+c)-2*m*a+y+D+1-min(hm)
    f=T*(a+c)+(e-m)*h
    return f+2*m*a-(y-max(hm)) if s>0 else f+(2*m-1)*a+y+1-min(w for w in W if v[w]>=m)
def ell(a,N,s,D,I,y,c,H=None):
    """Theorems 1 and 2: the least preperiod"""
    f=table(a,N,s,D,I,y,c,H)
    if s<0 and I==0 and a<D+y:
        if N==2 and y<D: return f+a
        if N==3 and D<=2*y: return f+4*a
    return f
def rounds(N,I,y,D):
    """the procedure before Theorem 3: type, t1, P, Q, j, o, y', D' at the stop"""
    P=N-I-1;Q=I;j=o=1;z,E=y,D;t=0
    while 1:
        if P==0: return 'J',t,P,Q,j,o,z,E
        if Q==0: return 'O',t,P,Q,j,o,z,E
        if 2*z<=E:
            if P<Q+o: return 'J',t+P,P,Q,j,o,z,E
            if 2*z==E: return 'O',t+Q,P,Q,j,o,z,E
            t+=Q+o;P-=Q+o;j+=o;E-=z
        else:
            if Q<P+j: return 'O',t+Q,P,Q,j,o,z,E
            t+=P+j;Q-=P+j;o+=j;z,E=2*z-E,z
def normal(N,I,y,D):
    """the same with J and O exchanged if the type is O"""
    ty,t,P,Q,j,o,z,E=rounds(N,I,y,D)
    return (t,P,Q,j,o,z,E) if ty=='J' else (t,Q,P,o,j,E-z,E)
def T_formula(N,D,I,y,up=0):
    """Theorem 3; up=1 is a control: the counts are rounded up"""
    if y in (0,D): return 0
    t,P,Q,j,o,z,E=normal(N,I,y,D);lam=j+P;H=row(N,D,I,y)=='H'
    if Q==0 or (H and P>=Q and 2*z==E): return t
    for L in range(1,4*N+4):
        if H:
            m=(L*z+up*(E-1))//E;n=L-m
            if m>=1 and m*lam>=n*Q: return t+(n-1)*o+m*j-(m*lam-n*Q)
        else:
            n=(L*(E-z)+up*(E-1))//E;m=L-n
            if n>=1 and m*lam<=n*Q: return t+(n-1)*o+m*j
def direct(exe,L):
    """least preperiod and least period from the definition"""
    o=subprocess.run([exe],input='\n'.join('%d %d %d'%q for q in L),capture_output=True,text=True,check=True).stdout
    R=[tuple(map(int,z.split())) for z in o.splitlines()]
    assert [r[:3] for r in R]==[tuple(q) for q in L]
    return R
def show(C):
    for k in sorted(C,key=str): print(*(k if isinstance(k,tuple) else (k,)),C[k],sep=' | ')
