# Builds the cyclic pivot Gray code exactly along the induction of NOTE.md and verifies it.
import sys,itertools,random
sys.setrecursionlimit(20000)

# ---------- networks ----------
class N:
    def __init__(s,kind,kids,u,v,eds):
        s.kind,s.kids,s.s,s.t,s.E=kind,kids,u,v,eds
        s.path = kind=='e' or (kind=='S' and all(k.path for k in kids))
def ser(kids):
    if len(kids)==1: return kids[0]
    fl=[]
    for k in kids: fl += k.kids if k.kind=='S' else [k]
    for a,b in zip(fl,fl[1:]): assert a.t==b.s
    return N('S',fl,fl[0].s,fl[-1].t,frozenset().union(*[k.E for k in fl]))
def par(kids):
    if len(kids)==1: return kids[0]
    fl=[]
    for k in kids: fl += k.kids if k.kind=='P' else [k]
    assert all(k.s==fl[0].s and k.t==fl[0].t for k in fl)
    return N('P',fl,fl[0].s,fl[0].t,frozenset().union(*[k.E for k in fl]))
ENDS={}
def rev(n):
    if n.kind=='e': return N('e',[],n.t,n.s,n.E)
    if n.kind=='S': return ser([rev(k) for k in n.kids[::-1]])
    return par([rev(k) for k in n.kids])
def path_edges(n):          # edges of a path network from n.s to n.t
    if n.kind=='e': return [next(iter(n.E))]
    return [e for k in n.kids for e in path_edges(k)]
def at(e,x): return x in ENDS[e]

# ---------- forests ----------
def comps(F):
    p={}
    def f(x):
        while p.setdefault(x,x)!=x:
            p[x]=p[p[x]]; x=p[x]
        return x
    for e in F:
        a,b=f(ENDS[e][0]),f(ENDS[e][1]); assert a!=b,'cycle'
        p[a]=b
    return f
def cross_edges(n,F,x):     # edges e of n at x with F+e a spanning tree of n
    f=comps(F)
    return [e for e in sorted(n.E) if e not in F and at(e,x) and f(ENDS[e][0])!=f(ENDS[e][1])]
def isolated(F,x): return not any(at(e,x) for e in F)
def first_on_path(b,x,y):   # first edge at x of the x-y path of the tree b
    for e in sorted(b):
        if at(e,x):
            f=comps(b-{e})
            if f(x)!=f(y): return e
    raise AssertionError('no path edge')

# ---------- cylinder P_m x C_q ----------
def ring(q,i,x,y):          # path around layer i from x to its ring neighbour y
    d = 1 if (x-y)%q==1 else -1
    assert (x+(q-1)*d)%q==y,'ring ends not adjacent'
    return [(i,(x+k*d)%q) for k in range(q)]
def prism(q,u,v):
    seen={u};p=[u];tot=2*q
    def nb(a):
        i,x=a; return [(1-i,x),(i,(x+1)%q),(i,(x-1)%q)]
    def dfs():
        if len(p)==tot: return p[-1]==v
        if p[-1]==v: return False
        # prune: unvisited vertices must stay reachable from v
        st=[v];R={v}
        while st:
            for b in nb(st.pop()):
                if b not in seen and b not in R: R.add(b);st.append(b)
        if len(R)!=tot-len(seen): return False
        cand=[b for b in nb(p[-1]) if b not in seen]
        cand.sort(key=lambda b:sum(c not in seen for c in nb(b)))
        for b in cand:
            seen.add(b);p.append(b)
            if dfs(): return True
            seen.remove(b);p.pop()
        return False
    assert dfs(),'prism'
    return p
