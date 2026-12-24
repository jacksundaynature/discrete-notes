"""independent check (bit masks, all pairs of vertices, no import from this folder): detectors are the vertices 0..s-1."""
import json,sys
pc=lambda x:bin(x).count('1');bad=0;ctl=0;rng={}
for g in json.load(open('data/extremal.json')):
    n,d,s,k=g['n'],g['d'],g['s'],g['kind'];N=[1<<v for v in range(n)];E=set()
    for u,v in g['edges']:assert u!=v and (u,v) not in E and (v,u) not in E;E.add((u,v));N[u]|=1<<v;N[v]|=1<<u
    def ok(S):
        M=[x&S for x in N];lo={'RED':2,'DET':2,'ERR':3}[k]
        if any(pc(x)<lo for x in M):return False
        for u in range(n):
            for v in range(u):
                a,b=pc(M[u]&~M[v]),pc(M[v]&~M[u])
                if (k=='RED' and a+b<2) or (k=='DET' and a<2 and b<2) or (k=='ERR' and a+b<3):return False
        return True
    S=(1<<s)-1;con,old=1,0
    while con!=old:
        old=con
        for v in range(n):
            if con>>v&1:con|=N[v]
    p,q={'RED':(4,2*d+1),'DET':(18,6*d+7),'ERR':(15,5*d+3)}[k]
    r=(all(pc(x)==d+1 for x in N),con==(1<<n)-1,ok(S),s*q==p*n);c=ok(S&~1);bad+=not all(r) or c;rng.setdefault(k,[]).append((d,n))
    if not all(r) or c:print('PROBLEM',k,d,n,r,c)
for k,v in rng.items():print(k,'degrees',[x[0] for x in v],'orders',[x[1] for x in v])
print('regular, connected, valid, bound attained, control fails: problems',bad);sys.exit(bad>0)
