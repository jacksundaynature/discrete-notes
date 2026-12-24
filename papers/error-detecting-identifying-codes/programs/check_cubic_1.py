"""checker 1 (sets): the graphs in ../data/cubic_graphs.json are simple, cubic, connected, and V minus non_detectors is a DET:IC with |S|<3n/4.
Controls: deleting any one detector, and swapping any one non-detector with an adjacent detector, is reported."""
import json,sys
bad=0
for g in json.load(open('../data/cubic_graphs.json')):
    n=g['n'];A=[set() for _ in range(n)]
    for u,v in g['edges']:assert u!=v and v not in A[u];A[u].add(v);A[v].add(u)
    seen={0};todo=[0]
    while todo:
        for w in A[todo.pop()]-seen:seen.add(w);todo.append(w)
    def ok(S):
        N=[(A[v]|{v})&S for v in range(n)];return min(map(len,N))>=2 and all(max(len(N[u]-N[v]),len(N[v]-N[u]))>=2 for u in range(n) for v in range(u))
    U=set(g['non_detectors']);S=set(range(n))-U
    r=(all(len(a)==3 for a in A),len(seen)==n,ok(S),4*len(S)<3*n,25*len(S)>=18*n);c=sum(ok(S-{z}) for z in S)
    print('n',n,'edges',len(g['edges']),'detectors',len(S),'cubic, connected, DET:IC, below 3n/4, at least 18n/25:',r,'| still valid after one deletion:',c,'| after one swap:',sum(ok((S|{x})-{y}) for x in U for y in A[x]&S));bad+=(not all(r)) or c>0
sys.exit(bad>0)
