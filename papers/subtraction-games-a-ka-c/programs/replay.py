"""Proves all parts again from the saved templates U,V and regions, and compares with the records. The output has the windows that are unique at q=Q0+10.
Usage: python3 replay.py input.jsonl output.jsonl k"""
import sys,json
from param import *
from famcheck_lib import parse_region
import provefam
from provefam import merged_cyclic,runs_equal,expand
inp,outp,k=sys.argv[1],sys.argv[2],int(sys.argv[3])
def tup(T): return [tuple([sg[0],[(l,tuple(F)) for l,F in sg[1]]]+([tuple(sg[2])] if sg[0]=='P' else [])) for sg in T]
norm=lambda x: json.loads(json.dumps(x,default=str))
n=chk=diff=badm=0; out=open(outp,'w')
for line in open(inp):
    d=json.loads(line)
    if d['status']!='PROVED': continue
    U,V=tup(d['U']),tup(d['V'])
    for P in d['parts']:
        R=Region(*parse_region(P['region']))
        Q0,pieces=provefam.prove_region(k,d['j'],U,V,R,P['qmin'])
        m=provefam.minimality2(k,d['j'],U,V,R,P['qmin'],Q0,d['const'])
        c=sum(x for q,p in pieces for _,x in p); n+=1; chk+=c
        if (Q0,c,norm(m['l']),norm(m['p']))!=(P['Q0'],P['checks'],P['l'],P['p']): diff+=1; print('difference',d['j'],P['region'])
        if not d['const']:
            W=m['marker']; M=merged_cyclic(expand(V,Q0+10,k),R); w=len(W)
            cnt=sum(all(runs_equal(M[(i+t)%len(M)],W[t],R) for t in range(w)) for i in range(len(M))); badm+= cnt!=1
        P['marker']=str(m.get('marker'))
    out.write(json.dumps(d,default=str)+'\n'); out.flush()
print('k',k,'parts',n,'checks',chk,'differences from the records',diff,'windows not unique at q=Q0+10',badm)
