"""the construction for large n (paper.md, Section 5), step by step: detector graph H, sizes of the sets, placement by switching, degree completion.
usage: construct.py dmax seed : for d=3..dmax, all three kinds, all n (nd even) in a range of 2q values"""
import sys,random
from collections import defaultdict
from check import P,formula,full
class Fail(Exception):pass
def H_red(d,s,t):
    comps=[]
    if d%2==0 or t%2==0:X,r=0,t
    else:X,r=1,t-2
    if d==3:
        L=[]
        if r%2:L.append(7);r-=3
        L+=[6]*(r//2)
    else:L=[5]*r
    c=s-sum(L);assert c%4==0,(d,s,t)
    if c<0:raise Fail       # n too small
    L+=[4]*(c//4)
    E=[];o=0
    for k in L:
        if k in(4,5):E+=[(o,o+j) for j in range(1,k)]
        if k==6:E+=[(o,o+1),(o,o+2),(o,o+3),(o+1,o+4),(o+1,o+5)]
        if k==7:E+=[(o,o+1),(o+1,o+2),(o,o+3),(o,o+4),(o+2,o+5),(o+2,o+6)]
        o+=k
    return E,X,[]
def H_det(d,s,t):
    e=(t-3*(s%2))//2;assert e>=0 and (s+e)%3==0 and (t-3*(s%2))%2==0;h=(s+e)//3;b=h-e
    if h<3*e+3:raise Fail
    E=[(i,h+i) for i in range(h)];m=2*h
    for i in range(h):
        if i%3==0 and i//3<e:E.append((i,(i+1)%h))
        else:E+=[(i,m),(m,(i+1)%h)];m+=1
    assert m==s;M=list(range(2*h,s));k=len(M)//2       # middle detectors paired with the one half a turn away; the last one stays single if their number is odd
    return E,0,[(M[i],M[i+k]) for i in range(k)]
def H_err(d,s,t):
    X=t%2;e=(t-5*X)//2;assert e>=0 and (s+e)%5==0 and not(X and d==3);h=2*(s+e)//5
    if h<8 or h<4*e+4:raise Fail
    B=[(i,(i+1)%h) for i in range(h)]+[(i,i+h//2) for i in range(h//2)]     # Moebius ladder
    dirc={(4*i,4*i+1) for i in range(e)};E=[];m=h
    for f in B:
        if f in dirc:E.append(f)
        else:E+=[(f[0],m),(m,f[1])];m+=1
    assert m==s;return E,X,[]
def place(s,E,g,sizes,pairs,rng):
    N=[{v} for v in range(s)]
    for u,v in E:N[u].add(v);N[v].add(u)
    forb=set()
    for A in N:forb|={(x,y) for x in A for y in A if x<y}
    for p in pairs:
        p=tuple(sorted(p));assert p not in forb;forb.add(p)
    slots=[v for v in range(s) for _ in range(g[v])];assert len(slots)==sum(sizes),(len(slots),sum(sizes));rng.shuffle(slots)
    A=[];o=0
    for k in sizes:A.append(slots[o:o+k]);o+=k
    own=[(i,j) for i,k in enumerate(sizes) for j in range(k)];cnt=defaultdict(int)
    prs=lambda i:[tuple(sorted((A[i][a],A[i][b]))) for a in range(len(A[i])) for b in range(a)]
    for i in range(len(A)):
        for p in prs(i):cnt[p]+=1
    bp=lambda p:p[0]==p[1] or p in forb or cnt[p]>1
    cost=lambda i:sum(bp(p) for p in prs(i))
    for rd in range(400):
        B=[(i,j) for i,j in own if any(bp(tuple(sorted((A[i][j],A[i][k])))) for k in range(len(A[i])) if k!=j)]
        if not B:return A
        for i,j in B:
            for _ in range(60):
                k,l=rng.choice(own)
                if k==i:continue
                old=cost(i)+cost(k)
                for q in prs(i)+prs(k):cnt[q]-=1
                A[i][j],A[k][l]=A[k][l],A[i][j]
                for q in prs(i)+prs(k):cnt[q]+=1
                if cost(i)+cost(k)<old:break
                if cost(i)+cost(k)==old and rng.random()<.3:break
                for q in prs(i)+prs(k):cnt[q]-=1
                A[i][j],A[k][l]=A[k][l],A[i][j]
                for q in prs(i)+prs(k):cnt[q]+=1
    raise Fail
def realize(deg):
    """Havel-Hakimi"""
    r=dict(deg);E=[]
    while r:
        v=max(r,key=r.get);k=r.pop(v)
        if k==0:break
        T=sorted(r,key=lambda w:-r[w])[:k]
        if len(T)<k or r[T[-1]]==0:raise Fail
        for w in T:r[w]-=1;E.append((v,w))
    return E
def build(k,d,n,rng):
    p,q=P[k](d);s=formula(k,d,n);t=q*s-p*n
    E,X,pairs={'RED':H_red,'DET':H_det,'ERR':H_err}[k](d,s,t);g=[d]*s
    for u,v in E+pairs:
        g[u]-=1;g[v]-=1
    if min(g)<0:raise Fail
    base={'RED':2,'DET':3,'ERR':3}[k];m=n-s-len(pairs)
    if m<X:raise Fail
    A=place(s,E,g,[base+1]*X+[base]*(m-X),pairs,rng)+[list(x) for x in pairs]
    G=list(E)+[(s+i,x) for i,a in enumerate(A) for x in a]+realize({s+i:d-len(a) for i,a in enumerate(A)})
    return s,G
if __name__=='__main__':
    rng=random.Random(int(sys.argv[2]));bad=0
    for d in range(3,int(sys.argv[1])+1):
        for k in ('RED','DET','ERR'):
            q=P[k](d)[1];lo={'RED':6*d*d+20*d,'DET':9*d*d+27*d+30,'ERR':9*d*d+25*d+30}[k];hi=lo+2*q;done=0;miss=[];sl=set()
            for n in range(lo,hi):
                if n*d%2:continue
                r=None
                for _ in range(12):
                    try:r=build(k,d,n,rng)
                    except Fail:continue
                    if full(k,d,n,r[0],r[1]):break
                    r=None
                if r:done+=1;sl.add(q*r[0]-P[k](d)[0]*n)
                else:miss.append(n)
            bad+=len(miss);print(k,'d',d,'n from',lo,'to',hi-1,'built and checked',done,'missed',miss,'| slacks met: min',min(sl),'max',max(sl),'number',len(sl),flush=True)
    print('missed in total',bad);sys.exit(bad>0)
