"""Check of the charging in the proof of Theorem 5 on whole graphs (floating point, tolerance 1e-9): for a start s all reachable sets and ALL steps of positive probability are used, not only sampled courses.
usage: degree6_charge.py file FILE NMIN NMAX | random SEED GRAPHS NMAX DMIN DMAX | tight H   (H = degree of the two hubs) | limit H   (H = degree of the vertex u)
Claims (maximum degree <= 6): D>1 if |B|>=2; a set C with loss L>0 has |B|=1, one informed neighbour u of the vertex v, d(u)=h>=3; if X->C then |B(X)|>=2, type T1 or T2, and gain(X)>L;
or X is a single set Y with h-1 informed neighbours of u, every W->Y has |B(W)|>=2, type T1 or T3, and gain(W)>L.  W(s)=largest signed sum of a course <= (d(s)-2)/3."""
import random,sys
e=1e-9;c={};typ={};mr={};top={}
def chk(k,v,ctl=False):b=c.setdefault(('control ' if ctl else '')+k,[0,0]);b[0]+=1;b[1]+=not v
def fromfile(f,a,b):
    for l in open(f):
        l=l.strip();n=ord(l[0])-63
        if a<=n<=b:
            bits=[(ord(x)-63)>>i&1 for x in l[1:] for i in range(5,-1,-1)];nb=[set() for _ in range(n)];z=0
            for j in range(1,n):
                for i in range(j):
                    if bits[z]:nb[i].add(j);nb[j].add(i)
                    z+=1
            for s in range(n):yield nb,s
def rnd(seed,G,NM,D0,D1):
    random.seed(seed);made=0
    while made<G:
        nb=[];last=None;n=random.randint(7,NM)
        while len(nb)<n:
            s=min(n-len(nb),random.choice((1,1,2,3,4,5,6)));z=random.choice((0,.4,.8,1));o=len(nb);nb.extend(set() for _ in range(s))
            for i in range(1,s):
                j=o+random.randrange(i);nb[o+i].add(j);nb[j].add(o+i)
                for t in range(o,o+i):
                    if random.random()<z:nb[o+i].add(t);nb[t].add(o+i)
            V=list(range(o,o+s))
            if last:u=random.choice(last);v=V[0] if random.random()<.5 else random.choice(V);nb[u].add(v);nb[v].add(u)
            last=V
        if D0<=max(map(len,nb))<=D1:made+=1;yield nb,random.randrange(n)
def tight(H):                                   # two hubs 0,1 of degree H with H-1 common neighbours; a,b of degree 3 joined to a hub each, to each other and to w; path w-w1-w2
    a=H+1;E=[(h,x) for h in (0,1) for x in range(2,a)]+[(0,a),(1,a+1),(a,a+1),(a,a+2),(a+1,a+2),(a+2,a+3),(a+3,a+4)];nb=[set() for _ in range(H+6)]
    for a,b in E:nb[a].add(b);nb[b].add(a)
    for s in range(H+6):yield nb,s
def limit(H):                                   # complete graph 0..H-2, vertex u=0 has degree H: also joined to a leaf H-1 and to v=H, v has H-3 leaves
    E=[(i,j) for j in range(H-1) for i in range(j)]+[(0,H-1),(0,H)]+[(H,H+1+i) for i in range(H-3)];n=2*H-2;nb=[set() for _ in range(n)]
    for a,b in E:nb[a].add(b);nb[b].add(a)
    for s in range(n):yield nb,s
