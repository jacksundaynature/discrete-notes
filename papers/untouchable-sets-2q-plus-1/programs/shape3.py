"""The family S(c,e) of Proposition 3 (paper AMR-2026-132), q prime, q = 1 mod 4:
  S = {(0,1,0),(1,0,0),(0,0,1)} u {(1,0,t): t nonsquare} u U_i {(1,y,c_i y^2): chi(y)=e_i}, i=1,2,3, c_i distinct nonzero squares.
For every q given, enumerate all (c,e) up to order, test the criterion (A)-(D) of Proposition 3, and test every parameter set that passes
the criterion (and, for q<=41, every parameter set) directly: count the lines meeting S in exactly one point.
usage: shape3.py q [brute]"""
import sys,itertools
q=int(sys.argv[1]);brute=len(sys.argv)>2
Q={x*x%q for x in range(1,q)};NS=set(range(1,q))-Q
chi=lambda x:0 if x%q==0 else (1 if x%q in Q else -1)
sqrt={x*x%q:x for x in range(1,q)}
inv=lambda x:pow(x,q-2,q)
chi4=lambda w:chi(sqrt[w%q])          # w a nonzero square; -1 is a square, so chi(sqrt w) is well defined
assert all(chi(sqrt[w])==chi(q-sqrt[w]) for w in Q)
def crit(c,e):
    if len(set(e))<2:return False                                     # (A)
    for z in Q:                                                       # (B)
        if not any(chi4(z*inv(ci))==ei for ci,ei in zip(c,e)):return False
    for u in NS:                                                      # (C)
        if all(chi(u+ci)==1 for ci in c):return False
    for i in range(3):                                                # (D)
        ok=False
        for j in range(3):
            if j==i:continue
            d=c[i]*(c[i]-c[j])%q
            if chi(d)!=1:continue
            r=(c[i]+sqrt[d])*inv(c[j])%q
            if chi(r)==e[i]*e[j]:ok=True
        if not ok:return False
    return True
P=[(0,0,1)]+[(0,1,a) for a in range(q)]+[(1,a,b) for a in range(q) for b in range(q)]
def build(c,e):
    S={(0,1,0),(1,0,0),(0,0,1)}|{(1,0,t) for t in NS}
    for ci,ei in zip(c,e):S|={(1,y,ci*y*y%q) for y in range(1,q) if chi(y)==ei}
    return S
def tangents(S):
    return sum(1 for l in P if sum(1 for p in S if (p[0]*l[0]+p[1]*l[1]+p[2]*l[2])%q==0)==1)
good=[];disagree=0;tested=0
for c in itertools.combinations(sorted(Q),3):
    for e in itertools.product((1,-1),repeat=3):
        ok=crit(c,e)
        if ok or brute:
            S=build(c,e);assert len(S)==2*q+1
            t=tangents(S);tested+=1
            if (t==0)!=ok:disagree+=1
            if t==0:good.append((c,e))
        elif False:pass
print(f"q={q}: parameter sets passing the criterion and untouchable: {len(good)}; brute-force tests {tested}; disagreements {disagree}; first: {good[:2]}",flush=True)
