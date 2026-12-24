"""The finite inequalities behind the spreading lemma (paper.md, Lemma 4, cases 0 to 4), in exact integers, on the 111 cyclic packings of
data/low_density_packings.json.  Packing: Z^3 -> Z_n, x -> a.x ; for every [i,s] in "bars" a bar in direction i starts at each cell of residue s.
Tested: all i and j != i, k the third direction, both orientations of direction j, all shifts 0<=s<m, up to three values K = kappa*m, all R = 1..m.
Control: one class of bars is deleted, so the packing is no longer maximal; the bound of case 0, which uses maximality, must then fail somewhere.
usage: check_inequalities.py ../data/low_density_packings.json"""
import sys,json
from collections import Counter
def run(m,n,a0,B0,st,broken=False):
    d=[-1]*n;off0=[0]*n;bar=[-1]*n
    for b,(i,s) in enumerate(B0):
        for t in range(m):
            x=(s+t*a0[i])%n;assert d[x]<0;d[x]=i;off0[x]=t;bar[x]=b
    bad=[]
    for i in range(3):
        for j in range(3):
            if j==i: continue
            k=3-i-j
            for sg in (1,-1):       # reflect direction j
                a=list(a0);a[j]=sg*a[j];off=[(m-1-off0[x] if d[x]==j and sg<0 else off0[x]) for x in range(n)]
                W=lambda e,p:[(p+t*a[e])%n for t in range(m)]
                h=lambda e:[sum(d[x]>=0 and d[x]!=e for x in W(e,p)) for p in range(n)]
                hi=h(i);hj=h(j);Si=sum(max(0,x-1) for x in hi);Sj=sum(max(0,x-1) for x in hj)
                Bi=sum(b[0]==i for b in B0);Bj=sum(b[0]==j for b in B0)
                hit=[next((x for x in W(i,p) if d[x]>=0 and d[x]!=i),None) if hi[p]==1 else None for p in range(n)]
                c=[-1 if x is None else d[x] for x in hit]
                for K in {1,m//3,m//2} - {0}:
                    E2tot=0;nI={}
                    H=K+1;ev4=[0]*m
                    for s in range(m):
                        E=[0]*5;inj=set();pre={}
                        for p in range(n):
                            r=(p+s*a[j])%n
                            if c[p]!=j or c[r]!=k: continue
                            u=off[hit[p]];q1=hit[r];st['events']+=1
                            assert u+s>=m
                            g=1
                            while g<=m and not (d[(q1-g*a[j])%n]>=0 and d[(q1-g*a[j])%n]!=j): g+=1
                            if g>m: E[0]+=1;continue
                            q2=(q1-g*a[j])%n
                            if g<m-K: E[1]+=1
                            elif u+s-g>=m: E[2]+=1
                            elif d[q2]==k:
                                E[3]+=1;w=(p+(s-g)*a[j])%n
                                if (w,q2) in inj: bad.append('injectivity (r,q2)')
                                inj.add((w,q2))
                                if q2 in pre and pre[q2]!=p: st['q2,s do not fix p']+=1
                                pre[q2]=p
                            else: E[4]+=1;nI.setdefault(bar[q2],set()).add(q1)
                        for x in range(5): st['case%d'%x]+=E[x]
                        if E[0]>m*Bj: bad.append('missing predecessor')
                        if E[1]*K>m*Sj: bad.append('case1')
                        if E[3]>Si: bad.append('case3')
                        E2tot+=E[2];ev4[s]=E[4]
                    if E2tot>Bj*m*sum(u+s>=2*m-K for u in range(m) for s in range(m)): bad.append('case2')
                    T=sum(map(len,nI.values()))
                    if max(ev4)>m*T: bad.append('case4 p-count')
                    for R in range(1,m+1):
                        st['tests4']+=1
                        if R*sum(max(0,len(v)-(R-1)-H) for v in nI.values())>Si: bad.append('case4')
    return bad
P={(x['m'],x['n'],tuple(x['a'])):[tuple(b) for b in x['bars']] for x in json.load(open(sys.argv[1]))};st=Counter();fail=0
for (m,n,a),B in sorted(P.items()):
    S={(s+t*a[i])%n for i,s in B for t in range(m)}
    assert len(S)==m*len(B) and all(any((x+t*q)%n in S for t in range(m)) for q in a for x in range(n)),'not a maximal packing'
    f=run(m,n,a,B,st)
    if f: fail+=1;print('FAIL',m,n,a,Counter(f))
rh=[len(B)*m*m/n for (m,n,a),B in P.items()]
print('packings',len(P),'m',sorted({x[0] for x in P}),'m*density from %.3f to %.3f'%(min(rh),max(rh)),'packings with a failure',fail);print(dict(st))
st2=Counter();cf=Counter()
for (m,n,a),B in sorted(P.items()):
    if len(B)<3: continue
    for q in range(len(B)): cf.update(set(run(m,n,a,B[:q]+B[q+1:],st2)))
print('control (one class of bars deleted): number of violating cases',dict(cf))
sys.exit(0 if fail==0 and len(P)==111 and cf['missing predecessor']>0 and set(cf)=={'missing predecessor'} else 1)
