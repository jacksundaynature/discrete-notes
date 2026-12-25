"""Pairs aimed at the rare cases of the proof, random larger codes, and controls."""
import sys,random,collections,itertools
from codes import *;from join import step,lists;from gen import *
rng=random.Random(11);hits=collections.Counter();bad=[0];tot=[0]
def run(k,A,S,B,T,d):
    N=union(A,B);U=S|T<<len(A);K1=(1<<len(A))-1;K2=((1<<len(B))-1)<<len(A)
    lab,M=step(k,N,U,K1,K2,d);hits['d%d '%d+lab]+=1;tot[0]+=1
    if not(valid(k,M,U) and len(comps(M))==1 and all(pc(x)==d for x in M)):
        bad[0]+=1
        if bad[0]<6:print('BAD',lab,d,A,S,B,T)
    return lab
def shrink(k,N,rng,stop=0.0):
    """a code of N: start with all vertices, delete in random order while it stays a code"""
    n=len(N);S=(1<<n)-1
    if not valid(k,N,S):return None
    o=list(range(n));rng.shuffle(o)
    for v in o:
        if rng.random()>=stop and valid(k,N,S&~(1<<v)):S&=~(1<<v)
    return S
def tree(sizes,rng):
    """cubic graph: a centre w joined by bridges to three pieces (random cubic graphs with one subdivided edge)"""
    N=[0];
    for m in sizes:
        P=connreg(m,3,rng);u=rng.randrange(m);v=rng.choice(list(bits(P[u])));P=change(P,[(u,v)],[])+[0]
        P[u]|=1<<m;P[v]|=1<<m;P[m]=1<<u|1<<v
        o=len(N);N=union(N,P);N[0]|=1<<(o+m);N[o+m]|=1
    return N
# 1. random larger codes, including cubic graphs with bridges
def pool(k,d,count):
    r=[];t=0
    while len(r)<count and t<60*count:
        t+=1
        if d==3 and t%3==0:N=tree([rng.choice((4,6)) for _ in range(3)],rng) if t%2 else bridged(rng.choice((4,6,8)),rng.choice((4,6,8)),3,rng)
        else:
            n=rng.choice([m for m in range(d+4,d+13) if m*d%2==0]);N=connreg(n,d,rng)
        S=shrink(k,N,rng,rng.choice((0,0,.3,.6,1)))
        if S is not None:r.append((N,S))
    return r
for d in(3,4,5,6):
    for k in KINDS:
        L=pool(k,d,60 if d<5 else 30)
        for _ in range(1500 if L else 0):
            (A,S),(B,T)=rng.choice(L),rng.choice(L);run(k,A,S,B,T,d)
print('random larger codes: pairs',tot[0],'bad',bad[0],flush=True)
# 2. ID: K2 with an independent set of detectors; K1 of the special types
def incidence(s,sets,d,rng):
    """detectors 0..s-1 independent, one non-detector for each set, random graph among the non-detectors"""
    n=s+len(sets);need=[d-len(A) for A in sets]
    for _ in range(500):
        st=[i for i,x in enumerate(need) for _ in range(x)];rng.shuffle(st)
        E={(min(a,b),max(a,b)) for a,b in zip(st[::2],st[1::2]) if a!=b}
        if len(E)*2==len(st):
            N=[0]*n
            for i,A in enumerate(sets):
                for u in A:N[u]|=1<<(s+i);N[s+i]|=1<<u
            for a,b in E:N[s+a]|=1<<(s+b);N[s+b]|=1<<(s+a)
            if len(comps(N))==1:return N
IND=[];
for _ in range(400):
    N=connreg(rng.choice((8,10,12,14)),3,rng);S=0
    o=list(range(len(N)));rng.shuffle(o)
    for v in o:
        if not N[v]&S:S|=1<<v
    if valid('ID',N,S) :IND.append((N,S))
cube=[sum(1<<(v^b) for b in(1,2,4)) for v in range(8)];IND+=[(cube,sum(1<<v for v in range(8) if pc(v)%2==0))]*3
hea=[0]*14
for i in range(7):
    for j in(0,1,3):hea[i]|=1<<(7+(i+j)%7);hea[7+(i+j)%7]|=1<<i
IND+=[(hea,127)]*3+[(incidence(4,list(itertools.combinations(range(4),2)),3,rng),15)]*3
SP=[]
while len(SP)<150:                                           # all cross edges bridges, or all traces outside S of size one
    N=rng.choice((lambda:bridged(rng.choice((4,6,8)),rng.choice((4,6,8)),3,rng),lambda:connreg(rng.choice((8,10,12)),3,rng)))()
    n=len(N);S=(1<<n)-1;o=list(range(n));rng.shuffle(o)
    for v in o:
        U=S&~(1<<v)
        if valid('ID',N,U) and all(pc(N[w]&U)==1 for w in bits(((1<<n)-1)&~U)):S=U
    if valid('ID',N,S):SP.append((N,S))
