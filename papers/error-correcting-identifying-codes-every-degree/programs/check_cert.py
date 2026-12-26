"""Checks cert.json from the definitions; standard library only, no code shared with the searches.
A cell (R,P,e,c) has a pattern (period P = 5k) and one or two gadgets.  Gadget i has W_i columns, the first e_i of them with a
kept rung, and a patch, given by its positions on a cycle with m_i columns whose columns W_i..m_i-1 are periodic.  The prism
is: W_1 columns, n_1 periodic columns, (W_2 columns, n_2 periodic columns).  The number of periodic columns before a gadget
is congruent to m_i-W_i mod k, as on its own cycle.  The last periodic region is so long that its core J, the region without D positions at
each end, has length >= 2D+P.  Checked on this cycle:
 1. every short set has 3 or 4 elements inside an arc of at most D positions (at most D-1 steps); the number of 4-sets is rho = sum(need) mod 3;
 2. u is in need(u) = R (deg_H u = 3) or R+1 (deg_H u = 2) of them;
 3. two triples share at most 1 element, a triple and a 4-set or two 4-sets at most 2;
 4. |T_u ^ A| >= 3 for every closed neighbourhood T_u and short set A, |T_u ^ T_v| >= 3 for all detectors u != v;
 5. each T_u lies in an arc of at most 6 positions;
 6. J meets no patch set, and every translate of the pattern by a multiple of P (from the start of the region) that meets J is present.
Finally the coverage: all e, all m mod k, and all (d mod 3, t mod 4) by the residues in Simpson's theorem.
usage: check_cert.py [cert.json]"""
import sys,json
from itertools import combinations
def graph(kept,m):
    ids={};n=0
    for i in range(m):
        for x in ('a','b','r','p','q'):
            if x=='r' and i in kept:continue
            ids[x,i]=n;n+=1
    E=[]
    for i in range(m):
        j=(i+1)%m
        E+=[(ids['a',i],ids['b',i])] if i in kept else [(ids['a',i],ids['r',i]),(ids['b',i],ids['r',i])]
        E+=[(ids['a',i],ids['p',i]),(ids['p',i],ids['a',j]),(ids['b',i],ids['q',i]),(ids['q',i],ids['b',j])]
    nb=[{v} for v in range(n)]
    for x,y in E:assert y not in nb[x];nb[x].add(y);nb[y].add(x)
    return n,nb,ids
def arc(A,s):          # number of steps from the first to the last element in a shortest arc; the arc has one position more
    B=sorted(A);return s-max((B[(i+1)%len(B)]-B[i])%s for i in range(len(B)))
def check(C):
    R,P,G=C['R'],C['P'],C['gadgets'];D=R+4;k=P//5;assert P in (5,15) and 1<=len(G)<=2 and sum(g['e'] for g in G)==C['e']
    kept=set();col=0;lay=[]
    for i,g in enumerate(G):
        assert 0<=g['e']<=g['W']<g['m'];kept|={col+x for x in range(g['e'])}
        nxt=G[(i+1)%len(G)];n=7 if i<len(G)-1 else -(-(4*D+P)//5)      # columns of the region after gadget i
        while (n-(nxt['m']-nxt['W']))%k:n+=1
        lay.append((col,col+g['W'],col+g['W']+n));col+=g['W']+n
    m=col;assert m%k==C['c']
    s,T,ids=graph(kept,m);assert s==5*m-C['e'];pos=lambda c:s if c==m else ids['a',c]
    S=[];F=[]
    for t in C['pattern']:x,y,z=t;assert 0<=x<P and x<y<z<x+D
    for (c0,c1,c2) in lay:
        for x,y,z in C['pattern']:
            for b in range(pos(c1),pos(c2)-z,P):S.append(frozenset((b+x,b+y,b+z)))
    npat=len(S)
    for g,(c0,c1,c2) in zip(G,lay):
        s0=5*g['m']-g['e'];p0=5*g['W']-g['e'];mid=p0+(s0-p0)//2
        sh=lambda x:(pos(c0)+(x if x<mid else x-s0))%s
        for t in g['triples']:assert all(0<=x<s0 for x in t);S.append(frozenset(map(sh,t)))
        for t in g['fours']:assert all(0<=x<s0 for x in t);F.append(frozenset(map(sh,t)))
    J0,J1=pos(lay[-1][1])+D,s-D;assert J1-J0>=2*D+P
    for A in S[npat:]+F:assert all(not J0<=x<J1 for x in A),'patch set meets the core'
    assert all(len(A)==3 for A in S) and all(len(A)==4 for A in F),'sizes'
    assert all(arc(A,s)<D for A in S+F),'arc'
    assert all(arc(t,s)<=5 for t in T),'neighbourhood arc'
    deg=[0]*s
    for A in S+F:
        for x in A:deg[x]+=1
    need=[R if len(T[u])==4 else R+1 for u in range(s)]
    assert deg==need,'degrees'
    rho=sum(need)%3;assert len(F)==rho,'number of 4-sets'
    at=[[] for _ in range(s)];X=S+F
    for i,A in enumerate(X):
        for x in A:at[x].append(i)
    for l in at:
        for i,j in combinations(l,2):
            c=len(X[i]&X[j]);assert c<=(1 if i<len(S) and j<len(S) else 2),'two traces'
    for u in range(s):
        assert len(T[u]) in (3,4)
        for i in {i for x in T[u] for i in at[x]}:assert len(T[u]^X[i])>=3,'detector and trace'
        for v in range(u):assert len(T[u]^T[v])>=3,'two detectors'
    return s,rho
def main(f):
    cert=json.load(open(f));got={};smax=0;bad=0
    for C in cert:
        key=(C['R'],C['e'],C['c'])
        try:s,rho=check(C)
        except AssertionError as x:print('FAILED',key,x);bad+=1;continue
        assert got.setdefault(C['R'],C['P'])==C['P'];got[key]=1;smax=max(smax,s)
    full=[R for R in sorted({C['R'] for C in cert}) if R in got and all((R,e,c) in got for e in range(5) for c in range(got[R]//5))]
    print('cells checked',len(cert)-bad,'failed',bad,'largest cycle',smax,'complete R:',full)
    dmin=0;ok=smax<=152          # Lemma 2 is stated for s >= 152
    for r in range(3):
        for tm in range(4):          # t = (d-3-r)/3 mod 4;  t' = t-j, R = r+3j, D = R+4
            c=[]
            for R in full:
                if R%3==r:
                    j=(R-r)//3;D=R+4
                    if (tm-j)%4 in ((0,1) if D%2 else (0,3)):c.append((R+3+3*(2*D-1),R))
            if not c:print('NOT COVERED: d = %d mod 3, t = %d mod 4'%(r,tm));ok=False;continue
            dmin=max(dmin,min(c)[0]);print(f'd = {r} mod 3, t = {tm} mod 4: R = {min(c)[1]}, d >= {min(c)[0]}')
    ok=ok and not bad;print('ALL COVERED for d >=' if ok else 'NOT ALL COVERED',dmin if ok else '');return 0 if ok else 1
if not __debug__:sys.exit('run without -O: the checks are assert statements')
if __name__=='__main__':sys.exit(main(sys.argv[1] if len(sys.argv)>1 else '../data/cert.json'))
