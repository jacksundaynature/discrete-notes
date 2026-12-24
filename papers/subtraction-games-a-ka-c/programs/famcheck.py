# compares the formulas in fam_k*.jsonl with lp.c
import json,sys,re,math
from fractions import Fraction as Fr
from prover import exact
k=int(sys.argv[1]);amax=int(sys.argv[2])
F=[json.loads(l) for l in open(f'fam_k{k}.jsonl')]
def parse_region(s):
    m=re.match(r"a∈\[(\d+),(∞|\d+)\], (\S+)a\+(\S+) ≤ s ≤ (\S+)a\+(\S+)",s)
    a0=int(m.group(1)); ah=None if m.group(2)=='∞' else int(m.group(2))
    return a0,ah,Fr(m.group(3)),Fr(m.group(4)),Fr(m.group(5)),Fr(m.group(6))
def ev(F,a,s): return F[0]*a+F[1]*s+F[2]
n=bad=0;cover={}
for d in F:
    if d['status']!='PROVED': continue
    j=d['j']
    for P in d['parts']:
        a0,ah,l1,m1,l2,m2=parse_region(P['region'])
        for a in range(a0,(ah or amax)+1):
            for s in range(math.ceil(l1*a+m1),math.floor(l2*a+m2)+1):
                cover[(a,j,s)]=cover.get((a,j,s),0)+1
                for q in range(P['qmin'],P['qmin']+4):
                    c=(k+1)*a*q+j*a+s; L,p=exact(a,k*a,c)
                    al,G=P['l']; Lf=al*c+ev(G,a,s)
                    pf=ev(P['p'][1],a,s) if P['p'][0]=='const' else P['p'][1]*c+ev(P['p'][2],a,s)
                    n+=1
                    if (L,p)!=(Lf,pf): bad+=1; print('NG',a,j,s,q,(L,p),(Lf,pf))
print('comparisons',n,'differences',bad)
# covering: for a>=amin, is every (j,s) covered exactly once?
amin=max(parse_region(P['region'])[0] for d in F if d['status']=='PROVED' for P in d['parts'])
miss=[(a,j,s) for a in range(amin,amax+1) for j in range(k+1) for s in range(0,a) if cover.get((a,j,s),0)!=1]
print('a0 =',amin,'(a,j,s) not covered or covered twice:',miss[:20],len(miss))
