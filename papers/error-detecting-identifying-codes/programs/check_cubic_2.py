"""checker 2 (bit masks, written separately from checker 1): fails if some vertex has fewer than two detectors in its closed neighbourhood, or if some pair u,v has
at most one detector in N[u]-N[v] and at most one in N[v]-N[u].  Also builds the cyclic covers with 22m and 50m vertices, m=1..6 (voltage 1 on one edge), and checks them."""
import json,sys
pc=lambda x:bin(x).count('1')
def test(n,E,S):
    N=[1<<v for v in range(n)];deg=[0]*n
    for u,v in E:N[u]|=1<<v;N[v]|=1<<u;deg[u]+=1;deg[v]+=1
    s=sum(1<<v for v in S);M=[x&s for x in N];con=1;old=0
    while con!=old:
        old=con
        for v in range(n):
            if con>>v&1:con|=N[v]
    return set(deg)=={3} and all(pc(x)==4 for x in N) and len({frozenset(e) for e in E})==len(E)==3*n//2,con==(1<<n)-1,all(pc(x)>=2 for x in M) and not any(pc(M[u]&~M[v])<=1 and pc(M[v]&~M[u])<=1 for u in range(n) for v in range(u))
bad=0
for g in json.load(open('../data/cubic_graphs.json')):
    n=g['n'];E=[tuple(e) for e in g['edges']];U=set(g['non_detectors'])
    e0=E[-1]
    for m in range(1,7):
        F=[(u+n*i,v+n*((i+((u,v)==e0))%m)) for i in range(m) for u,v in E];S=[v+n*i for v in range(n) if v not in U for i in range(m)]
        r=test(n*m,F,S);print('n',n*m,'detectors',len(S),'simple cubic, connected, DET:IC:',r);bad+=not all(r)
    r=test(n,E,[v for v in range(n) if v not in U][1:]);print('  control, one detector removed:',r);bad+=r[2]
sys.exit(bad>0)
