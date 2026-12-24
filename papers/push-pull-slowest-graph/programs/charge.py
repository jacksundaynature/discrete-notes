# Structured attack on the charging step of Theorem 1.3, with large blocks so that the bounds are nearly tight.
# Families (chain of J blocks of size m; v touches N vertices of the block; order = block by block):
#  A: every block vertex is joined to a hub u of the block, u leads to the next v           (delta = m_j, case u != v_{j-1})
#  B: every block vertex is joined to v', v' leads to the next v                            (u = v_{j-1}, i(v_{j-1})>=2, charge m_{j-1})
#  C: v (i=1) is itself joined to all block vertices and to a next v that touches only N    (u = v_{j-1}, i(v_{j-1})=1, delta = 1+m_j)
#  M: random mixture of A,B,C with random sizes.
# Exit status 3 if a statement of the proof is violated, or if one of the first three controls or 0.95*kappa never fails.
import math,random,sys
K=1.5-math.sqrt(2);r=random.Random(3)
def build(kind,m,J,fr):
    a=[[]];e=lambda x,y:(a[x].append(y),a[y].append(x))
    def nw(): a.append([]);return len(a)-1
    v=0
    # first block: a hub with m-1 leaves, so that the first v already sees a large degree
    for _ in range(m-1): e(0,nw())
    v=nw();e(0,v)
    for b in range(J):
        k=kind if kind!='M' else r.choice('ABC');q=m if kind!='M' else r.randint(3,m);N=max(1,min(q-1,int(fr*q)))
        if k=='A':
            x=[nw() for _ in range(q-1)];u=nw()
            for t,y in enumerate(x):
                e(u,y)
                if t<N: e(v,y)
            w=nw();e(u,w);v=w
        elif k=='B':
            x=[nw() for _ in range(q-1)];z=nw()
            for t,y in enumerate(x):
                if t<N: e(v,y)
                else: e(x[t%N],y)
                e(z,y)
            w=nw();e(z,w);v=w
        else:
            for _ in range(q-1): e(v,nw())
            w=nw();e(v,w)
            x=[nw() for _ in range(N)]
            for y in x: e(w,y)
            z=nw();[e(z,y) for y in x];v=z
    return a
def run(a,tot):
    n=len(a);ni=[0]*n;I=[False]*n;B=set();S=0;sumL=0;prev=None;out=dict(loss=0)
    def put(v):
        I[v]=True;B.discard(v)
        for w in a[v]:
            ni[w]+=1
            if not I[w]: B.add(w)
    put(0);S=1;lastS=0;pv=None;pi=0;pm=0
    while S<n:
        if len(B)==1:
            v=next(iter(B));i=ni[v];N=sum(1 for w in a[v] if not I[w]);A=i/len(a[v])+sum(1/len(a[u]) for u in a[v] if I[u]);L=1/A-1-N/2;m=S-lastS
            if L>1e-9:
                assert i==1;u=next(u for u in a[v] if I[u]);dl=len(a[u]);out['loss']+=1;sumL+=L
                def bad(k,c): tot[k]=tot.get(k,0)+bool(c);tot['#'+k]=tot.get('#'+k,0)+1
                bad('L<=kap*delta-1/2',L>K*dl-.5+1e-9)
                if u!=pv:
                    bad('A: delta<=m_j',dl>m);bad('A ctrl: delta<=m_j-1',dl>m-1)
                    ch=m
                elif pi==1: bad('C: delta<=1+m_j',dl>1+m);bad('C ctrl: delta<=m_j',dl>m);ch=m
                else: bad('B: delta<=m_{j-1}+m_j',dl>pm+m or pi>pm);bad('B ctrl: charge m_j only',L>K*m+1e-9);ch=pm+m
                bad('L<=kap*charge',L>K*ch+1e-9)
            lastS=S;pv=v;pi=i;pm=m
        v=min(B);put(v);S+=1
    q=sumL/(n-1)
    for c in (1,.99,.97,.95,.9,.8): k='sum<=%.2f*kap*(n-1)'%c;tot[k]=tot.get(k,0)+(q>c*K+1e-12);tot['#'+k]=tot.get('#'+k,0)+1
    return n,out['loss'],q
wrong=0;ctl={}
for kind,cases in (('A',[(m,J) for m in (10,30,100,300,1000,3000) for J in (3,30)]),('B',[(m,J) for m in (10,30,100,300,1000,3000) for J in (3,30)]),('C',[(m,J) for m in (10,30,100,300) for J in (3,30)]),('M',[(r.randint(5,200),r.randint(2,20)) for _ in range(300)])):
    tot={};best=(-1,)
    for m,J in cases:
        for fr in ((.38,.414,.45) if kind!='M' else (r.uniform(.1,.7),)):
            n,l,q=run(build(kind,m,J,fr),tot);best=max(best,(q,n,m,J,fr,l))
    print('family',kind,'runs',tot['#sum<=1.00*kap*(n-1)'],'max sum L/(n-1) = %.5f = %.4f*kappa'%(best[0],best[0]/K),'at (n,m,J,fr,losses)',best[1:])
    for k in tot:
        if k[0]!='#':
            if 'ctrl' in k or '<=0.9' in k or '<=0.8' in k: ctl[k]=ctl.get(k,0)+tot[k]
            else: wrong+=tot[k]
            print('    %-28s tested %6d violated %6d'%(k,tot['#'+k],tot[k]))
sys.exit(3 if wrong or not all(v for k,v in ctl.items() if 'ctrl' in k or '<=0.95' in k) else 0)
