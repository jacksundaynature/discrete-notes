"""Use two separated groups of Y progressions to cover the starting interval."""
from math import isqrt
from intervals import sums, merge


def pools(a, t, z):
    B = a-1
    rows = [set() for _ in range(10)]
    # Precompute the progressions of Y at each X, clipped to the search range.
    for h in [t,t+1,t+14,t+15]:
        n = B-h
        center = (z+4*a*n)//h
        choices = {y: set() for y in range(center-100, center+101)}
        for i in range(t, B):
            if i*(i+1)>10*a-2:
                break
            for w in range(i+1, min(i+9, B, (10*a-2)//i)+1):
                x = i*w-a+2
                if x < a:
                    continue
                for j in range(max(t, (center-99+B*(i-1)+x+i-2)//(x+i-1)), B):
                    low = j*x-1-(B-j)*(w-1)
                    if low > center+100:
                        break
                    high = j*x-1-(B-j)*(i-1)
                    start = max(low, center-100)
                    start += (low-start) % (w-i)
                    for y in range(start, min(high, center+100)+1, w-i):
                        choices[y].add(x)
        for y, xs in choices.items():
            band = sums(xs, n, a%2)
            if band:
                low, high, step = band
                for e in range(10):
                    target = h*y+1-z-e
                    if low <= target <= high and (target-low)%step == 0:
                        rows[e].add(y)
    return rows


def bridge(ys,n):
    best=None
    for b in range(2):
        starts={x for x in ys if x%2==b}
        for k in range(1,101):
            starts={v for v in starts if v+2*k in ys}
            if not starts:
                break
            if 2*k*n >= max(starts)-min(starts):
                pair=(n*min(starts),n*(max(starts)+2*k),2)
                if not best or pair[1]-pair[0]>best[1]-best[0]:
                    best=pair
                break
    return best


def initial(a, t, z):
    B = a-1
    margin = 14*t+6
    common = [(z, 2*t*z)]
    for e, ys in enumerate(pools(a, t, z)):
        unions = [[], []]
        band=bridge(ys,B-2*t-1)
        if not band:
            return []
        p,q=band[0]//(B-2*t-1),band[1]//(B-2*t-1)
        alt=next((x for x in ys if (x-p)%2),None)
        for j in range(t,2*t+1):
            top=j*(z+e)-1
            for b in (0,1):
                v=p if (top-b-(B-j)*p)%2==0 else alt
                if v is not None:
                    unions[b].append((top-v-(B-j-1)*q+margin,top-v-(B-j-1)*p-margin))
        for row in unions:
            common = merge((max(l,p), min(u,q)) for l,u in common for p,q in merge(row))
    return common


def check(a):
    t=isqrt(4*a-1)-2
    z=14*a*a
    for l,u in initial(a,t,z):
        if 2*t*(t*z-l)>=(a-1-t)*z and u>=t*z:
            return
    raise ValueError(a)


if __name__ == "__main__":
    for a in range(351,1424):
        check(a)
    print("parameters:", 1424-351)