def cyl(m,q,u,v):
    assert u!=v and q>=3
    assert q%2==1 or (sum(u)+sum(v))%2==1,'parity'
    if m==1: return ring(q,0,u[1],v[1])
    if m==2: return prism(q,u,v)
    if u[0]<=m-2 and v[0]<=m-2:
        p=cyl(m-1,q,u,v)
        for k in range(len(p)-1):
            if p[k][0]==m-2 and p[k+1][0]==m-2:
                a,b=p[k][1],p[k+1][1]
                return p[:k+1]+ring(q,m-1,a,b)+p[k+1:]
        raise AssertionError('no ring edge')
    if u[0]>=1 and v[0]>=1:
        fl=lambda a:(m-1-a[0],a[1])
        return [fl(a) for a in cyl(m,q,fl(u),fl(v))]
    if u[0]==m-1: return cyl(m,q,v,u)[::-1]
    for w in ((v[1]+1)%q,(v[1]-1)%q):
        return cyl(m-1,q,u,(m-2,w))+ring(q,m-1,w,v[1])
def cylv(C,P,u,v):          # Ham path in (cycle C) x (path P); vertices (tree, forest) indices (ic, ip)
    return [(C[x],P[i]) for i,x in cyl(len(P),len(C),(u[1],u[0]),(v[1],v[0]))]

# ---------- Ham path of F(n): from an x-isolated forest to one with a cross edge at the other end ----------
def Fpath(n,x):
    y = n.t if x==n.s else n.s
    if n.path:
        es=path_edges(n if x==n.s else rev(n))
        return [n.E-{e} for e in es]
    if n.kind=='P':
        out=[frozenset()]
        for k in n.kids:          # later factors are the outer ones
            P=Fpath(k,x); new=[]
            for i,f in enumerate(P):
                new += [g|f for g in (out if i%2==0 else out[::-1])]
            out=new
        return out
    m = n if x==n.s else rev(n)
    n1,n2=m.kids[0],ser(m.kids[1:]); mid=n1.t
    assert n1.s==x
    if n1.path and not n2.path:
        C=Tcycle(n2); P2=Fpath(n2,mid); beta=P2[0]; A1=n1.E
        f=cross_edges(n2,beta,mid)[0]; b=C.index(beta|{f})
        assert n1.kind=='e'          # the first factor of a chain: an edge or a parallel composition
        first=[(frozenset(),C[(b+1+j)%len(C)]) for j in range(len(C))]
        return [a|bb for a,bb in first]+[A1|g for g in P2]
    if n2.path:
        P1=Fpath(n1,x); C=Tcycle(n1); g1=P1[-1]; e=cross_edges(n1,g1,mid)[0]
        es=path_edges(n2); Q=[n2.E-{h} for h in es]; a=C.index(g1|{e}); k=len(es)
        second=[]; col=a
        for i in range(k):
            d=1 if i%2==0 else -1
            second += [C[(col+d*j)%len(C)]|Q[i] for j in range(len(C))]
            col=(col+d*(len(C)-1))%len(C)
        return [al|n2.E for al in P1]+second
    C1,C2=Tcycle(n1),Tcycle(n2); P1=Fpath(n1,x); P2=Fpath(n2,mid)
    bm=next(i for i,F in enumerate(P1) if isolated(F,mid))
    start=(0,0)                      # P1[0] is x-isolated; block F1 x C2
    b=next(b for b in range(len(C2)) if (b,bm)!=start and (b+bm)%2!=0)
    first=cylv(C2,P1,start,(b,bm))
    e=cross_edges(n1,P1[bm],mid)[0]; f=first_on_path(C2[b],mid,n2.t)
    a=C1.index(P1[bm]|{e}); beta=P2.index(C2[b]-{f})
    g=next(i for i,F in enumerate(P2) if isolated(F,n2.t))
    end=next((a2,g) for a2 in range(len(C1)) if (a2,g)!=(a,beta) and (len(C1)%2 or (a2+g)%2!=(a+beta)%2))
    second=cylv(C1,P2,(a,beta),end)
    return [al|bb for bb,al in ((t,fo) for t,fo in first)]+[t|fo for t,fo in second]

# ---------- cyclic Gray code on spanning trees ----------
def product(A,B):
    if len(A)==1: return [A[0]|b for b in B]
    if len(B)==1: return [a|B[0] for a in A]
    return [a|b for a,b in cylv(A,B,(0,0),(1,0))]
