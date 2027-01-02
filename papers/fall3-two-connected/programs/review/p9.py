import random,itertools,time,sys
sys.setrecursionlimit(5000)
import os; src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'lem.py')).read().split('t5=t6=gr=0')[0]; exec(src)
rng=random.Random(int(sys.argv[1]))
HW=[(i,(i+d)%7) for i in range(7) for d in (1,2,4)]
def detper(E):  # E: (b,w,s) global labels; expansion along rows in a greedy order, sign by counting inversions against remaining columns
    Bs={b for b,_,_ in E};Ws=sorted({w for _,w,_ in E},key=str);ci={w:i for i,w in enumerate(Ws)};nb={b:[] for b in Bs}
    for b,w,s in E: nb[b].append((ci[w],s))
    left=[0]*len(Ws)
    for b in nb:
        for w,_ in nb[b]: left[w]+=1
    cur={0:(1,1)};op=set();rest=set(Bs)
    while rest:
        b=min(rest,key=lambda b:(len({w for w,_ in nb[b]}-op),str(b)));rest.discard(b);op|={w for w,_ in nb[b]}
        for w,_ in nb[b]: left[w]-=1
        must=sum(1<<w for w in {w for w,_ in nb[b]} if left[w]==0); nx={}
        for u,(d,p) in cur.items():
            for w,s in nb[b]:
                if u>>w&1: continue
                t=u|1<<w
                if t&must!=must: continue
                x=nx.get(t,(0,0)); sg=s*(-1)**bin(u>>w).count('1'); nx[t]=(x[0]+sg*d,x[1]+p)
        cur=nx
    (d,p),=cur.values(); return d,p
ST=[(a,s) for a in range(3) for s in range(3) if a!=s]
class CSP:
    """plus edges; fall colouring of G[X] with prescribed states at pending half-edges (x,(a,s)),(y,(a',s'))"""
    def __init__(s,V,E):
        s.nb={v:[] for v in V}
        for b,w in E: s.nb[b].append(w); s.nb[w].append(b)
    def run(s,pend):
        ext={v:[] for v in s.nb}; col={}
        for v,(a,se) in pend:
            if col.get(v,a)!=a: return None
            col[v]=a; ext[v].append(se)
        for v in s.nb: assert len(s.nb[v])+len(ext[v])==3
        dom={v:({col[v]} if v in col else {0,1,2})-set(ext[v]) for v in s.nb}
        def prop(d,q):
            q=set(q)
            while q:
                v=q.pop()
                if not d[v]: return False
                # neighbours' domains: proper + not all equal
                if len(d[v])==1:
                    a=next(iter(d[v]))
                    for w in s.nb[v]:
                        if a in d[w]:
                            d[w]=d[w]-{a}; q.add(w); q|=set(s.nb[w])
                            if not d[w]: return False
                L=[d[w] for w in s.nb[v]]+[{e} for e in ext[v]]
                for i,w in enumerate(s.nb[v]):
                    o=[L[k] for k in range(3) if k!=i]
                    if len(o[0])==1 and o[0]==o[1] and o[0]<=d[w]:
                        d[w]=d[w]-o[0]; q.add(w); q|=set(s.nb[w])
                        if not d[w]: return False
                if all(len(x)==1 for x in L) and len(set().union(*L))==1: return False
            return True
        def go(d):
            u=[v for v in d if len(d[v])>1]
            if not u: return d
            v=min(u,key=lambda v:(len(d[v]),-sum(len(d[w])==1 for w in s.nb[v])))
            for c in sorted(d[v]):
                e=dict(d); e[v]={c}
                if prop(e,[v]+s.nb[v]):
                    r=go(e)
                    if r: return r
            return None
        if not prop(dom,list(dom)): return None
        r=go(dom)
        if r:
            for v in r:
                c={min(r[w]) for w in s.nb[v]}|set(ext[v]); assert len(c)==2 and min(r[v]) not in c
        return r
def analyse(nv,black,E):
    """E list (b,w) simple. returns info"""
    assert len(set(E))==len(E)
    d,p=detper([(b,w,1) for b,w in E]); assert abs(d)==p
    r=CSP(range(nv),E).run([]); assert r
    st={}
    for g,h in itertools.combinations(range(len(E)),2):
        q=list(range(nv))
        def f(x):
            while q[x]!=x: q[x]=q[q[x]]; x=q[x]
            return x
        for k,(b,w) in enumerate(E):
            if k!=g and k!=h: q[f(b)]=f(w)
        co=[f(x) for x in range(nv)]
        if len(set(co))==1: continue
        for X in ({x for x in range(nv) if co[x]==co[0]},{x for x in range(nv) if co[x]!=co[0]}):
            x=next(e[0] for e in (E[g],E[h]) if e[0] in X); y=next(e[1] for e in (E[g],E[h]) if e[1] in X)
            F=[(b,w) for b,w in E if b in X and w in X]; key=(x,y,frozenset(F))
            sg=[s for s in (1,-1) if (lambda t:abs(t[0])==t[1])(detper([(b,w,1) for b,w in F]+[(x,y,s)]))]; assert len(sg)==1
            C=CSP(X,F); rel={(t,u) for t in ST for u in ST if C.run([(x,t),(y,u)])}
            W={(t,u) for t in ST for u in ST if t[0]!=u[0]}
            ok= len(rel)==36 if sg[0]==-1 else W<=rel
            kk=(sg[0],len(rel),ok); st[kk]=st.get(kk,0)+1; assert ok
    return p,st
