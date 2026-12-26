import json,random,sys,copy
from survey import G
from check2 import check,Bad
from sweep import inside
recs=[r for r in map(json.loads,open(sys.argv[1])) if 'sector' in r]; random.seed(20261226)
ev=lambda f,x,d:f[0]*x+f[1]*d+f[2]
# (a) coverage of every (x,d), d/x<8/9, 4<=x<=600, by a record (cone membership)
miss=0;cnt=0;use={}
for x in range(4,601,2):
    for d in range(1,x,2):
        if 9*d>=8*x: break
        cnt+=1
        hit=[i for i,r in enumerate(recs) if inside([tuple(q) for q in r['rays']],x,d)]
        if not hit: miss+=1;print('uncovered',x,d)
        else: use.setdefault(hit[0],[]).append((x,d))
print('(a) points',cnt,'uncovered',miss)
# (b) tables against the definition (cut.cpp), with random extra cut numbers, n up to min(2p+30,900)
bad=t=ext=0
for i,L in use.items():
    r=recs[i]; S=sorted(L)[:2]+random.sample(L[:60],min(2,len(L[:60])))
    for x,d in S:
        if x>50: continue
        y=3*x-d;p=ev(r['p'],x,d);N=min(2*p+30,900);tab={}
        for (v,q),l,h in r['windows']:
            for e in range(ev(l,x,d),ev(h,x,d)+1,2): tab[e]=v
        assert sorted(tab)==list(range(p))
        pred=[tab[e%p]+r['s']*(e//p) for e in range(N)]
        ex=[c for c in range(x+1,5*x) if (c%2==0 or c>y) and random.random()<.15]
        for C in ([1,x,y],[1,x,y]+ex):
            t+=1;ext+=len(C)>3
            if G(N,*C)!=pred: bad+=1;print('MISMATCH',x,y,C)
print('(b) sequences compared with the definition',t,'of which with extra cuts',ext,'mismatches',bad)
# (c) controls: damaged tables and wrong rules must be rejected
acc=n=0
for r in recs:
    for _ in range(4):
        q=copy.deepcopy(r);W=q['windows'];i=random.randrange(len(W));j=random.randrange(len(W));m=random.randrange(3)
        if m==0:
            if W[i][0][0]==W[j][0][0]: continue
            W[i][0][0],W[j][0][0]=W[j][0][0],W[i][0][0]
        elif m==1:   # move the border between two consecutive windows of one parity
            nx=[w for w in W if w[1]==[W[i][2][0],W[i][2][1],W[i][2][2]+2]]
            if not nx or nx[0][0][0]==W[i][0][0]: continue
            W[i][2][2]+=2;nx[0][1][2]+=2
        else: q['s']*=2
        n+=1
        try: check(q);acc+=1;print('ACCEPTED damaged',r['kind'],r['sample'],m,i,j)
        except Bad: pass
    for dy in (2,-2):
        n+=1
        try: check(r,dy=dy);acc+=1;print('accepted with y shifted by',dy,r.get('sector'),r['kind'],r['sample'])
        except Bad: pass
print('(c) controls',n,'accepted',acc)
sys.exit(miss>0 or bad>0 or acc>0)
