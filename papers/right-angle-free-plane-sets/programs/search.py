"""Independent exact search in Python (plain backtracking, translation normalisation only: E contains (0,0)).
usage: python3 search.py q type n  -> prints a set of size n or NONE.  Only for small q (<= 9)."""
import sys,itertools
from field import GF
from verify import form,right_angles,vsub
q=int(sys.argv[1]);typ=sys.argv[2];n=int(sys.argv[3]);F=GF(q);B=form(F,typ)
P=[(a,b) for a in F.els for b in F.els]
idx={p:i for i,p in enumerate(P)}
def ra(X,Y,Z): return B(vsub(F,Y,X),vsub(F,Z,X))==F.zero
N=len(P)
bad={}  # frozenset pair -> set of third points making a right angle
for i in range(N):
    for j in range(i+1,N):
        s=set()
        for k in range(N):
            if k!=i and k!=j:
                X,Y,Z=P[i],P[j],P[k]
                if ra(X,Y,Z) or ra(Y,X,Z) or ra(Z,X,Y): s.add(k)
        bad[(i,j)]=s
nodes=0
def rec(S,cand):
    global nodes; nodes+=1
    if len(S)==n: return S
    cand=list(cand)
    while len(S)+len(cand)>=n:
        x=cand.pop(0)
        nc=[y for y in cand if all(y not in bad[(min(x,s),max(x,s))] for s in S)]
        r=rec(S+[x],nc)
        if r: return r
    return None
S0=[idx[(F.zero,F.zero)]]
r=rec(S0,[i for i in range(N) if i!=S0[0]])
if r:
    E=[P[i] for i in r]; print('q',q,typ,'n',n,'FOUND',E,'check',len(right_angles(F,B,E)))
else: print('q',q,typ,'n',n,'NONE nodes',nodes)