# conflict N[q]=N[u]-v : piece q,u,t,.. with triangle q,u,t
for (A,S) in SP:
    for (B,T) in rng.choices(IND,k=40)+IND[-9:]:run('ID',A,S,B,T,3);run('LD',A,S,B,T,3)
print('ID special pairs: independent codes',len(IND),'pairs so far',tot[0],'bad',bad[0],flush=True)
# 2b. ID: the cases A2 with N[q]=N[u]-v, B3 and B4
def degs(need,rng):
    """random simple graph with the given degrees"""
    n=len(need)
    while True:
        st=[i for i,x in enumerate(need) for _ in range(x)];rng.shuffle(st);E=[list(x) for x in zip(st[::2],st[1::2])]
        for _ in range(3000):
            c=collections.Counter(tuple(sorted(e)) for e in E);b=[i for i,e in enumerate(E) if e[0]==e[1] or c[tuple(sorted(e))]>1]
            if not b:break
            i=b[0];j=rng.randrange(len(E))
            if i!=j:E[i][1],E[j][1]=E[j][1],E[i][1]
        else:continue
        N=[0]*n
        for a,b in E:N[a]|=1<<b;N[b]|=1<<a
        return N
def ones(d,rng):
    """every vertex outside S has a trace of size one"""
    while True:
        m=rng.choice([x for x in range(d,d+4) if x*(d-1)%2==0]);s=rng.choice([x for x in range(m,m+6) if (x*d-m)%2==0 and x>d])
        A=degs([d-1]*m+[d]*(s-m),rng);R=degs([d-1]*m,rng);N=union(A,R)
        for i in range(m):N[i]|=1<<(s+i);N[s+i]|=1<<i
        if valid('ID',N,(1<<s)-1) and len(comps(N))==1:return N,(1<<s)-1
def triangle(rng):
    """cubic; a centre w outside S joined by bridges to three pieces of detectors; in the first piece the neighbour q of w lies in a triangle"""
    while True:
        N=[0]
        for i in range(3):
            while True:
                A=degs([2]+[3]*rng.choice((6,8)),rng);x,y=bits(A[0])
                if len(comps(A))==1 and (i or A[x]>>y&1):break
            o=len(N);N=union(N,A);N[0]|=1<<o;N[o]|=1
        S=((1<<len(N))-1)&~1
        if valid('ID',N,S):return N,S
IND4=[]
while len(IND4)<30:                                          # d=4: independent detectors; traces of all sizes, or all of size 4
    s=rng.choice((5,6,7));c=[4]*s;sets=set()
    while sum(c):
        F=[u for u in range(s) if c[u]];t=rng.choice((2,3,4)) if len(IND4)%2 else 4
        if len(F)<t or len(sets)>40:break
        A=tuple(sorted(rng.sample(F,t)))
        if A in sets:break
        sets.add(A)
        for u in A:c[u]-=1
    if sum(c) or sum(4-len(A) for A in sets)%2:continue
    N=incidence(s,sorted(sets),4,rng)
    if N and valid('ID',N,(1<<s)-1):IND4.append((N,(1<<s)-1))
for d,I in((3,IND),(4,IND4)):
    for _ in range(60):
        A,S=ones(d,rng)
        for B,T in I:run('ID',A,S,B,T,d);run('LD',A,S,B,T,d)
for _ in range(60):
    A,S=triangle(rng)
    for B,T in IND:run('ID',A,S,B,T,3);run('ID',B,T,A,S,3)
# 3. DET:LD: K2 = matched detectors with traces >=3; K1 = all traces outside S of size two / bridges at a centre
def matched(d,rng):
    while True:
        h=rng.choice((3,4,5,6));s=2*h;c=[d-1]*s;sets=[]
        while sum(c):
            free=[u for u in range(s) if c[u]];t=rng.choice(range(3,d+1))
            if len(free)<t:break
            free.sort(key=lambda u:(-c[u],rng.random()));A=tuple(sorted(free[:t]));sets.append(A)
            for u in A:c[u]-=1
        if sum(c) or sum(d-len(A) for A in sets)%2:continue
        N=incidence(s,sets,d,rng)
        if N is None:continue
        o=list(range(s));rng.shuffle(o)
        for i in range(0,s,2):N[o[i]]|=1<<o[i+1];N[o[i+1]]|=1<<o[i]
        S=(1<<s)-1
        if valid('DET:LD',N,S) and len(comps(N))==1:return N,S