def Tcycle(n):
    if n.kind=='e': return [n.E]
    if n.kind=='S':
        out=[frozenset()]
        for k in n.kids: out=product(out,Tcycle(k))
        return out
    kids=n.kids
    non=[k for k in kids if not k.path]; pth=[k for k in kids if k.path]
    if len(non)>=2: return glue(non[0],par([k for k in kids if k is not non[0]]))
    if len(kids)>=4:
        ks=non+pth
        return glue(par(ks[:2]),par(ks[2:]))
    if len(kids)==3 and non: return glue(non[0],par(pth))
    if len(kids)==3: return theta(kids)
    if not non:                       # a cycle
        es=path_edges(kids[0])+path_edges(kids[1])[::-1]
        return [n.E-{e} for e in es]
    Y,p=non[0],pth[0]
    assert Y.kind=='S'
    X=Y.kids; idx=[i for i,k in enumerate(X) if not k.path]
    if len(idx)>=2:
        i,j=idx[0],idx[1]
        arc1=ser(X[i:j])
        back=ser(X[j:]+[rev(p)]+X[:i])          # from v_{j-1} round to v_{i-1}
        return Tcycle_par([arc1,rev(back)])
    i=idx[0]; M=X[i]
    others=X[i+1:]+[rev(p)]+X[:i]               # from M.t round to M.s
    return Tcycle_par(M.kids+[rev(ser(others))])
def Tcycle_par(ks): return Tcycle(par(ks))
def glue(n1,n2):
    assert not n1.path and not n2.path
    s=n1.s
    C1,C2=Tcycle(n1),Tcycle(n2); P1=Fpath(n1,s); P2=Fpath(n2,s)
    q1,q2=len(C1),len(C2)
    i1={v:i for i,v in enumerate(C1)}; i2={v:i for i,v in enumerate(C2)}
    j1={v:i for i,v in enumerate(P1)}; j2={v:i for i,v in enumerate(P2)}
    al=P1[0]; be=P2[0]; assert isolated(al,s) and isolated(be,s)
    cross=[]                       # ((a, beta) in A, (b, alpha) in B) as index pairs
    e=cross_edges(n1,al,s)[0]
    for b in C2:
        f=first_on_path(b,s,n2.t); cross.append(((i1[al|{e}],j2[b-{f}]),(i2[b],j1[al])))
    f=cross_edges(n2,be,s)[0]
    for a in C1:
        e2=first_on_path(a,s,n1.t); cross.append(((i1[a],j2[be]),(i2[be|{f}],j1[a-{e2}])))
    for (w,wp),(z,zp) in itertools.combinations(cross,2):
        if w!=z and wp!=zp and (q1%2 or (sum(w)+sum(z))%2) and (q2%2 or (sum(wp)+sum(zp))%2): break
    else: raise AssertionError('no pair of cross edges')
    A=cylv(C1,P2,w,z); B=cylv(C2,P1,zp,wp)
    return [a|b for a,b in A]+[a|b for a,b in B]
def theta(kids):
    p1,p2,p3=sorted(kids,key=lambda k:len(path_edges(k)))
    E1,E2,E3=path_edges(p1),path_edges(p2),path_edges(p3); a,b,c=len(E1),len(E2),len(E3)
    assert c>=2 and a+b>=3
    cyc=E1+E2[::-1]; U=p1.E|p2.E
    C=[U-{e} for e in cyc]; Q=[p3.E-{e} for e in E3]
    if a%2==0 and b%2==0:
        grid=[(i,j if i%2==0 else b-1-j) for i in range(a) for j in range(b)]
    elif b%2==1:
        grid=[(i if j%2==0 else a-1-i,j) for j in range(b) for i in range(a)]
    else:
        grid=[(i,j if i%2==0 else b-1-j) for i in range(a) for j in range(b)]
    def opts(g):
        i,j=g; r=[]
        # restore the missing edge of p1 or p2 at a terminal, and remove the end edge of p3 there
        if i==0: r.append((C.index(U-{E2[j]}),0))
        if i==a-1: r.append((C.index(U-{E2[j]}),c-1))
        if j==0: r.append((C.index(U-{E1[i]}),0))
        if j==b-1: r.append((C.index(U-{E1[i]}),c-1))
        return r
    u,v=next((u,v) for u in opts(grid[-1]) for v in opts(grid[0]) if u!=v and (len(C)%2 or (sum(u)+sum(v))%2))
    A=cylv(C,Q,u,v)
    B=[p3.E|(p1.E-{E1[i]})|(p2.E-{E2[j]}) for i,j in grid]
    return B+[x|y for x,y in A]

