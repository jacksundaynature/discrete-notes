"""Checks on all connected graphs with 3 to NMAX (default 6) vertices.  Not part of the proofs.  Exit status 3 on a failure or an undetected control.
usage: small.py data/connected_3_8.g6 [NMAX]
exact:  A(S) >= 4/n;  largest sum of 1/A over all orders <= 6(n-1);  P(no transmission in a round) <= exp(-A) (floating point)
floating point:  gst_a <= (log n+1) ast_a, gst_s <= (log n+1) ast_s, gst_a >= log n-1;  largest ast_s against (4/3)n-2 (a conjecture, does not change the exit status)"""
import sys,math
from fractions import Fraction as F
def g6(l):
    b=[ord(c)-63 for c in l.strip()];n=b[0];bits=[x>>i&1 for x in b[1:] for i in range(5,-1,-1)];E=[];k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]:E.append((i,j))
            k+=1
    return n,E
NM=int(sys.argv[2]) if len(sys.argv)>2 else 6
bad={};ctl={}
def chk(k,v,t=bad):b=t.setdefault(k,[0,0]);b[0]+=1;b[1]+=not v
best={}
def upd(k,v,g,cmp):
    if k not in best or cmp(v,best[k][0]):best[k]=(v,g)
gt=lambda a,b:a>b
lt=lambda a,b:a<b
def tail_async(n,rates,s,full):                   # P(T>t) by uniformization
    order=sorted(rates,key=lambda S:bin(S).count('1'));A={S:float(sum(r.values())) for S,r in rates.items()};L=max(A.values())
    p={S:0. for S in rates};p[s]=1.;tails=[1.]
    while tails[-1]>1e-13 and len(tails)<20000:
        q={S:x*(1-A[S]/L) for S,x in p.items()}
        for S,x in p.items():
            if x:
                for v,r in rates[S].items():
                    T=S|1<<v
                    if T!=full:q[T]+=x*float(r)/L
        p=q;tails.append(sum(p.values()))
    def P(t):
        m=L*t;w=math.exp(-m);z=0.
        for k,x in enumerate(tails):
            z+=w*x;w*=m/(k+1)
        return z
    return P
for l in open(sys.argv[1]):
    n,E=g6(l)
    if n>NM:continue
    full=(1<<n)-1;d=[0]*n;nb=[0]*n
    for i,j in E:d[i]+=1;d[j]+=1;nb[i]|=1<<j;nb[j]|=1<<i
    pc=lambda x:bin(x).count('1')
    rates={};con=[False]*(full+1)
    for S in range(1,full):
        r={}
        for v in range(n):
            if not S>>v&1 and nb[v]&S:r[v]=sum(F(1,d[u])+F(1,d[v]) for u in range(n) if S>>u&1 and nb[v]>>u&1)
        rates[S]=r;A=sum(r.values())
        chk('A(S) >= 4/n',A>=F(4,n));chk('A(S) >= 4.5/n',A>=F(9,2*n),ctl);upd(('n A(S) min',n),n*A,l.strip(),lt)
        q=1.
        for x in range(n):q*=1-pc(nb[x]&((full^S) if S>>x&1 else S))/d[x]
        chk('P(no transmission) <= exp(-A)',q<=math.exp(-float(A))+1e-12);chk('P(no transmission) <= exp(-1.3A)',q<=math.exp(-1.3*float(A))+1e-12,ctl)
    W=[F(0)]*(full+1);a=[0.]*(full+1);sy=[0.]*(full+1);step={}
    for S in range(full-1,0,-1):
        r=rates[S];A=sum(r.values());W[S]=1/A+max(W[S|1<<v] for v in r)
        a[S]=(1+sum(float(x)*a[S|1<<v] for v,x in r.items()))/float(A)
        Bd=[v for v in r];sub=[sum(1<<Bd[i] for i in range(len(Bd)) if m>>i&1) for m in range(1<<len(Bd))]
        f=[]                                      # f[m]=P(new vertices inside sub[m])
        for X in sub:
            o=full^S^X;q=1.
            for x in range(n):
                if S>>x&1:q*=1-pc(nb[x]&o)/d[x]
                elif o>>x&1:q*=1-pc(nb[x]&S)/d[x]
            f.append(q)
        for i in range(len(Bd)):
            for m in range(1<<len(Bd)):
                if m>>i&1:f[m]-=f[m^(1<<i)]
        sy[S]=(1+sum(f[m]*sy[S|sub[m]] for m in range(1,len(sub))))/(1-f[0]);step[S]=[(S|sub[m],f[m]) for m in range(len(sub)) if f[m]>1e-16]
    M=max(W[1<<v] for v in range(n));chk('sum of 1/A <= 6(n-1), every order',M<=6*(n-1));chk('sum of 1/A <= 0.7(n-1), every order',M<=F(7,10)*(n-1),ctl)
    ga=gs=0
    for v in range(n):
        P=tail_async(n,rates,1<<v,full);lo,hi=0.,60.
        for _ in range(45):
            m=(lo+hi)/2
            if P(m)>1/n:lo=m
            else:hi=m
        ga=max(ga,hi);p={1<<v:1.};t=0
        while sum(p.values())>1/n+1e-12:
            q={}
            for S,x in p.items():
                for T,y in step[S]:
                    if T!=full:q[T]=q.get(T,0)+x*y
            p=q;t+=1
        gs=max(gs,t)
    aa=max(a[1<<v] for v in range(n));ss=max(sy[1<<v] for v in range(n));L=math.log(n)
    chk('gst_a <= (log n+1) ast_a',ga<=(L+1)*aa);chk('gst_a <= (log n-0.25) ast_a',ga<=(L-.25)*aa,ctl);upd(('gst_a/ast_a-log n max',n),ga/aa-L,l.strip(),gt);chk('gst_a >= log n-1',ga>=L-1);chk('gst_a >= log n+1',ga>=L+1,ctl)
    chk('gst_s <= (log n+1) ast_s',gs<=(L+1)*ss+1e-9);chk('gst_s <= (log n-0.5) ast_s',gs<=(L-.5)*ss,ctl);chk('(1-1/n)ast_a <= gst_a',(1-1/n)*aa<=ga)
    chk('ast_s <= max(2,4n/3-2)',ss<=max(2,4*n/3-2)+1e-9);upd(('ast_s max',n),ss,l.strip(),gt);upd(('gst_a min',n),ga,l.strip(),lt);upd(('gst_a max',n),ga,l.strip(),gt)
for t,s in((bad,''),(ctl,'control ')):
    for k,(x,y) in t.items():print(f'{s+k:52s} tested {x:7d} failures {y}')
for k in sorted(best):print(k,round(float(best[k][0]),5),best[k][1])
sys.exit(3 if any(y for k,(x,y) in bad.items() if not k.startswith('ast_s')) or any(y==0 for x,y in ctl.values()) else 0)
