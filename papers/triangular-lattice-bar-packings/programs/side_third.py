"""Independent finite search directly on clipped bars and empty windows.
No label condition or Fibonacci lower bound is used by the search.
"""
import sys, time, resource, json
from functools import lru_cache

def solve(k):
    started = time.perf_counter()
    cells = [(x,y) for y in range(1,k) for x in range(k+y)]
    index = {p:i for i,p in enumerate(cells)}
    heights = [p[1] for p in cells]
    fixed = {(x,0) for x in range(k)}
    masks = set()
    for x,y in cells:
        for dx,dy in ((1,0),(0,1),(1,1)):
            for offset in range(k):
                points = [(x+(j-offset)*dx,y+(j-offset)*dy) for j in range(k)]
                if any(p in fixed for p in points):
                    continue
                mask = sum(1<<index[p] for p in points if p in index)
                masks.add(mask)
    windows = [sum(1<<index[(x+j,y)] for j in range(k))
               for y in range(1,k) for x in range(y+1)]
    choices = [tuple(b for b in masks if b&w) for w in windows]
    rays = [sum(1<<index[(x+dx*y,y)] for y in range(1,k))
            for x in range(k) for dx in (0,1)]
    def deficiency(occ):
        result = 0
        for ray in rays:
            hit = occ & ray
            if hit:
                result += k-heights[(hit & -hit).bit_length()-1]
        return result
    a,b = 1,2
    target = k-1
    while b <= k:
        target += k+1-b
        a,b = b,a+b
    seen = set()
    attempts = 0
    def visit(occ):
        nonlocal attempts
        if occ in seen:
            return False
        seen.add(occ)
        if len(seen) > 1000000:
            raise RuntimeError('state cap reached; no exact conclusion')
        if time.perf_counter()-started > 45:
            raise RuntimeError('time cap reached; no exact conclusion')
        for window, candidates in zip(windows,choices):
            if not occ & window:
                break
        else:
            return True
        for bar in candidates:
            if occ & bar:
                continue
            attempts += 1
            new = occ | bar
            if deficiency(new) < target and visit(new):
                return True
        return False
    below = visit(0)
    return dict(k=k,D=target,feasible_below_D=below,states=len(seen),
                candidate_bars=len(masks),attempts=attempts,
                seconds=round(time.perf_counter()-started,6))

for k in map(int,sys.argv[1:]):
    result=solve(k)
    result['peak_rss_bytes']=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss*(1 if sys.platform=='darwin' else 1024)
    print(json.dumps(result),flush=True)
