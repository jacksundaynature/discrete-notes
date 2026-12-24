"""Checks the windows (repair after ANS-474). For each part in which p is linear in c, the saved window W (w runs), at q*=Q0+10,
 (i) occurs exactly once in the cyclic word, (ii) each block with growing exponent is repeated at least w+2 times, (iii) each such block has at least two different letters.
Then W is unique for all q>=q*. For q_min<=q<q* the existence of a unique window at each q (minimality2) is enough.
In addition it counts at q*+1..q*+15. Usage: python3 check_markers.py k [file]"""
import sys,json,ast
from param import *
from famcheck_lib import parse_region
from provefam import merged_cyclic,runs_equal,expand
k=int(sys.argv[1]); f=sys.argv[2] if len(sys.argv)>2 else f'fam_k{k}.jsonl'
tup=lambda T:[tuple([sg[0],[(l,tuple(F)) for l,F in sg[1]]]+([tuple(sg[2])] if sg[0]=='P' else [])) for sg in T]
def count(V,W,q,R):
    M=merged_cyclic(expand(V,q,k),R); return sum(all(runs_equal(M[(i+t)%len(M)],W[t],R) for t in range(len(W))) for i in range(len(M)))
n=b1=b2=b3=b4=0
for line in open(f):
    d=json.loads(line)
    if d['status']!='PROVED' or d['const']: continue
    V=tup(d['V'])
    for P in d['parts']:
        R=Region(*parse_region(P['region'])); W=ast.literal_eval(P['marker']); q=P['Q0']+10; n+=1
        b1+=count(V,W,q,R)!=1
        G=[sg for sg in V if sg[0]=='P' and sg[2][0]>0]
        b2+=any(sg[2][0]*q+sg[2][1]<len(W)+2 for sg in G); b3+=any(len({l for l,_ in sg[1]})<2 for sg in V if sg[0]=='P')
        b4+=any(count(V,W,x,R)!=1 for x in range(q+1,q+16))
print(f'k {k} parts (p linear) {n}  (i) not unique {b1}  (ii) too few repetitions {b2}  (iii) one-letter blocks {b3}  extra (q*+1..q*+15) {b4}')
