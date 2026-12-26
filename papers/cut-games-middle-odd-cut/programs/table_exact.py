# the table of Theorem 2, exactly: every record lies (on all its rays) in one range, and there p,s are the stated ones
import json,sys
R=[json.loads(l) for l in open(sys.argv[1])]
dot=lambda f,r:sum(a*b for a,b in zip(f,r))
# range = list of forms >=0 on integer points with x even, d odd ("<" turned into ">=1")
rng={'6x':([(0,-1,1)],(6,0,0),8),'10x':([(0,1,-3),(1,-2,2)],(10,0,0),16),'36x-4d+6':([(-1,2,-3),(2,-3,1)],(36,-4,6),64),
'18x':([(-2,3,-2),(3,-4,4)],(18,0,0),32),'other':([(-3,4,-5)],None,None)}
cnt={};bad=0
for r in R:
    rays=r['rays'];hit=[n for n,(c,_,_) in rng.items() if all(dot(f,q)>=0 for f in c for q in rays)]
    if len(hit)!=1: print('range not unique',r.get('sector'),r['kind'],r['sample'],hit);bad+=1;continue
    n=hit[0];cnt[n]=cnt.get(n,0)+1;_,p,s=rng[n]
    if p and (s!=r['s'] or any(dot(p,q)!=dot(r['p'],q) for q in rays)): bad+=1;print('differs',n,r['sample'])
print('records by range',cnt,'bad',bad);sys.exit(bad>0)
