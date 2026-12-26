# exact check of the covering argument in Section 5 of the paper, sectors 0..7. usage: covering.py all.jsonl
import json,sys
from sectors import base_point,inside
R=[r for r in map(json.loads,open(sys.argv[1])) if 'sector' in r];good=True
for k in range(8):
    Q,u,v=base_point(k);S=[r for r in R if r['sector']==k];c=[r for r in S if r['kind']=='cone'][0]
    rays=[tuple(t) for t in c['rays']];J=c['J'];at=lambda i,j:(Q[0]+i*u[0]+j*v[0],Q[1]+i*u[1]+j*v[1])
    ok=c['I']==0 and inside(rays,*at(0,J)) and all(any(r[2]==0 and r[0]*w[1]==r[1]*w[0] for r in rays) for w in(u,v))
    for j in range(J):
        L=[r for r in S if r['kind']=='line' and r['dir']=='u' and r['index']==j];tail=None
        for r in L:
            q=[tuple(t) for t in r['rays']];d=[t for t in q if t[2]==0]
            assert len(q)==2 and len(d)==1 and d[0][0]*u[1]==d[0][1]*u[0]
            tail=next(i for i in range(100) if inside(q,*at(i,j)))
        if tail is None: tail=next(i for i in range(100) if inside(rays,*at(i,j)))
        for i in range(tail):
            P=at(i,j)
            if P[0]>=4 and not any(inside([tuple(t) for t in r['rays']],*P) for r in R): ok=False;print('hole',k,P)
    good&=ok;print('sector',k,'base',Q,'J',J,'covered',ok)
print('all',good);sys.exit(not good)
