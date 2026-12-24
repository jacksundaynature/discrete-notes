import sys,json,time
from prover import prove_auto,exact
h0,h1,part,nparts=map(int,sys.argv[1:5]); out=open(f'proof_h{h0}-{h1}_{part}.jsonl','a')
done=set()
try:
    for l in open(f'proof_h{h0}-{h1}_{part}.jsonl'): d=json.loads(l); done.add((d['a'],d['b'],d['r']))
except: pass
i=0
for h in range(h0,h1+1):
    for a in range(1,(h+1)//2):
        b=h-a
        if b%a==0 and (b//a)%2==1: continue
        i+=1
        if i%nparts!=part: continue
        for r in range(h):
            if (a,b,r) in done: continue
            t=time.time(); R=prove_auto(a,b,r)
            R.update(a=a,b=b,r=r,sec=round(time.time()-t,2))
            if R['status']=='PROVED':
                # separate check: does the formula agree with lp at larger q?
                for dq in (7,19):
                    q=R['q1']+dq; c=h*q+r; l,p=exact(a,b,c)
                    R.setdefault('far',[]).append(l==R['l'][0]*c+R['l'][1] and p==R['p'][0]*c+R['p'][1])
                R['U']=[list(x) for x in R['U']]; R['V']=[list(x) for x in R['V']]
            out.write(json.dumps(R)+'\n'); out.flush()
