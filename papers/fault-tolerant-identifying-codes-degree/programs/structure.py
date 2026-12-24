"""equality case: the graph induced by the detectors, for data/extremal.json, the 50-vertex graph of 051 and the 50-vertex graph in trureturing's Lean file"""
import json,os,sys
from collections import Counter
def comp(H):
    seen=set();out=[]
    for s in H:
        if s in seen:continue
        c=[s];seen.add(s)
        for x in c:
            for y in H[x]:
                if y not in seen:seen.add(y);c.append(y)
        out.append(c)
    return out
def look(k,A,S,D):
    H={v:A[v]&S for v in S};x=Counter(len(A[v]&S) for v in A if v not in S);C=Counter();ok=all(len(A[v])==D for v in S)
    for c in comp(H):
        dg=Counter(len(H[v]) for v in c);e=sum(len(H[v]) for v in c)//2
        if k=='RED':ok&=len(c)==4 and dg=={3:1,1:3}
        if k=='ERR':ok&=set(dg)<={2,3} and all(len(H[a])!=len(H[b]) for a in c for b in H[a])
        if k=='DET':
            hi=[v for v in c if len(H[v])==3];ok&=dg[1]==dg[2]==dg[3]>=3 and sum(dg.values())==3*dg[3] and all(sorted(len(H[w]) for w in H[v])==[1,2,2] for v in hi) and all(len(H[w])==3 for v in c if len(H[v])==2 for w in H[v]) and e==len(c)
        C[len(c)]+=1
    if k=='DET':
        T=[frozenset((A[v]|{v})&S) for v in A];P=[t for t in T if len(t)==2];ok&=sum(P and [len(t) for t in P])==len(S)==len(set().union(*P)) and set(x)<={2,3}
    if k=='RED':ok&=set(x)=={2}
    if k=='ERR':ok&=set(x)=={3}
    return ok,dict(C),dict(x)
bad=0
for g in json.load(open('data/extremal.json')):
    A={v:set() for v in range(g['n'])}
    for u,v in g['edges']:A[u].add(v);A[v].add(u)
    r=look(g['kind'],A,set(range(g['s'])),g['d']);bad+=not r[0]
    if g['d']<5:print(g['kind'],'d',g['d'],'structure as in the theorem',r[0],'component sizes',r[1],'detectors seen by non-detectors',r[2])
print('extremal.json: exceptions',bad)
g=json.load(open('data/graph50_051.json'));A={v:set() for v in range(50)}
for u,v in g['edges']:A[u].add(v);A[v].add(u)
r=look('DET',A,set(range(50))-set(g['non_detectors']),3);print('051, 50 vertices',r);bad+=not r[0]
F='data/graph50_trureturing.json'
if os.path.exists(F):
    A={int(k):set(v) for k,v in json.load(open(F)).items()};r=look('DET',A,set(range(14,50)),3);print('trureturing, 50 vertices',r);bad+=not r[0]
else:print('trureturing, 50 vertices: SKIPPED, the file is not part of this folder (see README.md)')
sys.exit(bad>0)
