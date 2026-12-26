"""Blocks whose triples have span < D (blocks may be longer than D).  usage: span.py KIND A D steps seeds"""
import sys,random,json
from cert import local,solve
from cert import types as types0
k,A,D,steps,seeds,J=sys.argv[1],*map(int,sys.argv[2:7])
u0=9 if k=='DET:IC' else 15
def types(k,A):
    for T in types0(k,A):
        if T[2]:T=T[:3]+(T[3]+J*u0,)+T[4:]
        yield T
# largest distance of a forbidden pair inside the blocks
mf=0;out=[];bad=[]
for T in types(k,A):
    _,r,first,L,e,single=T;need,fb=local(k,L,e,r,single)
    mf=max([mf]+[abs(x-y) for x in range(L) for y in fb[x] if y!=x])
    ans=None
    for sd in range(seeds):
        ans=solve(need,fb,random.Random(sd),steps,D)
        if ans:break
    if ans is None:bad.append(T[1:])
    else:out.append([list(T),ans[0],ans[1]])
print(k,'A',A,'D',D,'J',J,'largest forbidden distance',mf,'types',len(out)+len(bad),'unsolved',len(bad),bad[:6],flush=True)
if not bad:json.dump(out,open('../out/blocks_%s_D%d_J%d.json'%(k.replace(':','_'),D,J),'w'))
