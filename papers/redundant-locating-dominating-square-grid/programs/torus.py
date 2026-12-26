"""Exact search on small tori. Standard library, Python 3.8+."""
from itertools import combinations
from functools import lru_cache
import sys

def solve(m,n):
    vertices = list(range(m*n))
    def cross(v):
        j,i = divmod(v,m)
        return {((j+b)%n)*m+(i+a)%m for a,b in [(0,0),(0,1),(0,-1),(1,0),(-1,0)]}
    # Disjoint crosses are separated by double domination.
    requirements = set()
    for v in vertices:
        requirements.add(frozenset(cross(v)))
        for u in range(v):
            if cross(v) & cross(u):
                requirements.add(frozenset((cross(v)^cross(u))|{v,u}))
    tests = [[] for j in range(n)]
    for support in requirements:
        tests[max(support)//m].append(sum(1<<i for i in support))
    for group in tests:
        group.sort(key=lambda mask:bin(mask).count("1"))

    def valid(mask,group):
        for t in group:
            hit = mask&t
            if not hit or not hit&(hit-1):
                return False
        return True

    # The necessary cross constraints for the middle row of three consecutive rows.
    @lru_cache(None)
    def next_rows(a,b):
        choices = []
        for c in ordered:
            if all(((a>>i)&1)+((c>>i)&1)+sum((b>>((i+j)%m))&1 for j in [-1,0,1])>=2
                   for i in range(m)):
                choices.append(c)
        return choices

    size = {r:bin(r).count("1") for r in range(1<<m)}
    ordered = sorted(size,key=size.get)
    def orbit(row):
        return {sum(((row>>i)&1)<<((s*i+j)%m) for i in range(m))
                for j in range(m) for s in (1,-1)}
    roots = [r for r in ordered if r==min(orbit(r))]
    def extend(rows,mask,left,low):
        j = len(rows)
        if j==n:
            return mask if left==0 else None
        choices = next_rows(*rows[-2:]) if j>=2 else ordered
        for r in choices:
            if size[r]<low:
                continue
            if size[r]>left-(n-j-1)*low:
                break
            new = mask | (r<<(j*m))
            if valid(new,tests[j]):
                answer = extend(rows+[r],new,left-size[r],low)
                if answer is not None:
                    return answer
        return None

    for k in range((7*m*n+15)//16,m*n+1):
        for first in roots:
            if size[first]*n>k:
                break
            found = extend([first],first,k-size[first],size[first])
            if found is not None:
                if not valid(found,[t for group in tests for t in group]):
                    raise ValueError("witness")
                return k,format(found,"0%db"%(m*n))[::-1]
    raise ValueError("full set failed")

if __name__=="__main__":
    cap = int(sys.argv[1]) if len(sys.argv)>1 else 36
    for m in range(3,7):
        for n in range(m,cap//m+1):
            print(m,n,*solve(m,n),flush=True)