def twos(d,full,rng):
    """detectors: degree d-1 inside S and one non-detector with trace of size 2 (full=False), or some of degree d"""
    while True:
        m=rng.choice([x for x in range(d-1,d+5) if x*(d-2)%2==0]);s=2*m;f=rng.choice((2,4)) if full else 0
        t=s+f;need=[d-1]*s+[d]*f
        if sum(need)%2:continue
        st=[u for u in range(t) for _ in range(need[u])];rng.shuffle(st)
        E=[list(x) for x in zip(st[::2],st[1::2])]
        for _ in range(3000):
            c=collections.Counter(tuple(sorted(e)) for e in E);b=[i for i,e in enumerate(E) if e[0]==e[1] or c[tuple(sorted(e))]>1]
            if not b:break
            i=b[0];j=rng.randrange(len(E))
            if i!=j:E[i][1],E[j][1]=E[j][1],E[i][1]
        else:continue
        o=list(range(s));rng.shuffle(o)

        N=[0]*(t+m)
        def add(a,b):N[a]|=1<<b;N[b]|=1<<a
        for a,b in E:add(a,b)
        for i in range(m):add(o[2*i],t+i);add(o[2*i+1],t+i)
        if d==3:
            q=list(range(m));rng.shuffle(q)
            for i in range(0,m,2):add(t+q[i],t+q[i+1])
        else:
            R=randreg(m,d-2,rng)
            for i in range(m):N[t+i]|=R[i]<<t
        S=(1<<t)-1
        if valid('DET:LD',N,S) and len(comps(N))==1:return N,S
single=[]
for d in(3,4,5,6):
    M=[matched(d,rng) for _ in range(12)];W=[twos(d,i%2,rng) for i in range(24)]
    for A,S in W:
        for B,T in M:
            lab=run('DET:LD',A,S,B,T,d)
            if d==3 and lab.endswith('repairs 2') and len(single)<40:single.append((A,S,B,T))
C=[]
while len(C)<40:
    N=tree([rng.choice((6,8)) for _ in range(3)],rng);S=((1<<len(N))-1)&~1
    for v in rng.sample(range(1,len(N)),len(N)-1):
        U=S&~(1<<v)
        if valid('DET:LD',N,U) and all(pc(N[w]&U)==2 for w in bits(((1<<len(N))-1)&~U&~1)) and pc(N[0]&U)==3:S=U
    if valid('DET:LD',N,S):C.append((N,S))
M3=[matched(3,rng) for _ in range(12)]
for A,S in C:
    for B,T in M3:run('DET:LD',A,S,B,T,3)
    for k in KINDS:
        if valid(k,A,S):
            for B,T in rng.sample(C,8):
                if valid(k,B,T):run(k,A,S,B,T,3)
print('all pairs',tot[0],'bad',bad[0])
for k,v in sorted(hits.items()):print('  ',k,v)
# 4. in the last case for d=3 no exchange of one edge of K1 with one edge of K2 keeps the code
works=0;noT=0
for A,S,B,T in single:
    if any(pc(A[v]&S)!=2 for v in bits(S)):continue
    N=union(A,B);U=S|T<<len(A);noT+=1;h=len(A)
    E1=[(u,v) for u in range(h) for v in bits(N[u]) if u<v];E2=[(u,v) for u in range(h,len(N)) for v in bits(N[u]) if u<v]
    works+=any(valid('DET:LD',change(N,[(u,v),(x,y)],z),U) for u,v in E1 for x,y in E2 for z in([(u,x),(v,y)],[(u,y),(v,x)]))
print('pairs with all H-degrees 2 in K1:',noT,'; pairs where one exchange is enough:',works)
# 5. control: exchange the first cross edges without the rules of the proof
for k in('ID','LD','DET:IC','DET:LD'):
    L=pool(k,3,60);b=c=0
    for _ in range(1500):
        (A,S),(B,T)=rng.choice(L),rng.choice(L);N=union(A,B);U=S|T<<len(A);h=(1<<len(A))-1
        X=lists(N,U,h)[1];Y=lists(N,U,((1<<len(N))-1)&~h)[1]
        if X and Y:c+=1;(p,q),(x,y)=rng.choice(X),rng.choice(Y);b+=not valid(k,change(N,[(p,q),(x,y)],[(p,y),(x,q)]),U)
    print('control',k,'pairs',c,'codes destroyed',b)
need=['ID A1','ID A2','ID A2q','ID B','ID Bw','ID B1','ID B2','ID B3','ID B4','LD A1','LD A2','LD B','LD Bw','DET:IC A1','DET:IC B','DET:LD A1','DET:LD A2','DET:LD A3 repairs 1','DET:LD A3 repairs 2','DET:LD B']+[k+c for k in('RED:IC','ERR:IC','RED:LD','ERR:LD') for c in(' A',' B')]
miss=[x for x in need if not any(h[3:]==x for h in hits)]
print('cases of the proof without a test:',miss)
sys.exit(bool(bad[0] or miss or works or not noT))