# ---------- verification ----------
def count_trees(E):
    vs=sorted({v for e in E for v in ENDS[e]})[1:]
    ix={v:i for i,v in enumerate(vs)}; n=len(vs)
    M=[[0]*n for _ in range(n)]
    for e in E:
        u,v=ENDS[e]
        for a in (u,v):
            if a in ix: M[ix[a]][ix[a]]+=1
        if u in ix and v in ix: M[ix[u]][ix[v]]-=1; M[ix[v]][ix[u]]-=1
    prev=1                      # Bareiss
    for k in range(n-1):
        for i in range(k+1,n):
            for j in range(k+1,n):
                M[i][j]=(M[i][j]*M[k][k]-M[i][k]*M[k][j])//prev
        prev=M[k][k]
    return M[n-1][n-1] if n else 1
def verify(E,code):
    nv=len({v for e in E for v in ENDS[e]})
    assert len(code)==len(set(code))==count_trees(E),'count'
    for t in code:
        assert t<=E and len(t)==nv-1; comps(t)
    if len(code)>2:
        for a,b in zip(code,code[1:]+code[:1]):
            d=a^b; assert len(d)==2,'exchange'
            e,f=d; assert set(ENDS[e])&set(ENDS[f]),'pivot'

# ---------- instances ----------
def build(term):
    ENDS.clear(); nv=[2]; ne=[0]
    def go(t,s,u):
        if t=='e':
            i=ne[0];ne[0]+=1;ENDS[i]=(s,u);return N('e',[],s,u,frozenset([i]))
        if t[0]=='P': return par([go(c,s,u) for c in t[1:]])
        vs=[s]
        for _ in t[2:]: vs.append(nv[0]);nv[0]+=1
        vs.append(u)
        return ser([go(c,vs[i],vs[i+1]) for i,c in enumerate(t[1:])])
    return go(term,0,1)
def simple(): return len({frozenset(v) for v in ENDS.values()})==len(ENDS)
def run(term):
    n=build(term)
    if not simple(): return None
    code=Tcycle(n); verify(n.E,code); return len(code)
def terms(M):
    L={1:['e']}
    def canon(k,a,b):
        kids=[]
        for c in (a,b): kids += list(c[1:]) if c!='e' and c[0]==k else [c]
        if k=='P': kids.sort(key=repr)
        return (k,)+tuple(kids)
    for m in range(2,M+1):
        s=set()
        for i in range(1,m):
            for a in L[i]:
                for b in L[m-i]:
                    s.add(canon('S',a,b)); s.add(canon('P',a,b))
        L[m]=sorted(s,key=repr)
    return L
def rand(m,depth=0,kind=None):
    if m==1: return 'e'
    k=kind or random.choice('SP')
    r=random.randint(2,min(m,4)); cuts=sorted(random.sample(range(1,m),r-1))
    parts=[b-a for a,b in zip([0]+cuts,cuts+[m])]
    return (k,)+tuple(rand(p,depth+1,'P' if k=='S' else 'S') for p in parts)
if __name__=='__main__':
    L=terms(int(sys.argv[1]))
    for m in sorted(L):
        done=0;big=0
        for t in L[m]:
            r=run(t)
            if r: done+=1;big=max(big,r)
        print('edges',m,'networks verified',done,'max trees',big,flush=True)