def heaw(E,nv,b,w): # replace edge b w by a Heawood graph minus an edge
    o=nv; e=HW[rng.randrange(21)]
    for x,y in HW:
        if (x,y)!=e: E.append((o+x,o+7+y))
    E.append((o+e[0],w)); E.append((b,o+7+e[1])); return nv+14
if __name__=='__main__':
    # cube example with the text's N
    w=['000','001','010','011','100','101','110','111']; par=lambda s:s.count('1')%2
    nm={s:i for i,s in enumerate(w)}; CE=[(nm[a],nm[b]) for a in w if par(a)==0 for b in w if sum(x!=y for x,y in zip(a,b))==1]
    N=[('000','001'),('011','111'),('100','110')]; N={tuple(nm[z] for z in sorted(t,key=par)) for t in N}; assert N<=set(CE)
    d,p=detper([(b,w_,-1 if (b,w_) in N else 1) for b,w_ in CE]); print('cube signed det per',d,p,'unsigned',detper([(b,x,1) for b,x in CE]))
    E=[e for e in CE if e not in N]; nv=8
    for b,x in sorted(N): nv=heaw(E,nv,b,x)
    print('50 graph: n',nv,'det,per',detper([(b,x,1) for b,x in E]),'edges',len(E),'analyse',analyse(nv,None,E),flush=True)
    # random: signed pieces (3-bond, cube, 12,14 vertices), edges replaced by recursively built shores
    lib=[(1,[(0,0)]*3)]*2
    for n in (4,6,7):
        for l in open(f'g{n}.txt'):
            z=list(map(int,l.split()))[1:];F=[(i,z[3*i+j]) for i in range(n) for j in range(3)]
            if signing(n,F): lib.append((n,F))
    def piece(target): # random extremal signing of piece with target sign at marker; returns n,F,signs,marker
        while 1:
            n,F=rng.choice(lib); S=signing(n,F)
            best=None
            for _ in range(200):
                fl=[rng.choice((1,-1)) for _ in range(2*n)]; G=[(b,x,s*fl[b]*fl[n+x]) for b,x,s in S]; m=rng.randrange(3*n)
                if G[m][2]==target and (best is None or sum(t[2]<0 for t in G)<sum(t[2]<0 for t in best[0])): best=(G,m)
            if best: return n,best[0],best[1]
    class Big(Exception): pass
    def put(nv,E,b,x,sign,depth):
        if nv>70: raise Big
        if sign==1 and (depth<=0 or rng.random()<.5): return heaw(E,nv,b,x)
        n,F,m=piece(sign); o=nv; nv+=2*n
        for k,(p_,q_,s) in enumerate(F):
            if k==m: continue
            par_=sum(1 for t in F if t[:2]==(p_,q_))>1
            if s<0: nv=put(nv,E,o+p_,o+n+q_,1,depth-1)
            elif (par_ and k!=max(j for j in range(len(F)) if j!=m and F[j][:2]==(p_,q_) and F[j][2]>0)) : nv=put(nv,E,o+p_,o+n+q_,-1,depth-1)
            else: E.append((o+p_,o+n+q_))
        E.append((b,o+n+F[m][1])); E.append((o+F[m][0],x)); return nv
    T=time.time(); tot={};cnt=0;sz=[]
    while time.time()-T<float(sys.argv[2]):
        # start: an edge b-x plus closing: take G = closure of two shores of opposite sign
        E=[]; 
        try:
            nv=put(2,E,0,1,-1,2); E2=[e for e in E]
            # 0 and 1 currently have degree 1 each: identify the dangling pair by a + shore between its ends
            y=next(w_ for b,w_ in E if b==0); z=next(b for b,w_ in E if w_==1); E=[e for e in E if e[0]!=0 and e[1]!=1]
            nv=put(nv,E,z,y,1,1)
        except Big: continue
        E=[(b-2,w_-2) for b,w_ in E]; nv-=2
        if nv>90 : continue
        p,st=analyse(nv,None,E); cnt+=1; sz.append(nv)
        for k in st: tot[k]=tot.get(k,0)+st[k]
    print('random det-extremal graphs',cnt,'sizes',sorted(sz)[:3],'..',max(sz or [0]),'shores (sign,|Rel|,ok):',tot)
