"""Checks for the constant factor approximation of Nash welfare in symmetric AFGs. u = (n+1)*friends - (size-1)."""
import itertools,math,random,sys
from check import repair
def graphs(n):
    """one graph from each isomorphism class without isolated vertices (orbits of edge sets under all permutations)"""
    E=list(itertools.combinations(range(n),2)); I={e:i for i,e in enumerate(E)}; seen=bytearray(1<<len(E))
    perms=[[1<<I[tuple(sorted((p[a],p[b])))] for a,b in E] for p in itertools.permutations(range(n))]
    for m in range(1<<len(E)):
        if seen[m]: continue
        on=[i for i in range(len(E)) if m>>i&1]
        for p in perms: seen[sum([p[i] for i in on])]=1
        adj=[set() for _ in range(n)]
        for i in on: a,b=E[i]; adj[a].add(b); adj[b].add(a)
        if all(adj): yield adj
def setparts(n):
    def rec(i,m,p):
        if i==n: yield tuple(p); return
        for l in range(m+1): p[i]=l; yield from rec(i+1,max(m,l+1),p)
    yield from rec(0,0,[0]*n)
def utils(n,adj,p):
    return [(n+1)*sum(p[w]==p[v] for w in adj[v])-p.count(p[v])+1 for v in range(n)]
def space(n):
    """5-wise independent bits: x_v = c + <p,a_v> + <q,a_v^3> over GF(2^m), a_v distinct non-zero"""
    poly={1:3,2:7,3:11,4:19,5:37,6:67,7:131,8:285}; m=1
    while 2**m-1<n: m+=1
    def mul(a,b):
        r=0
        while b:
            if b&1: r^=a
            a<<=1; b>>=1
            if a>>m&1: a^=poly[m]
        return r
    A=[(a,mul(a,mul(a,a))) for a in range(1,n+1)]; par=lambda z:bin(z).count('1')&1
    for c in (0,1):
        for p in range(2**m):
            for q in range(2**m): yield [c^par(p&a)^par(q&b) for a,b in A]
if __name__=='__main__':
    # 5-wise independence
    for n in (5,7,12):
        S=list(space(n))
        for T in itertools.combinations(range(n),5):
            cnt={}
            for x in S: k=tuple(x[i] for i in T); cnt[k]=cnt.get(k,0)+1
            assert len(cnt)==32 and len(set(cnt.values()))==1
    print('sample space: any 5 bits are independent for n = 5, 7, 12')
    for n in range(2,8):
        parts=list(setparts(n)); S=list(space(n)); worst=wavg=0; num=0; mind=9; mm=9
        for adj in graphs(n):
            num+=1; best=0; feas=[]
            for p in parts:
                if all(any(p[w]==p[v] for w in adj[v]) for v in range(n)):
                    feas.append(p); u=utils(n,adj,p); assert min(u)>0; best=max(best,math.prod(u))
            tied=[[all(p[v]==p[w] for p in feas) for w in range(n)] for v in range(n)]; s=max(map(sum,tied))
            for v in range(n): assert sum(len(adj[w])>1 for w in range(n) if tied[v][w])<=3
            diff=[[0]*n for _ in range(n)]; alg=math.prod(utils(n,adj,(0,)*n)); lg=0; mu=0
            for x in S:
                y,_=repair(n,adj,x); f=[sum(y[w]==y[v] for w in adj[v]) for v in range(n)]
                assert all(f[v]>=max(1,sum(x[w]==x[v] for w in adj[v])) for v in range(n))
                pr=math.prod(utils(n,adj,y)); alg=max(alg,pr); lg+=math.log(best/pr)/n; mu+=min(sum(y),n-sum(y))
                for v in range(n):
                    for w in range(n): diff[v][w]+=y[v]!=y[w]
            for v in range(n):
                for w in range(n):
                    if tied[v][w]: assert diff[v][w]==0
                    else: mind=min(mind,diff[v][w]/len(S))
            if s<n: mm=min(mm,mu/len(S)/(n-s))
            worst=max(worst,(best/alg)**(1/n)); wavg=max(wavg,math.exp(lg/len(S)))
        print(f'n={n}: {num} graphs; worst ratio of the algorithm {worst:.4f}; worst average partition {wavg:.3f}; least P(untied pair separated) {mind if mind<9 else "-"}; least E(min side)/(n-s) {round(mm,4) if mm<9 else "-"}',flush=True)
    # large structured graphs: compare with the upper bound (n+1)d-c+1, c = lower bound for the class size
    def ub(n,adj):
        t=0
        for v in range(n):
            hub=next(iter(adj[v])) if len(adj[v])==1 else v; c=1+sum(len(adj[w])==1 for w in adj[hub])
            t+=math.log((n+1)*len(adj[v])-c+1)
        return t
    def fam(kind,n):
        adj=[set() for _ in range(n)]
        def e(a,b):
            if a!=b: adj[a].add(b);adj[b].add(a)
        if kind=='clique': [e(a,b) for a in range(n) for b in range(a)]
        if kind.startswith('hubs'):
            k=int(kind[4:]); [e(i,(i+1)%k) for i in range(k)]; [e(v,v%k) for v in range(k,n)]
        if kind=='K2,m': [(e(0,v),e(1,v)) for v in range(2,n)]
        if kind=='bigstar+clique': k=n//4; [e(a,b) for a in range(k) for b in range(a)]; [e(0,v) for v in range(k,n)]
        if kind=='geometric':
            v=0; L=n//2; hubs=[]
            while v<n:
                hubs.append(v); [e(v,w) for w in range(v+1,min(n,v+max(2,L)))]; v+=max(2,L); L//=2
            [e(a,b) for a,b in zip(hubs,hubs[1:])]
            for w in range(n):
                if not adj[w]: e(w,0)
        if kind=='sparse':
            r=random.Random(3); [e(v,r.randrange(v)) for v in range(1,n)]; [e(r.randrange(n),r.randrange(n)) for _ in range(n//2)]
        return adj
    random.seed(4)
    for kind in ('clique','hubs2','hubs3','hubs10','K2,m','bigstar+clique','geometric','sparse'):
        r=[]
        for n in (20,60,180,540):
            adj=fam(kind,n); b=ub(n,adj); best=max([sum(map(math.log,utils(n,adj,[0]*n)))]+[sum(map(math.log,utils(n,adj,repair(n,adj,[random.randrange(2) for _ in range(n)])[0]))) for _ in range(40)])
            r.append(round(math.exp((b-best)/n),2))
        print('upper bound / best of 40 random trials,',kind,'n=20,60,180,540:',r,flush=True)
    # numbers in the proof
    m4=max(3*math.log2(d/8)/(16*d*d*(3/8)**4) for d in range(9,10000)); print('max of the tail bound over d:',round(m4,4),' 3+31*max =',round(3+31*m4,3))
    print('max of (q/n)log2(n/q):',round(math.log2(math.e)/math.e,4),' sum of exponents',round(3+31*m4+5+math.log2(math.e)/math.e,3),' 2^sum',round(2**(3+31*m4+5+math.log2(math.e)/math.e),1))