a=sys.argv
src=fromfile(a[2],int(a[3]),int(a[4])) if a[1]=='file' else rnd(*map(int,a[2:7])) if a[1]=='random' else tight(int(a[2])) if a[1]=='tight' else limit(int(a[2]));cnt=0;MXs=set()
for nb,s in src:
    n=len(nb);d=[len(x) for x in nb];A=[sum(1<<x for x in y) for y in nb];pc=lambda x:bin(x).count('1');full=(1<<n)-1;info={};MX=max(d);MXs.add(MX);cnt+=1
    def get(S):
        B=[v for v in range(n) if not S>>v&1 and A[v]&S];bm=sum(1<<v for v in B);k=len(B)
        def none(Y):
            q=1.
            for v in range(n):
                if Y>>v&1:q*=1-pc(A[v]&S)/d[v]
                elif S>>v&1 and A[v]&Y:q*=1-pc(A[v]&Y)/d[v]
            return q
        D=sum(1-none(1<<v) for v in B)+sum(1-none(A[w]&bm) for w in range(n) if not (S|bm)>>w&1)/3;p=1-none(bm)
        f=[none(bm&~sum(1<<B[i] for i in range(k) if m>>i&1)) for m in range(1<<k)]
        for i in range(k):
            for m in range(1<<k):
                if m>>i&1:f[m]-=f[m^(1<<i)]
        info[S]=((D-1)/p,B,[S|sum(1<<B[i] for i in range(k) if m>>i&1) for m in range(1,1<<k) if f[m]>1e-12]);chk('|B|>=2 has D>1',k<2 or D>1+e);chk('|B|>=2 has D>1.3',k<2 or D>1.3,1)
        return info[S]
    st=[1<<s];get(1<<s);pre={}
    while st:
        X=st.pop()
        for Y in info[X][2]:
            if Y==full:continue
            pre.setdefault(Y,[]).append(X)
            if Y not in info:get(Y);st.append(Y)
    V={full:0.}
    for X in sorted(info,reverse=True):V[X]=-info[X][0]+max(V[Y] for Y in info[X][2])
    x=V[1<<s]-(d[s]-2)/3;path=MX<=2 and d[s]==1 and sum(d)==2*n-2;chk('W <= (d(s)-2)/3, equality only for path ends',x<=e if path else x<-e)
    if not path:top[MX]=max(top.get(MX,-9),x)
    def ty(X,u,v,H):
        g,B,_=info[X];Rm=full&~X&~sum(1<<b for b in B);o=lambda z:all(not A[b]&Rm for b in B if b!=z)
        if u in B and pc(A[u]&Rm)==1 and o(u):return 'T1'
        if v in B and X>>u&1 and o(v) and not any(A[v]>>b&1 for b in B):return 'T2'
        if Rm>>u&1 and all(A[b]&Rm in (0,1<<u) for b in B) and sum(A[u]>>b&1 for b in B)==d[u]-1:return 'T3'
        return 'none'
    for S,(g,B,_) in info.items():
        if -g<=e:continue
        L=-g;chk('loss only if |B|=1',len(B)==1)
        if len(B)!=1:continue
        v=B[0];I=[u for u in range(n) if (A[v]&S)>>u&1];chk('loss only for one informed neighbour, of degree >= 3',len(I)==1 and d[I[0]]>=3);u=I[0];h=d[u]
        chk('loss <= (h-2)/6 for h <= 6',h>6 or L<=(h-2)/6+e);chk('loss set is not the start',S!=1<<s)
        for X in pre.get(S,()):
            if len(info[X][1])>=2:Z=[(X,('T1','T2'))]
            else:chk('Y: boundary u, h-1>=2 informed neighbours, no loss',info[X][1]==[u] and pc(A[u]&X)==h-1 and info[X][0]>=-e);Z=[(Q,('T1','T3')) for Q in pre.get(X,())];chk('Y is not the start',bool(Z))
            for Q,al in Z:
                t=ty(Q,u,v,S);chk('set before has |B|>=2',len(info[Q][1])>=2);chk('type as in the proof',t in al);r=info[Q][0]/L;chk('gain > loss',r>1+e);chk('gain > 3 loss',r>3,1);typ[t]=typ.get(t,0)+1;mr[MX]=min(mr.get(MX,99),r)
for k,(p,q) in sorted(c.items()):print(f'{k:58s} tested {p:8d} failures {q}')
print('starts',cnt,'types',dict(sorted(typ.items())),'smallest gain/loss by maximum degree',{k:round(x,4) for k,x in sorted(mr.items())});print('largest W - bound without path ends',{k:round(x,4) for k,x in sorted(top.items())})
sys.exit(3 if any(q>0 for k,(p,q) in c.items() if not k.startswith('control')) else 0)
