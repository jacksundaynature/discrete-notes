#!/usr/bin/env python3
"""Integer-only checker for the certificates in certs/ (standard library only).
upper (up_*.json): word w, x=[a,b] meaning x=a/b, vertices V, weights over a common denominator Q.
   Checks A_c(x) V_i <= sum_j (t_j/Q) V_j, t_j>=0, sum t_j<=Q, and that some vertex is strictly positive. Then mu_2 <= b/a.
lower (lo_*.json): word w, cycle v, L=[n,d], vector z>=0, z!=0. Checks A_v(d/n) z >= z. Then the rate of w is >= n/d.
Run: python3 check.py [--controls] certs/*.json"""
import json,sys,copy
def powers(a,b,p): return [None]+[a**d*b**(p-d) for d in range(1,p+1)], b**p-a**p      # x^d/(1-x^p) = pw[d]/D
def apply(w,c,pw,y):                                                                    # D * A_c(x) y
    p=len(w); return [sum(pw[(r-s)%p or p]*y[s] for s in range(p)) if w[r]==c else 0 for r in range(p)]
def ints(v): return all(type(t) is int and t>=0 for t in v)
def upper(C):
    w,(a,b),V,Q,W=C['word'],C['x'],C['vertices'],C['weight_denominator'],C['witnesses']; p=len(w)
    if not(set(w)=={'0','1'} and 0<a<b and Q>0 and len(W)==len(V) and all(len(v)==p and ints(v) for v in V) and any(min(v)>0 for v in V)): return None
    pw,D=powers(a,b,p)
    for v,wit in zip(V,W):
        if len(wit)!=2: return None
        for c in (0,1):
            t=wit[c]
            if not(all(0<=j<len(V) and type(u) is int and u>=0 for j,u in t) and sum(u for _,u in t)<=Q): return None
            for r,l in enumerate(apply(w,str(c),pw,v)):
                if Q*l>D*sum(u*V[j][r] for j,u in t): return None
    return b,a,len(V)
def lower(C):
    w,v,(n,d),z=C['word'],C['cycle'],C['lower'],C['vector']
    if not(0<d<n and v and set(v)<=set(w) and len(z)==len(w) and ints(z) and any(z)): return None
    pw,D=powers(d,n,len(w)); y=z
    for c in v: y=apply(w,c,pw,y)
    return (n,d,len(v)) if all(s>=D**len(v)*t for s,t in zip(y,z)) else None
def main(a):
    ctl='--controls' in a; ok=True
    for f in a:
        if f=='--controls': continue
        C=json.load(open(f)); up='vertices' in C; r=(upper if up else lower)(C); ok&=r is not None
        print('%-26s %s %s'%(f,C['word'],'FAIL' if r is None else ('mu_2 <= %.7f (%d vertices)' if up else 'rate  >= %.7f (|v|=%d)')%(r[0]/r[1],r[2])))
        if ctl:
            B=copy.deepcopy(C)
            if up: B['witnesses'][0][0]=[]; E=copy.deepcopy(C); E['x']=[C['x'][0]*100,C['x'][1]*100-C['x'][1]//5]; bad=[upper(B),upper(E)]   # drop a witness; claim a bound 0.2% smaller
            else: B['lower']=[C['lower'][0]+100,C['lower'][1]]; bad=[lower(B)]                                                              # claim a bound 1e-5 larger
            ok&=all(t is None for t in bad); print('   controls rejected:',[t is None for t in bad])
    print('ALL OK' if ok else 'SOMETHING FAILED'); return 0 if ok else 1
if __name__=="__main__": sys.exit(main(sys.argv[1:]))
