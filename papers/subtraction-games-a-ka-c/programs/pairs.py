import sys,json,time
from prover import prove_auto,exact
# Usage: python3 pairs.py out.jsonl a1,b1 a2,b2 ...
outf=sys.argv[1]; P=[tuple(map(int,x.split(','))) for x in sys.argv[2:]]
done=set()
try:
    for l in open(outf): d=json.loads(l); done.add((d['a'],d['b'],d['r']))
except FileNotFoundError: pass
out=open(outf,'a')
for a,b in P:
    h=a+b
    for r in range(h):
        if (a,b,r) in done: continue
        t=time.time(); R=prove_auto(a,b,r); R.update(a=a,b=b,r=r,sec=round(time.time()-t,2))
        if R['status']=='PROVED':
            for dq in (7,19):
                q=R['q1']+dq; c=h*q+r; l,p=exact(a,b,c)
                R.setdefault('far',[]).append(l==R['l'][0]*c+R['l'][1] and p==R['p'][0]*c+R['p'][1])
            R['U']=[list(x) for x in R['U']]; R['V']=[list(x) for x in R['V']]
        out.write(json.dumps(R)+'\n'); out.flush()
