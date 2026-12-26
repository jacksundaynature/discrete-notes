"""Symbolic verifier for CUT{1,x,y,...}, y=3x-d, x even, d odd. Excess coordinate e=n-1, g(e)=G(e+1).
An affine form is an integer triple (a,b,k) = a*x+b*d+k. A region is a polyhedral cone in (x,d,t), t>=0,
stored as the cyclic list of its extreme rays. Every inequality used in the proof goes through need(), which either
is implied by the region or is added to it (it must hold at the sample point). So the final region is a set of
(x,d) on which all inequalities hold simultaneously."""
import sys,json
from math import gcd
from fractions import Fraction as F
from sig import windows,sig
def dot(f,r): return f[0]*r[0]+f[1]*r[1]+f[2]*r[2]
def sub(f,g): return (f[0]-g[0],f[1]-g[1],f[2]-g[2])
def add(f,g,k=0): return (f[0]+g[0],f[1]+g[1],f[2]+g[2]+k)
X=(1,0,0); Y=(3,-1,0)
class Fail(Exception): pass
class Region:
    def __init__(s,rays,sample): s.r=rays; s.p=(sample[0],sample[1],1); s.cons=[]
    def implied(s,f): return all(dot(f,r)>=0 for r in s.r)
    def at(s,f): return dot(f,s.p)
    def need(s,f,why=''):
        if s.implied(f): return
        if s.at(f)<0: raise Fail(f'{why}: {f} = {s.at(f)} at sample')
        out=[];n=len(s.r)
        for i in range(n):
            a,b=s.r[i],s.r[(i+1)%n];u,v=dot(f,a),dot(f,b)
            if u>=0: out.append(a)
            if (u>0 and v<0) or (u<0 and v>0):
                c=tuple(abs(v)*a[j]+abs(u)*b[j] for j in range(3));g=gcd(gcd(c[0],c[1]),c[2]);out.append(tuple(t//g for t in c))
        o=[]
        for r in out:
            if r not in o:o.append(r)
        s.r=o; s.cons.append((f,why))
def fit(pts):
    """pts: three samples (x,d) with equal signatures; returns p,s,windows with affine ends or None"""
    ws=[windows(*q) for q in pts]
    if any(w is None for w in ws) or len({sig(w) for w in ws})>1 or len({w[1] for w in ws})>1: return None
    (x1,d1),(x2,d2),(x3,d3)=pts
    D=(x2-x1)*(d3-d1)-(x3-x1)*(d2-d1)
    if D==0: return None
    def aff(v):
        a=F((v[1]-v[0])*(d3-d1)-(v[2]-v[0])*(d2-d1),D);b=F((x2-x1)*(v[2]-v[0])-(x3-x1)*(v[1]-v[0]),D);k=v[0]-a*x1-b*d1
        if any(t.denominator!=1 for t in (a,b,k)): raise Fail('nonintegral fit')
        return (int(a),int(b),int(k))
    return aff([w[0] for w in ws]),ws[0][1],[(ws[0][2][i][0],aff([w[2][i][1] for w in ws]),aff([w[2][i][2] for w in ws])) for i in range(len(ws[0][2]))]
def par(f): return (f[1]+f[2])%2      # x even, d odd
def verify(table,sample,rays):
    p,s,W=table; R=Region(list(rays),sample)
    assert s&(s-1)==0
    # 1. the windows partition [0,p)
    for pi in (0,1):
        L=[w for w in W if w[0][1]==pi]; cur=(0,0,pi)
        for (v,_),lo,hi in L:
            if lo!=cur: raise Fail(f'gap {v} {lo} {cur}')
            assert par(lo)==par(hi)==pi and 0<=v<s
            R.need(sub(hi,lo),'nonempty'); cur=add(hi,(0,0,2))
        if cur!=(p if par(p)==pi else add(p,(0,0,1))): raise Fail(f'end {cur} {p}')
    by={}
    for (v,pi),lo,hi in W: by.setdefault(v,[]).append((pi,lo,hi))
    # 2. one-cuts never give the value g(e)
    cuts={}   # (v,parity of e) -> intervals reached by 1-cuts
    for i,((u,a),l1,h1) in enumerate(W):
        for (v,b),l2,h2 in W[i:]:
            cuts.setdefault((u^v,(a+b+1)%2),[]).append((add(l1,l2,1),add(h1,h2,1)))
    for (v,pi),lo,hi in W:
        for l,h in cuts.get((v,pi),[]):
            if R.at(sub(lo,h))>=2: R.need(add(sub(lo,h),(0,0,-2)),'1-cut below')
            else: R.need(add(sub(l,hi),(0,0,-2)),'1-cut above')
    # 3. lower bounds for sums: S[v,pi] = affine forms (with witness multiset); every multiset sum >= one of them
    gens=[]
    for (v,pi),lo,hi in W:
        if not any(gv==v and gp==pi and R.implied(sub(lo,gl)) for gv,gp,gl in gens): gens.append((v,pi,lo))
    gens=[g for g in gens if g!=(0,0,(0,0,0))]
    S={(0,0):[((0,0,0),())]}; todo=[(0,0,(0,0,0),())]
    import heapq
    heap=[(0,0,0,(0,0,0),())]; 
    while heap:
        _,u,a,f,M=heapq.heappop(heap)
        if (f,M) not in S.get((u,a),[]): continue
        for v,b,l in gens:
            h=add(f,l);key=(u^v,a^b);T=S.setdefault(key,[])
            if any(R.implied(sub(h,t[0])) for t in T): continue
            T[:]=[t for t in T if not R.implied(sub(t[0],h))]
            N=M+(l,);T.append((h,N));heapq.heappush(heap,(R.at(h),key[0],key[1],h,N))
            if len(T)>40: raise Fail('S too large')
    # closure check, independent of the search above
    for (u,a),T in S.items():
        for f,_ in T:
            for v,b,l in gens:
                assert any(R.implied(sub(add(f,l),t[0])) for t in S[(u^v,a^b)])
    for (v,pi),lo,hi in W:
        for f,_ in S.get((v,pi),[]): R.need(add(sub(add(f,X),hi),(0,0,-2)),'x-cut misses')
        for f,_ in S.get((v,1-pi),[]): R.need(add(sub(add(f,Y),hi),(0,0,-2)),'y-cut misses')
    # 4. smaller values are reached
    def thresholds(v,pi):
        out=[]
        for f,M in S.get((v,pi),[]):
            if R.at(X)-1-len(M)>=0: out.append((add(f,X),add(X,(0,0,-1-len(M)))))
        for f,M in S.get((v,1-pi),[]):
            if R.at(Y)-1-len(M)>=0: out.append((add(f,Y),add(Y,(0,0,-1-len(M)))))
        return sorted(out,key=lambda t:R.at(t[0]))
    def cover(v,pi,lo,hi,tag):
        """every e>=lo of parity pi (and e<=hi unless hi is None) has an option of value v made of parts <p,
        plus possibly one pair of equal parts"""
        cur=lo;th=thresholds(v,pi);C=cuts.get((v,pi),[])
        for _ in range(10000):
            if hi is not None and R.at(sub(hi,cur))<0: R.need(sub(cur,add(hi,(0,0,2))),tag+' covered');return
            if any(R.implied(sub(cur,q[0])) and R.implied(q[1]) for q in th): return
            ok=[c for c in C if R.at(sub(cur,c[0]))>=0 and R.at(sub(c[1],cur))>=0]
            if hi is not None and any(R.implied(sub(cur,c[0])) and R.implied(sub(c[1],hi)) for c in ok): return
            ts=[q for q in th if R.at(sub(cur,q[0]))>=0]
            if ts: R.need(sub(cur,ts[0][0]),tag+' threshold');R.need(ts[0][1],'heap count');return
            if not ok: raise Fail(f'{tag}: value {v} not reached at {show(cur)}')
            imp=[c for c in ok if R.implied(sub(cur,c[0]))] or ok
            c=max(imp,key=lambda c:R.at(c[1]))
            R.need(sub(cur,c[0]),tag+' 1-cut start');cur=add(c[1],(0,0,2))
        raise Fail('cover loop')
    for (w,pi),lo,hi in W:
        for v in range(w): cover(v,pi,lo,hi,'mex')
    # 5. clean break at p
    for pi in (0,1):
        for v in range(s): cover(v,pi,p if par(p)==pi else add(p,(0,0,1)),None,'break')
    if not R.r: raise Fail('empty region')
    return R
def facets(R):
    """irredundant list among the constraints that were added"""
    out=[]
    for f,w in R.cons:
        if sum(dot(f,r)==0 for r in R.r)>=2 and f not in [g for g,_ in out]: out.append((f,w))
    return out
def show(f):
    t=''.join(f"{'+' if c>0 else '-'}{'' if abs(c)==1 and n else abs(c)}{n}" for c,n in zip(f,('x','d','')) if c)
    return (t.lstrip('+') or '0')
def base():
    # x>=4, d<=x-1 : cone with rays; d unbounded below
    R=Region([(1,1,0),(4,3,1),(0,-1,0)],(4,1)); return R.r
def fitline(line,x):
    """one-parameter family: line='1' or '3' (d fixed) or 'h' (x=2d-2)"""
    if line=='h':
        d1=x//2+1;ds=[d1,d1+2,d1+4];ws=[windows(2*d-2,d) for d in ds];t=ds
        mk=lambda m,k:(0,m,k)
    else:
        xs=[x,x+2,x+4];ws=[windows(q,int(line)) for q in xs];t=xs;mk=lambda m,k:(m,0,k)
    if any(w is None for w in ws) or len({sig(w) for w in ws})>1: raise Fail('signatures differ')
    def aff(v):
        m=F(v[1]-v[0],t[1]-t[0]);assert m.denominator==1 and v[2]-v[1]==v[1]-v[0];return mk(int(m),v[0]-int(m)*t[0])
    return aff([w[0] for w in ws]),ws[0][1],[(ws[0][2][i][0],aff([w[2][i][1] for w in ws]),aff([w[2][i][2] for w in ws])) for i in range(len(ws[0][2]))]
def anyfit(x,d):
    for r in ((2,0,4,2),(2,2,4,2),(-2,0,2,2),(4,2,6,4),(2,2,6,4),(-2,0,-4,-2),(-2,-2,-4,-2),(-2,-2,2,0),(-4,-2,2,2),(2,0,0,-2),(-2,-2,0,-2),(4,4,2,2),(6,6,2,0),(6,4,8,6),(8,6,10,8),(8,8,2,2),(10,8,8,6),(-6,-4,-8,-6)):
        q=[(x,d),(x+r[0],d+r[1]),(x+r[2],d+r[3])]
        if any(a<4 or b>=a for a,b in q): continue
        try: T=fit(q)
        except Fail: T=None
        if T: return T
def report(name,T,R): print(name,'p=',show(T[0]),'s=',T[1],'windows',len(T[2]),'rays',R.r,'facets',[(show(f),w) for f,w in facets(R)],flush=True)
if __name__=='__main__':
    for l,x,rays in (('1',8,[(4,1,1),(1,0,0)]),('3',12,[(4,3,1),(1,0,0)]),('h',16,[(4,3,1),(2,1,0)])):
        try:
            T=fitline(l,x);report('line '+l,T,verify(T,(x,int(l) if l!='h' else x//2+1),rays))
        except Fail as e: print('line',l,'FAIL',e)
    for x,d in ((20,-5),(20,7),(40,25),(60,41),(60,45),(64,49)):
        T=anyfit(x,d)
        if not T: print(x,d,'no fit');continue
        try: report((x,d),T,verify(T,(x,d),base()))
        except Fail as e: print((x,d),'FAIL',e)
