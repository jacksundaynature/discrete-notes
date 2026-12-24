"""Symbolic check of the covering (with the repair after ANS-474). For each j the regions are ordered by (slope, constant) of the lower end; region i has the integer ends
  L_i(a)=ceil(l1 a+m1), H_i(a)=floor(l2 a+m2). Conditions:
 (0) every region has an unbounded range a>=a0  (1) in each region: slope of the lower end <= slope of the upper end  (2) neighbouring ends have equal slopes; the outer slopes are 0 and 1
 (3) for a in [A0,A0+2D), before empty regions are removed: L_0=0, H_last=a-1, H_i+1=L_{i+1}, H_i>=L_i-1  (D: least common multiple of all denominators)
By (2) the equations in (3) are periodic in a with period D. By (1) the widths do not decrease when a grows by D. So (3) holds for all a>=A0,
and empty regions with H_i=L_i-1 leave no gap.
Usage: python3 coversym.py k [--controls]   (--controls: removes one region at a time and expects NG)"""
import sys,json,math
from famcheck_lib import parse_region
def check(regs,k,verbose=True):
    say=print if verbose else (lambda *a:None); allr=[r for rs in regs.values() for r in rs]
    A0=max(r[0] for r in allr); D=math.lcm(*(x.denominator for r in allr for x in r[2:6]))
    for j in range(k+1):
        rs=sorted(regs.get(j,[]),key=lambda r:(r[2],r[3]))
        if not rs or any(r[1] is not None for r in rs): say('j',j,'(0) fails'); return False,A0,D
        if any(r[2]>r[4] for r in rs): say('j',j,'(1) fails'); return False,A0,D
        if any(x[4]!=y[2] for x,y in zip(rs,rs[1:])) or rs[0][2]!=0 or rs[-1][4]!=1: say('j',j,'(2) fails'); return False,A0,D
        for a in range(A0,A0+2*D):
            lo=[math.ceil(r[2]*a+r[3]) for r in rs]; hi=[math.floor(r[4]*a+r[5]) for r in rs]
            if not(lo[0]==0 and hi[-1]==a-1 and all(hi[i]+1==lo[i+1] for i in range(len(rs)-1)) and all(H>=L-1 for L,H in zip(lo,hi))):
                say('j',j,'a',a,'(3) fails',list(zip(lo,hi))); return False,A0,D
    return True,A0,D
if __name__=='__main__':
    k=int(sys.argv[1]); regs={}
    for l in open(f'fam_k{k}.jsonl'):
        d=json.loads(l)
        if d['status']=='PROVED':
            for P in d['parts']: regs.setdefault(d['j'],[]).append(parse_region(P['region']))
    ok,A0,D=check(regs,k); print('k',k,'A0',A0,'period',D,'regions',sum(map(len,regs.values())),'symbolic covering','OK' if ok else 'NG')
    if '--controls' in sys.argv:
        n=ng=0
        for j in regs:
            for i in range(len(regs[j])):
                n+=1; ng+=not check({**regs,j:regs[j][:i]+regs[j][i+1:]},k,False)[0]
        print('  controls: one region removed',n,'NG',ng)
