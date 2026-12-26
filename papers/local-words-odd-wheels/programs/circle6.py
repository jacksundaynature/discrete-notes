"""Labelled graphs of 2-uniform words on n<=6 letters (R^2), against word count."""
import itertools,math
def matchings(free):
    if not free: yield []; return
    a=free[0]
    for i in range(1,len(free)):
        for m in matchings(free[1:i]+free[i+1:]): yield [(a,free[i])]+m
for n in range(1,7):
    P=list(itertools.combinations(range(n),2)); shapes=set()
    for m in matchings(list(range(2*n))):
        g=frozenset((i,j) for i,j in P if (m[i][0]<m[j][0]<m[i][1])!=(m[i][0]<m[j][1]<m[i][1]))
        shapes.add(g)
    found=set()
    for g in shapes:
        for p in itertools.permutations(range(n)):
            found.add(frozenset(tuple(sorted((p[i],p[j]))) for i,j in g))
    words=math.factorial(2*n)//2**n
    matching_graphs=sum(1 for g in found if all(sum(v in e for e in g)==1 for v in range(n)))
    print(f"n={n}: |R^2_n|={len(found)} of {2**len(P)} graphs; words {words}; n^(2n)={n**(2*n)}; perfect matchings {matching_graphs}",flush=True)
