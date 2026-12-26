"""Second program for the known sets: one-dimensional quotient, from the definition."""
from fractions import Fraction as Q
K=[(a,b) for a in(-1,0,1) for b in(-1,0,1) if (a,b)!=(0,0)]; T=[(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)]
tri=[(0,0),(2,0),(4,0),(6,0),(1,1),(3,1),(4,1),(6,1),(1,2),(6,2),(0,3),(1,3),(3,3),(4,3),(5,3),(3,4),(6,4),(1,5),(2,5),(4,5),(5,5),(6,5),(1,6),(3,6)]
king=[(x,0) for x in map(int,"0 1 5 7 9 11 14 17 18 21 24 26 28 30 34 35 38 39 41 45 47 48".split())]
def ok(nb,red,S,F):
    det=lambda p: red(p) in S
    def r(u): return {} if u is None else {**{(u[0]+a,u[1]+b):1 for a,b in nb if det((u[0]+a,u[1]+b))},**({u:2} if det(u) else {})}
    for u in F:
        a=r(u)
        if len(a)<3: return False
        for i in range(-3,4):
            for j in range(-3,4):
                if (i,j)!=(0,0):
                    b=r((u[0]+i,u[1]+j))
                    if sum(a.get(k)!=b.get(k) for k in set(a)|set(b))<3: return False
    return True
for n,nb,red,S,F in [("TRI",T,lambda p:(p[0]%7,p[1]%7),tri,[(x,y) for x in range(7) for y in range(7)]),("KING",K,lambda p:((p[0]-16*p[1])%51,0),king,[(x,0) for x in range(51)])]:
    S=set(S); print(n,Q(len(S),len(F)),ok(nb,red,S,F),'single deletions accepted:',sum(ok(nb,red,S-{s},F) for s in S))
