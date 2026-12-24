"""Finite certificates that are uniform in (a,s).
A form F=(B,C,D) is B*a + C*s + D. A region R: a_lo<=a<=a_hi (None: unbounded), l1*a+m1 <= s <= l2*a+m2 (a real polyhedron).
F>0 on R is proved by (F-1)>=0 at the vertices and in the direction of recession (at integer points F>=1)."""
from fractions import Fraction as Fr
from functools import cmp_to_key
class Split(Exception):
    def __init__(s,F): s.F=F
class Fail(Exception): pass
def fadd(x,y): return (x[0]+y[0],x[1]+y[1],x[2]+y[2])
def fsub(x,y): return (x[0]-y[0],x[1]-y[1],x[2]-y[2])
def fneg(x): return (-x[0],-x[1],-x[2])
def fmul(k,x): return (k*x[0],k*x[1],k*x[2])
class Region:
    def __init__(s,alo,ahi,l1,m1,l2,m2):
        s.alo,s.ahi=alo,ahi; s.l1,s.m1,s.l2,s.m2=map(Fr,(l1,m1,l2,m2))
    def __repr__(s): return f"a∈[{s.alo},{s.ahi if s.ahi is not None else '∞'}], {s.l1}a+{s.m1} ≤ s ≤ {s.l2}a+{s.m2}"
    def verts(s):
        A=[s.alo]+([s.ahi] if s.ahi is not None else [])
        return [(Fr(a),s.l1*a+s.m1) for a in A]+[(Fr(a),s.l2*a+s.m2) for a in A]
    def rec(s): return [] if s.ahi is not None else [(Fr(1),s.l1),(Fr(1),s.l2)]
    def nonneg(s,F):  # F>=0 on R (real)
        B,C,D=F
        return all(B*a+C*x+D>=0 for a,x in s.verts()) and all(B*u+C*v>=0 for u,v in s.rec())
    def empty(s):
        # lower bound <= upper bound holds nowhere
        G=((s.l2-s.l1),0,(s.m2-s.m1))
        return not any(G[0]*a+G[2]>=0 for a in [s.alo]+([s.ahi] if s.ahi is not None else [])) and (s.ahi is not None or s.l2-s.l1<0)
    def sign(s,F):
        if F==(0,0,0): return 0
        if s.nonneg(fsub(F,(0,0,1))): return 1
        if s.nonneg(fsub(fneg(F),(0,0,1))): return -1
        if s.nonneg(F) and s.nonneg(fneg(F)): return 0
        raise Split(F)
    def split(s,F):
        """Splits the region by the sign of F (F<=-1, F=0, F>=1)."""
        B,C,D=F; out=[]
        if C!=0:
            # C s + B a + D = t  ->  s = (t - B a - D)/C
            for t in (-1,0,1):
                lo=(Fr(-B,C),Fr(t-D,C))
                if t==0: bands=[(lo,lo)]
                elif (t==1)==(C>0): bands=[(lo,(s.l2,s.m2))]   # s >= ...
                else: bands=[((s.l1,s.m1),lo)]
                for (l1,m1),(l2,m2) in bands:
                    # intersect with the old band: the lower bound is a max, the upper bound a min; a max of linear forms is not linear, so split a at the crossing points
                    for R2 in s._intersect(l1,m1,l2,m2): out.append(R2)
        else:
            # split a by the sign of B a + D
            r=Fr(-D,B)
            for lo,hi in ((s.alo,_fl(r-Fr(1,abs(B))) ),(_ce(r),_fl(r)),(_ce(r+Fr(1,abs(B))),s.ahi)):
                lo=max(lo,s.alo); hi=hi if s.ahi is None else (min(hi,s.ahi) if hi is not None else s.ahi)
                if hi is not None and hi<lo: continue
                R2=Region(lo,hi,s.l1,s.m1,s.l2,s.m2)
                if not R2.empty(): out.append(R2)
        return out
    def _intersect(s,l1,m1,l2,m2):
        # intersection of the new band [l1 a+m1, l2 a+m2] with the old one: lower = max(old,new), upper = min(old,new); cut at the crossing points of a
        cuts=set()
        for (p1,q1),(p2,q2) in (((l1,m1),(s.l1,s.m1)),((l2,m2),(s.l2,s.m2))):
            if p1!=p2:
                x=(q2-q1)/(p1-p2); cuts.add(x)
        pts=sorted(x for x in cuts if x>s.alo and (s.ahi is None or x<s.ahi))
        ranges=[];lo=s.alo
        for x in pts:
            ranges.append((lo,_fl(x))); lo=_ce(x)
            if _fl(x)>=lo: pass
            # include the crossing point itself
            if Fr(int(x))==x: ranges.append((int(x),int(x)))
            lo=_fl(x)+1
        ranges.append((lo,s.ahi))
        out=[]
        for lo,hi in ranges:
            if hi is not None and hi<lo: continue
            a=Fr(lo) if hi is None else Fr(lo+hi,2)
            if hi is None: a=Fr(lo)+10**6   # compare at a large a
            L=(l1,m1) if l1*a+m1>=s.l1*a+s.m1 else (s.l1,s.m1)
            U=(l2,m2) if l2*a+m2<=s.l2*a+s.m2 else (s.l2,s.m2)
            R2=Region(lo,hi,L[0],L[1],U[0],U[1])
            # check that the chosen bounds are right on the whole range
            ok=True
            for (p,qq),(P,Q),ge in ((L,(l1,m1),1),(L,(s.l1,s.m1),1),(U,(l2,m2),-1),(U,(s.l2,s.m2),-1)):
                G=(ge*(p-P),0,ge*(qq-Q))
                if not R2.nonneg(G): ok=False
            if not ok: raise Fail('intersect')
            if not R2.empty() and _has_int(R2): out.append(R2)
        return out
