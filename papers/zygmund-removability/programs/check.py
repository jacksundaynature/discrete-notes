"""Exact cyclic certificates, local averaging identities and negative controls."""
from fractions import Fraction as Q
import json
from pathlib import Path


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def reject(action, reason):
    try:
        action()
    except ValueError as error:
        if str(error) == reason:
            print("Rejected:", reason)
            return
        raise
    raise RuntimeError("Unexpected acceptance: " + reason)


def check(case):
    n, d = case["n"], case["d"]
    fixed = set(case["blocked"])
    f = list(map(Q, case["values"]))
    require(len(f) == n and 0 < d <= n // 2, "dimensions")
    require(all(f[i] == f[(i + 1) % n] for i in fixed), "forbidden slope")
    for t in range(1, n // 2 + 1):
        for i in range(n):
            require(abs(f[i-t] + f[(i+t) % n] - 2*f[i]) <= t, "second difference")
    # The cost of the weighted inequalities must equal the attained gap.
    residual = [Q(0)] * n
    residual[d] = 1
    residual[0] = -1
    cost = Q(0)
    for i, step, weight in case["dual"]:
        t, w = abs(step), Q(weight)
        require(0 <= i < n and 1 <= t <= n // 2 and w > 0, "invalid row")
        cost += t*w
        signed = w if step > 0 else -w
        residual[i-t] -= signed
        residual[i] += 2*signed
        residual[(i+t) % n] -= signed
    # Each run of equal vertices contributes its coefficient sum.
    require(n-1 not in fixed, "unexpected seam")
    partial = Q(0)
    for i, a in enumerate(residual):
        partial += a
        if i not in fixed:
            require(partial == 0, "dual residual")
    require(cost == f[d] - f[0] > 0, "duality gap")
    return cost


def local(f, g, start, length):
    n = len(f)
    slopes = [f[(i+1) % n] - f[i] for i in range(n)]
    require(all(a*b == 0 for a, b in zip(g, slopes)), "overlapping supports")
    z = max(Q(abs(f[i-t]+f[(i+t) % n]-2*f[i]), t)
            for i in range(n) for t in range(1, n//2+1))
    indices = [(start+j) % n for j in range(length)]
    mass = sum(g[j] for j in indices)
    gap = f[(start+length) % n]-f[start]
    correction = 0
    variation = 0
    size = length
    while size > 1:
        for k in range(0, length, size):
            half = size//2
            left = indices[k:k+half]
            right = indices[k+half:k+size]
            jump = sum(g[j] for j in right) - sum(g[j] for j in left)
            bend = sum(slopes[j] for j in right) - sum(slopes[j] for j in left)
            correction += Q(jump*bend, size)
            variation += abs(jump)
        size //= 2
    require(Q(mass*gap, length)+correction == 0, "pairing")
    require(2*abs(correction) <= z*variation, "local estimate")
    return correction != 0


def main():
    data = json.loads(Path(__file__).with_name("witnesses.json").read_text())
    expected = [(64,d,[]) for d in (32,16,8,4,2)] + [(64,32,list(range(16,24)))]
    masks = [[], [i for i in range(64) if i%8 != 7], list(range(3,64,8))]
    expected.extend((128,d,m) for d in (64,32,16,8) for m in masks)
    require([(c["n"], c["d"], c["blocked"]) for c in data] == expected, "case list")
    gaps = {}
    print("N distance blocked_edges gap ratio")
    for c in data:
        n, d = c["n"], c["d"]
        gap = check(c)
        if not c["blocked"]:
            gaps[n,d] = gap
        print(n, d, len(c["blocked"]), gap, gaps[n,d]/gap)
    for n in (64,128):
        require(gaps[n,n//2] == n//4, "antipodes")
    reject(lambda: check(dict(data[0], dual=[])), "dual residual")
    reject(lambda: check(dict(data[0], blocked=[0])), "forbidden slope")
    reject(lambda: check(dict(data[0], values=[2*Q(x) for x in data[0]["values"]])),
           "second difference")

    count = nonzero = 0
    for n in (8, 16):
        for mask in range(1 << (n//2)):
            increments = [((mask >> i) & 1)*(i+1) for i in range(n//2)]
            increments += [-a for a in increments]
            f = [sum(increments[:i]) for i in range(n)]
            g = [0 if a else (i % 5)-2 for i,a in enumerate(increments)]
            for j in range(1, n.bit_length()):
                for i in range(n):
                    nonzero += local(f,g,i,2**j)
                    count += 1
    print("Local tests:", count, "nonzero corrections:", nonzero)
    require(nonzero > 0, "vacuous test")
    reject(lambda: local([0,1,0,0], [1,0,0,0], 0, 2), "overlapping supports")


if __name__ == "__main__":
    main()
