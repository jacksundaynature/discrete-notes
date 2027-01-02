# Lemmas 5, 6, Prop 9 by brute force, from definitions. multigraph edges: list (b,w,sign)
import random,itertools,sys
rng=random.Random(11)
def pms(nb,nw,E):
    """values w(M) with edge set"""
    at=[[] for _ in range(nb)]
    for k,(b,w,s) in enumerate(E): at[b].append(k)
    out=[]
    def r(i,used,inv,sg,M):
        if i==nb: out.append((sg*(-1)**inv,tuple(M)));return
        for k in at[i]:
            b,w,s=E[k]
            if used>>w&1: continue
            r(i+1,used|1<<w,inv+bin(used>>w).count('1'),sg*s,M+[k])
    r(0,0,0,1,[]); return out
def ext(nb,nw,E):
    v={x for x,_ in pms(nb,nw,E)}; assert v; return len(v)==1
def comps(nv,E,rm,n):
    p=list(range(nv))
    def f(x):
        while p[x]!=x:x=p[x]
        return x
    for k,(b,w,s) in enumerate(E):
        if k not in rm: p[f(b)]=f(n+w)
    return [f(x) for x in range(nv)]
def sub(E,n,X,extra):
    """E[X]+extra edges; extra given in global vertices, may include new vertices"""
    B=sorted(x for x in X if isinstance(x,int) and x<n or x=='v_b'  ) if False else [x for x in X if (x=='B' or (x!='W' and x<n))]
    W=[x for x in X if (x=='W' or (x!='B' and x>=n))]
    bi={x:i for i,x in enumerate(B)};wi={x:i for i,x in enumerate(W)}
    F=[(bi[b],wi[n+w],s) for b,w,s in E if b in bi and n+w in wi]+[(bi[a],wi[c],s) for a,c,s in extra]
    return len(B),len(W),F
def lem5(n,E):
    c=0
    for g,h in itertools.combinations(range(3*n),2):
        co=comps(2*n,E,{g,h},n)
        if len(set(co))==1: continue
        assert len(set(co))==2
        X=[x for x in range(2*n) if co[x]==co[0]]; Xc=[x for x in range(2*n) if co[x]!=co[0]]
        if E[g][0] not in X: g,h=h,g
        x,xp=E[g][0],n+E[g][1]; yp,y=E[h][0],n+E[h][1]; assert x in X and y in X
        s1=[s for s in(1,-1) if ext(*sub(E,n,X,[(x,y,s)]))]; s2=[s for s in(1,-1) if ext(*sub(E,n,Xc,[(yp,xp,s)]))]
        assert len(s1)==len(s2)==1 and s1[0]*s2[0]==-E[g][2]*E[h][2]; c+=1
    return c
def lem6(n,E):
    c=0
    for t in itertools.combinations(range(3*n),3):
        co=comps(2*n,E,set(t),n)
        if len(set(co))!=2: continue
        X=[x for x in range(2*n) if co[x]==co[0]];Xc=[x for x in range(2*n) if co[x]!=co[0]]
        if len(X)==1 or len(Xc)==1 or any((E[k][0] in X)==(n+E[k][1] in X) for k in t): continue
        if (E[t[0]][0] not in X): X,Xc=Xc,X
        assert all(E[k][0] in X for k in t)
        A=[a for a in itertools.product((1,-1),repeat=3) if ext(*sub(E,n,X+['W'],[(E[k][0],'W',s) for k,s in zip(t,a)]))]
        Bt=[a for a in itertools.product((1,-1),repeat=3) if ext(*sub(E,n,Xc+['B'],[('B',n+E[k][1],s) for k,s in zip(t,a)]))]
        wf=tuple(E[k][2] for k in t)
        assert len(A)==2 and len(Bt)==2 and sum(tuple(p*q for p,q in zip(a,b))==wf for a in A for b in Bt)==2,(A,Bt,wf); c+=1
    return c
def signing(n,E):
    M=pms(n,n,[(b,w,1) for b,w in E]); rows=[]; piv={}
    for s,m in M:
        r=sum(1<<k for k in m)|1<<(3*n); r=(r<<1)|(s<0)
        for p in sorted(piv,reverse=True):
            if r>>p&1: r^=piv[p]
        if r==1: return None
        if r: piv[r.bit_length()-1]=r
    x=0
    for p in sorted(piv):
        r=piv[p]; v=(r&1)^(bin((r>>1)&x).count('1')&1)
        if v: x|=1<<(p-1)
    return [(b,w,-1 if x>>k&1 else 1) for k,(b,w) in enumerate(E)]
t5=t6=gr=0
for n in range(4,10):
    L=[list(map(int,l.split()))[1:] for l in open(f'g{n}.txt')]
    for z in L:
        E=[(i,z[3*i+j]) for i in range(n) for j in range(3)]; S=signing(n,E)
        if not S: continue
        for rep in range(1 if n>7 else 3):
            fl=[rng.choice((1,-1)) for _ in range(2*n)]; F=[(b,w,s*fl[b]*fl[n+w]) for b,w,s in S]; assert ext(n,n,F)
            a=lem5(n,F); b=lem6(n,F); gr+=1; t5+=a;t6+=b
    print('n',n,'signed graphs',gr,'2-cuts',t5,'3-cuts',t6,flush=True)
