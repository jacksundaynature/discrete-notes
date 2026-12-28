"""Integer interpolation checks for the internal chain inequalities."""
from itertools import combinations, product
from check import require

def audit(m):
    R = 100*m*m
    D = 10**60 * R**m
    # For e, f, g the coordinate unit vectors, multiply thresholds by
    # (R**m-1)*D**4. Accumulate the three weighted power sums.
    x = y = z = 0
    bounds = []
    for i in range(m):
        def threshold(s):
            return x*D**4 + y*D**2*s + z*s*s
        lo = threshold(i)
        step = (R-1)*R**i
        x += step
        y += step*i
        z += step*i*i
        bounds.append((lo,threshold(i)))
    best = 0
    for i,j,k in combinations(range(m),3):
        den = (j-i)*(k-i)*(k-j)
        for a,b,c in product(bounds[i],bounds[j],bounds[k]):
            u,v,w = a*(k-j), -b*(k-i), c*(j-i)
            h = [u*(r-j)*(r-k)+v*(r-i)*(r-k)+w*(r-i)*(r-j) for r in range(m)]
            count = sum(h[r-1] <= den*bounds[r-1][1] and h[r] >= den*bounds[r][0]
                        for r in range(1,m))
            best = max(best,count)
    return best

for m in (3,4,6,10,20,40):
    best = audit(m)
    require(best == min(m-1,3))
    print(m,best)
