"""IFRA check (floating point; not part of the proofs) on all connected graphs with 3 to NMAX vertices and all starts, with R(t) = -log P(T>t):
R(t)/t does not decrease, for the asynchronous protocol (grid t=0.25,0.5,...,8) and the synchronous one (t=1,...,20);  gst <= n/(n-1) log n E T (asynchronous), +1 (synchronous).
Controls: R(t)/t^1.2 does not decrease;  factor 0.65 (synchronous: also without +1).   usage: ifra.py FILE NMAX     Exit status 3 on a failure or an undetected control."""
import sys,math
c={}
def chk(k,v):b=c.setdefault(k,[0,0]);b[0]+=1;b[1]+=not v
for l in open(sys.argv[1]):
    l=l.strip();n=ord(l[0])-63
    if n>int(sys.argv[2]):continue
    bits=[(ord(x)-63)>>i&1 for x in l[1:] for i in range(5,-1,-1)];nb=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]:nb[i]|=1<<j;nb[j]|=1<<i
            k+=1
    pc=lambda x:bin(x).count('1');d=[pc(x) for x in nb];full=(1<<n)-1;ra={};st={}
    for S in range(1,full):
        B=[v for v in range(n) if not S>>v&1 and nb[v]&S];ra[S]=[(S|1<<v,sum(1/d[u]+1/d[v] for u in range(n) if (S&nb[v])>>u&1)) for v in B]
        sub=[sum(1<<B[i] for i in range(len(B)) if m>>i&1) for m in range(1<<len(B))];f=[]
        for X in sub:
            o=full^S^X;q=1.
            for x in range(n):q*=1-pc(nb[x]&(o if S>>x&1 else S if o>>x&1 else 0))/d[x]
            f.append(q)
        for i in range(len(B)):
            for m in range(len(f)):
                if m>>i&1:f[m]-=f[m^(1<<i)]
        st[S]=[(S|sub[m],f[m]) for m in range(len(sub)) if f[m]>1e-15]
    L=max(sum(r for _,r in x) for x in ra.values());ua={S:[(T,r/L) for T,r in x]+[(S,1-sum(r for _,r in x)/L)] for S,x in ra.items()}
    def tails(P,s,eps):
        p={s:1.};z=[1.]
        while z[-1]>eps:
            q={}
            for S,x in p.items():
                for T,y in P[S]:
                    if T!=full:q[T]=q.get(T,0)+x*y
            p=q;z.append(sum(p.values()))
        return z
    for v in range(n):
        z=tails(ua,1<<v,1e-15)
        def P(t):
            w=math.exp(-L*t);a=0
            for k,x in enumerate(z):a+=w*x;w*=L*t/(k+1)
            return a
        R=[(t/4,-math.log(P(t/4))) for t in range(1,33)];lo,hi=0,60
        for _ in range(45):
            m=(lo+hi)/2
            if P(m)>1/n:lo=m
            else:hi=m
        mu=sum(z)/L;y=tails(st,1<<v,1e-15);Q=[(t,-math.log(x)) for t,x in enumerate(y) if 1<=t<=20 and 1e-12<x];g=next(t for t,x in enumerate(y) if x<=1/n+1e-12);b=n/(n-1)*math.log(n)
        for name,r in(('async',R),('sync',Q)):
            for (s,x),(t,w) in zip(r,r[1:]):chk(name+' R(t)/t',w/t>=x/s-1e-9);chk('control '+name+' R(t)/t^1.2',w/t**1.2>=x/s**1.2-1e-9)
        chk('async gst bound',hi<=b*mu+1e-9);chk('control async gst bound, factor 0.65',hi<=.65*b*mu);chk('sync gst bound',g<=b*sum(y)+1+1e-9);chk('control sync gst bound, factor 0.65',g<=.65*b*sum(y))
for k,(x,y) in c.items():print(f'{k:40s} tested {x:7d} failures {y}')
sys.exit(3 if any((y>0)!=k.startswith('control') for k,(x,y) in c.items()) else 0)
