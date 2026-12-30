"""Verify the two exponent certificates and auxiliary comparisons exactly."""
from fractions import Fraction as F
from math import gcd, prod, isqrt
from pathlib import Path


def require(ok, label):
    if not ok:
        raise ValueError(label)


def reject(label, test):
    try:
        test()
    except ValueError as err:
        require(str(err) == label, "unexpected failure")
        print("rejected:", label)
        return
    raise RuntimeError("control accepted: " + label)


def primes(n):
    return [p for p in range(2, n+1) if all(p % j for j in range(2, p))]


def valuation(d, p):
    v = 0
    while d % p == 0:
        v += 1
        d //= p
    return v


def log_unit(y):
    # Bound log(y) on [1,2] by summing 20 terms of 2 atanh(z).
    z = (y-1)/(y+1)
    require(0 <= z <= F(1,3), "log range")
    lo = sum(2*z**j/j for j in range(1,41,2))
    return lo, lo + 2*z**41/(41*(1-z*z))


def log_interval(y):
    y = F(y)
    j = 0
    while y > 2:
        j += 1
        y /= 2
    a, b = log_unit(y)
    u, v = log_unit(F(2))
    scale = 10**14
    return F((a+j*u)*scale//1,scale), F((b+j*v)*scale//1+1,scale)


def prepare(k, sequence):
    groups = {2:1, 3:3}
    rest = [d for d in range(1,k) if isqrt(d)**2 != d and d not in (3,24)]
    require(len(rest) == len(sequence), "missing entry")
    require(sorted([2,3]+sequence) == primes(181)[:len(sequence)+2], "wrong primes")
    groups.update(zip(sequence, rest))
    exps = {p:0 for p in primes(k)}
    period = 1
    for q, d in sorted(groups.items()):
        for p in exps:
            residue = -valuation(d,p)
            step = (residue-exps[p])*pow(period,-1,q) % q
            exps[p] += period*step
        period *= q
    return period, {p:e or period for p,e in exps.items()}


def check_powers(k, exps):
    for d in range(1,k):
        g = 0
        for p, e in exps.items():
            g = gcd(g, e+valuation(d,p))
        require(g > 1, "nonpower at " + str(d))


def diameter(k, exps):
    terms = [(1,k-1)] + [(e,p) for p,e in exps.items()]
    return tuple(sum(e*log_interval(p)[i] for e,p in terms) for i in (0,1))


def check_bound(k, exps, limit):
    lo, hi = diameter(k, exps)
    require(hi < limit, "oversize step")
    return lo, hi


def count_classes(n):
    # Exhaust all nonempty choices for the three small primes; allow omission.
    options = []
    for q in (2,3,5):
        classes = {}
        for d in range(1,n+1):
            key = tuple(valuation(d,p)%q for p in primes(n))
            classes.setdefault(key, set()).add(d)
        options.append([set()] + list(classes.values()))
    return min(n-len(a|b|c)+sum(bool(s) for s in (a,b,c))
               for a in options[0] for b in options[1] for c in options[2])


def check_case(k, seq, unit, upper, expected, old_floor, bad_floor):
    period, exps = prepare(k, seq)
    require(all(1 <= e <= period for e in exps.values()), "range")
    singletons = iter(seq)
    for d in range(1, k):
        if isqrt(d)**2 == d:
            q = 2
        elif d in (3, 24):
            q = 3
        else:
            q = next(singletons)
        require(all((e + valuation(d, p)) % q == 0 for p, e in exps.items()),
                "assigned exponent at " + str(d))
    print("assigned exponents verified for", k-1, "multipliers with", k, "shifts")
    check_powers(k, exps)
    lo, hi = check_bound(k, exps, upper*unit)
    require(expected*unit < lo < hi < (expected+1)*unit, "log floor")
    crude = sum(e*(p**10000).bit_length() for p,e in exps.items())
    crude += ((k-1)**10000).bit_length()
    require(69315*crude//(10**9*unit) == old_floor, "bit bound")
    count = count_classes(k-1)
    require(count == 2+len(seq), "cover number")
    print("k =", k, "P =", period, "r =", count)
    print("all differences 1 through", k-1, "pass; log floor and bit upper floor:", expected, old_floor)
    altered = dict(exps)
    altered[2] += 1
    first = 25 if k == 50 else 19
    reject("nonpower at " + str(first), lambda: check_powers(k, altered))
    failures = sum(gcd(*(e+valuation(d,p) for p,e in altered.items())) == 1
                   for d in range(1,k))
    require(failures == (24 if k == 50 else 16), "mutation count")
    print("failures after increment:", failures)
    reject("nonpower at 1", lambda: check_powers(k, dict.fromkeys(exps,1)))
    reject("missing entry", lambda: prepare(k, seq[:-1]))
    _, sorted_exps = prepare(k, sorted(seq))
    check_powers(k, sorted_exps)
    require(diameter(k, sorted_exps)[0] > bad_floor*unit, "control lower bound")
    reject("oversize step", lambda: check_bound(k, sorted_exps, upper*unit))
    step = prod(p for p in exps if p != 3)
    reject("inadmissible", lambda: require(len({step*j%3 for j in range(k)}) < 3, "inadmissible"))


def fixed(k, target, finer):
    xlo,xhi = log_interval(k)
    require(xlo > 8, "small k")
    lo = xlo + log_interval(F(102,100)*(xlo + log_interval(xlo)[0]))[0]
    hi = xhi + log_interval(F(102,100)*(xhi + log_interval(xhi)[1]))[1]
    require(F(finer-1,10000) < lo < hi < F(finer,10000), "fine interval")
    require(hi < F(target,100), "fixed diameter")
    print("k =", k, "ceiling in ten-thousandths:", finer)
    reject("fixed diameter", lambda: require(lo < F(target-1,100), "fixed diameter"))


def margins():
    c = F(80,21)
    require(F(138,100) < log_interval(4)[0] < log_interval(4)[1] < F(139,100), "log 4")
    require(log_interval(18000)[1] < F(98,10) < 2*c+F(22,10), "minimum x")
    require(F(4*108,10*18000) < F(3,100), "mean")
    require(c/F(83,2) < F(1,10), "threshold")
    require(F(72,1000)*(c-F(15,200)) > F(21,80), "support")
    require(c-F(22,10)-F(1,18000) > F(1609,1000), "ceiling")
    require(log_interval(c/F(3,10))[1]-1 < F(16,10), "maximum")
    require(log_interval(F(102,100)*(c+F(3,10)))[1] < F(1459,1000), "last constant")
    require(log_interval(3400)[0] > 8, "fixed range")
    require(F(9,8*3400) < F(376,100000), "remainder")
    require(log_interval(2)[1] < F(69315,100000), "binary logarithm")
    print("analytic endpoint comparisons passed")


margins()
rows = [list(map(int,row.split())) for row in Path("programs/exponents.txt").read_text().splitlines()]
paper = Path("paper.md").read_text()
certificate = paper.split("## 4. Pair certificates", 1)[1].split("```text\n", 1)[1].split("```", 1)[0]
require(rows == [list(map(int, line.split())) for line in certificate.splitlines()],
        "printed exponent lists")
print("printed exponent lists agree with input")
check_case(50, sum(rows[:4],[]), 10**69, 10500, 10491, 10491, 111127)
check_case(36, sum(rows[4:],[]), 10**42, 47660, 47652, 47653, 412187)
for row in [(3438,1049,104888),(197454,1491,149006),
            (10995550,1918,191772),(607150000,2339,233896)]:
    fixed(*row)
