"""Certify initial intervals, then propagate with integer endpoints in units of 1/z."""
from math import isqrt


def sums(values, count, parity):
    """Return a certified progression in the count-fold sum, or None."""
    for step in (1, 2):
        seq = sorted(v for v in values if step == 1 or v % 2 == parity)
        if len(seq) < 2:
            continue
        offsets = [(v-seq[0])//step for v in seq]
        gap = max(y-x for x, y in zip(offsets, offsets[1:]))
        mask = 1
        for size in range(1, min(12, count)+1):
            total = 0
            for shift in offsets:
                total |= mask << shift
            mask = total
            starts = mask
            length = 1
            while length < gap and starts:
                starts &= starts >> length
                length *= 2
            if starts:
                low = (starts & -starts).bit_length()-1
                high = starts.bit_length()+length-2
                if (mask >> low) & ((1 << (high-low+1))-1) != (1 << (high-low+1))-1:
                    high = low+length-1
                high += (count-size)*offsets[-1]
                return count*seq[0]+step*low, count*seq[0]+step*high, step
    return None


def pools(a, t, z):
    B = a-1
    rows = [set() for _ in range(10)]
    # Precompute the progressions of Y at each X, clipped to the search range.
    for h in range(t, min(B, t+11)):
        n = B-h
        center = (z+4*a*n)//h
        choices = {y: set() for y in range(center-22, center+27)}
        for i in range(t, B):
            if i*(i+1)>10*a-2:
                break
            for w in range(i+1, min(i+16, B, (10*a-2)//i)+1):
                x = i*w-a+2
                if x < a:
                    continue
                for j in range(max(t, (center-21+B*(i-1)+x+i-2)//(x+i-1)), B):
                    low = j*x-1-(B-j)*(w-1)
                    if low > center+26:
                        break
                    high = j*x-1-(B-j)*(i-1)
                    start = max(low, center-22)
                    start += (low-start) % (w-i)
                    for y in range(start, min(high, center+26)+1, w-i):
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


def merge(intervals):
    out = []
    for left, right in sorted(intervals):
        if left > right:
            continue
        if out and left <= out[-1][1]:
            out[-1] = (out[-1][0], max(out[-1][1], right))
        else:
            out.append((left, right))
    return out


def initial(a, t, z):
    B = a-1
    margin = 14*t+6
    common = [(z, 2*t*z)]
    for e, ys in enumerate(pools(a, t, z)):
        unions = [[], []]
        for j in range(t, 2*t+1):
            band = sums(ys, B-j, (1-z-e)%2)
            if band:
                low, high, step = band
                top = j*(z+e)-1
                for b in (0, 1):
                    if (top-low-b)%step == 0:
                        unions[b].append((top-high+margin, top-low-margin))
        for row in unions:
            common = merge((max(l,p), min(u,q)) for l,u in common for p,q in merge(row))
    return common


def propagate(a, t, z, intervals):
    B = a-1
    missing = set(range(2, t+1))
    for depth in range(301):
        missing = {d for d in missing if not any(l*d <= (a-d)*z <= u*d
                                               for l,u in intervals)}
        if not missing:
            return depth
        if not intervals or depth == 300:
            raise ValueError((a, sorted(missing)))
        cap = (4*B-5)//9
        last = []
        enlarged = intervals.copy()
        for j in range(t, (B+t)//2+1):
            c = (B-j)*z*z
            for l,u in intervals:
                left = max(z, j*z-c//l)
                right = j*z-(c+u-1)//u
                if left <= right:
                    if j <= cap:
                        enlarged.append((left, right))
                    else:
                        last.append((left, right))
        missing = {d for d in missing if not any(l*d <= (a-d)*z <= u*d for l,u in last)}
        if not missing:
            return depth+1
        if merge(enlarged) == intervals:
            raise ValueError((a, sorted(missing)))
        intervals = merge(enlarged)


def check(a):
    t = isqrt(4*a-1)-2
    z = (10 if a in (21, 31) else 8)*a*a
    intervals = initial(a, t, z)
    return propagate(a, t, z, intervals)


if __name__ == "__main__":
    depths = [(check(a), a) for a in range(18, 351)]
    print("parameters:", len(depths))
    print("maximum depth and last maximizer:", max(depths))
    print("depth zero:", sum(n == 0 for n,a in depths))
    print("nonstar pairs:", sum(isqrt(4*a-1)-3 for n,a in depths))