def _fl(x): 
    import math; return math.floor(x)
def _ce(x):
    import math; return math.ceil(x)
def _has_int(R):
    """Is there an integer point (a,s)? (Exact; corrected after ANS-474.) Let D be the least common multiple of the denominators of the slopes. When a grows by D,
    the width floor(l2 a+m2)-ceil(l1 a+m1) grows by D(l2-l1), so in each class of a mod D it is enough to look at both ends (or at the slope, if unbounded)."""
    import math
    D=math.lcm(R.l1.denominator,R.l2.denominator)
    W=lambda a: math.floor(R.l2*a+R.m2)-math.ceil(R.l1*a+R.m1)
    for a in range(R.alo,R.alo+D):
        if R.ahi is not None and a>R.ahi: break
        if W(a)>=0: return True
        if R.ahi is None:
            if R.l2>R.l1: return True
        elif W(a+(R.ahi-a)//D*D)>=0: return True
    return False
def mex(S):
    v=0
    while v in S: v+=1
    return v
def check_runs(runs,moves,R):
    """runs: [(letter, form)], moves: [form] (a, ka, c). Checks the mex at every place, on the whole region R.
    Raises Split if the region must be split."""
    for l,F in runs:
        if R.sign(F)<0: raise Fail(f'negative run length {F}')
    ends=[(0,0,0)]
    for l,F in runs: ends.append(fadd(ends[-1],F))
    tot=ends[-1]
    pts=set()
    for e in ends:
        pts.add(e)
        for d in moves: pts.add(fadd(e,d))
    cmp=lambda x,y: R.sign(fsub(x,y))
    P=sorted(pts,key=cmp_to_key(cmp))
    # remove repeated points
    Q=[]
    for p in P:
        if not Q or cmp(p,Q[-1])!=0: Q.append(p)
    # intervals from 0 up to tot
    Q=[p for p in Q if cmp(p,(0,0,0))>=0 and cmp(p,tot)<=0]
    # place -> number of the run (by comparison with the end points)
    def locate(x):
        lo,hi=0,len(runs)   # ends[i] <= x < ends[i+1]
        while hi-lo>1:
            m=(lo+hi)//2
            if cmp(x,ends[m])>=0: lo=m
            else: hi=m
        if cmp(x,ends[lo])<0 or cmp(x,ends[lo+1])>=0: raise Fail('locate')
        return lo
    n=0
    for i in range(len(Q)-1):
        t=Q[i]; li=runs[locate(t)][0]; vals=set()
        for d in moves:
            u=fsub(t,d)
            if cmp(u,(0,0,0))>=0: vals.add(runs[locate(u)][0])
        if mex(vals)!=li: raise Fail(f'mex at {t}')
        n+=1
    return n
def verify(runs_of,moves,R,depth=0):
    """Checks and splits the region where necessary. runs_of and moves are fixed forms that do not depend on the region."""
    try:
        n=check_runs(runs_of,moves,R); return [(R,n)]
    except Split as e:
        if depth>12: raise Fail('too deep')
        out=[]
        for R2 in R.split(e.F): out+=verify(runs_of,moves,R2,depth+1)
        return out
