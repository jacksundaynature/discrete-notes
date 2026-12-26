"""DET:LD, d-regular, n vertices, s=F(d,n) detectors: the construction from equitable partial triple systems, for every admissible n with F(d,n)>=2d-1, s<=S.
The traces are checked with the definition, the edges outside S with the inequalities of Erdos and Gallai (graphs.py builds whole graphs).
Exit status 1 if a case fails, except d=4, n=13, where the construction does not apply (small.cpp finds a graph)."""
import random,sys,itertools
def F(d,n):
    s=-(-3*n//(d+2));e=(d+2)*s-3*n
    return s+1 if s%2 and e in(0,1) else s
def D(s):return s*((s-1)//2)//3-(s%6==5)
class P:                                      # partial triple system: third[x][y]
    def __init__(p,s):p.s=s;p.t=[dict() for _ in range(s)];p.T=set()
    def add(p,a,b,c):
        p.T.add(frozenset((a,b,c)))
        for x,y,z in((a,b,c),(b,c,a),(c,a,b)):p.t[x][y]=z;p.t[x][z]=y
    def rem(p,a,b,c):
        p.T.remove(frozenset((a,b,c)))
        for x,y,z in((a,b,c),(b,c,a),(c,a,b)):del p.t[x][y];del p.t[x][z]
    def deg(p,x):return len(p.t[x])//2
def climb(s,N,R):                             # Stinson's hill climbing, N<=D(s)
    p=P(s);V=range(s);live=list(V);k=0
    while len(p.T)<N:
        k+=1
        if k>400*s*s:p=P(s);k=0
        x=R.randrange(s)
        if len(p.t[x])>s-3:continue
        f=[y for y in V if y!=x and y not in p.t[x]];y,z=R.sample(f,2)
        if z in p.t[y]:p.rem(y,z,p.t[y][z])
        p.add(x,y,z)
    return p
def equal(p):                                 # the exchange lemma
    while 1:
        r=[p.deg(x) for x in range(p.s)];x=max(range(p.s),key=r.__getitem__);y=min(range(p.s),key=r.__getitem__)
        if r[x]-r[y]<2:return p
        mx={a:b for a,b in p.t[x].items() if a!=y and b!=y};my={a:b for a,b in p.t[y].items() if a!=x and b!=x}
        for a in mx:                          # path that starts and ends with edges of x
            if a in my:continue
            path=[a];m=mx
            while path[-1] in m:path.append(m[path[-1]]);m=my if m is mx else mx
            if len(path)%2==0:break
        else:raise AssertionError('no path')
        ex=[(path[i],path[i+1]) for i in range(len(path)-1)]
        for i,(a,b) in enumerate(ex):p.rem(x if i%2==0 else y,a,b)
        for i,(a,b) in enumerate(ex):
            assert b not in p.t[a];p.add(y if i%2==0 else x,a,b)
cache={}
def pts(s,N):
    assert 0<=N<=D(s),(s,N,D(s))
    if (s,N) not in cache:cache[s,N]=[tuple(t) for t in equal(climb(s,N,random.Random(1000*s+N))).T]
    return cache[s,N]
def H(s):
    h=[set() for _ in range(s)]
    E=[(0,1),(1,2),(2,3),(3,4)]+[(i,i+1) for i in range(5,s,2)] if s%2 else [(i,i+1) for i in range(0,s,2)]
    for a,b in E:h[a].add(b);h[b].add(a)
    return h
def traces(d,n):
    s=F(d,n);e=(d+2)*s-3*n;R=random.Random(n);V=range(s)
    if s%2==0:B=[set(t) for t in pts(s,n-s)];sp=[];lab=None
    elif s==2*d-1 and e==4:                    # s=5 mod 6: N=D(s)-1 triples, seven points of degree d-2
        T=pts(s,n-s-1);c={}
        cov={frozenset(q) for t in T for q in itertools.combinations(t,2)}
        for a,b in itertools.combinations(V,2):
            if frozenset((a,b)) not in cov:c.setdefault(a,[]).append(b);c.setdefault(b,[]).append(a)
        assert len(c)==7 and all(len(x)==2 for x in c.values())
        for q in itertools.permutations(c,7):  # path 0-2-4, edge 1-3, A={0,4,x,y} contains no triple
            z,o,t,h,f,x,y=q
            if t in c[z] and t in c[f] and h in c[o] and not any(set(w)<={z,f,x,y} for w in T):break
        else:raise AssertionError('leave')
        m=dict(zip((z,o,t,h,f),range(5)));rest=iter(range(5,s))
        for v in V:
            if v not in m:m[v]=next(rest)
        return s,[{m[v] for v in w} for w in T]+[{m[v] for v in(z,f,x,y)}]
    else:
        X=e-2;T=list(pts(s,n-s-1+2));r=[0]*s
        for t in T:
            for v in t:r[v]+=1
        big=[v for v in V if r[v]==d] if X==0 else [None];assert len(big)==1
        for t2 in T:
            if big[0] is None or big[0] in t2:
                t1=next((t for t in T if not set(t)&set(t2)),None)
                if t1:break
        else:raise AssertionError('two disjoint triples')
        T.remove(t1);T.remove(t2);z=big[0] if big[0] is not None else t2[0];o,h=[v for v in t2 if v!=z]
        m=dict(zip((t1[0],o,t1[1],h,t1[2]),range(5)));rest=iter(range(5,s))
        for v in V:
            if v not in m:m[v]=next(rest)
        B=[{m[v] for v in t} for t in T];sp=[{0,4}]
    h=H(s);need=[d-len(h[v]) for v in V]
    for b in B+sp:
        for v in b:need[v]-=1
    assert min(need)>=0 and sum(need)==e-2*(s%2),(d,n,need)
    W=[v for v in V for _ in range(need[v])]
    for _ in range(400):                       # add the missing incidences to different triples
        C=[set(b) for b in B];four=[];ok=1;order=list(range(len(C)));R.shuffle(order);used=set()
        for w in W:
            for i in order:
                if i not in used and w not in C[i] and all(len((C[i]|{w})&a)<=2 for a in four):
                    used.add(i);C[i].add(w);four.append(C[i]);break
            else:ok=0;break
        if ok:return s,C+sp
    return s,None
def okcode(B,S,n):                             # definition of DET:LD, B[v]=N(v)&S
    T=[B[v]|{v} if v in S else B[v] for v in range(n)]
    if min(map(len,T))<2:return False
    for u in range(n):
        for v in range(u):
            a,b=B[u],B[v]
            if u in S and v in S:g=a!=b
            elif u not in S and v not in S:g=len(a-b)>=2 or len(b-a)>=2
            else:
                if v in S:a,b=b,a              # a detector, b not
                g=len(b-a)>=2 or not a<=b
            if not g:return False
    return True
def eg(r):
    r=sorted(r,reverse=True)
    if sum(r)%2 or r[-1]<0:return False
    return all(sum(r[:k])<=k*(k-1)+sum(min(x,k) for x in r[k:]) for k in range(1,len(r)+1))
def check(d,n):
    try:s,A=traces(d,n)
    except AssertionError as x:return F(d,n),str(x)
    if A is None:return s,'greedy'
    h=H(s);B=h+A;assert len(B)==n
    cnt=[len(x) for x in h]
    for a in A:
        for v in a:cnt[v]+=1
    if cnt!=[d]*s:return s,'degree'
    if not eg([d-len(a) for a in A]):return s,'edges'
    return s,'ok' if okcode(B,set(range(s)),n) else 'code'
def control(d,n):                             # two triples exchange elements: sizes and degrees stay, one pair is repeated
    s,A=traces(d,n);A=[set(a) for a in A];T=[a for a in A if len(a)==3]
    for a in T:
        for x,y in itertools.permutations(a,2):
            for b in T:
                if b is not a and x in b and y not in b:
                    for z in b-a:
                        a.remove(y);a.add(z);b.remove(z);b.add(y);r=okcode(H(s)+A,set(range(s)),n)
                        if r is False and len({len(q) for q in A}-{2,3,4})==0:return True
                        a.remove(z);a.add(y);b.remove(y);b.add(z)
    return False
if __name__=='__main__':
    fail=0
    d0,d1,S=map(int,sys.argv[1:4])
    for d in range(d0,d1+1):
        L=2*(d-1)*(d+2)//3;n=L+1;tot=0;bad=[]
        while F(d,n)<=max(S,2*d+3):
            if n*d%2==0:
                s,m=check(d,n);tot+=1;assert s>=2*d-1
                if m!='ok':bad.append((n,s,(d+2)*s-3*n,m))
            n+=1
        rejected=control(d,L+20+(L+20)*d%2)
        print('d',d,'n',L+1,'-',n-1,'s',2*d-1,'-',max(S,2*d+3),'cases',tot,'bad',bad[:12],len(bad),'control rejected',rejected,flush=True)
        fail|=[b[:2] for b in bad]!=([(13,7)] if d==4 else []) or not rejected
    sys.exit(fail)
