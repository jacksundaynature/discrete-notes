"""Exact finite diagnostics for the polynomial floor arguments."""
from itertools import combinations, product
from math import gcd, isqrt, prod
import sys


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def floors(n):
    return (isqrt(2*n**4), isqrt(3*n**4), isqrt(2*(n*n+n)**2))


def examples():
    # Use a sieve to check the residual primes after trial division.
    rows = [floors(n) for n in range(1, 4097)]
    bound = max(a for a, _, _ in rows)
    composite = bytearray(bound + 1)
    for i in range(2, isqrt(bound) + 1):
        if not composite[i]:
            composite[i*i::i] = bytes((bound-i*i)//i+1)
    factors = {}
    # Store only the required gcds in the factor lookup.
    values = [[gcd(row[0], row[j]) for row in rows] for j in (1, 2, 0)]
    needed = set().union(*values)
    for g in needed:
        factors[g] = 1
        x = g
        for k in range(2, isqrt(g)+1):
            if k*k > x:
                break
            if x % k == 0:
                factors[g] = k
                while x % k == 0:
                    x //= k
        if x > 1:
            require(not composite[x], "residual composite")
            factors[g] = x
    for seq, expected in zip(values, [(2500,3900,4063,4087,4096,631),
                                     (2501,3887,4069,4090,4096,509),
                                     (1,5,54,192,1588,23691823)]):
        largest = [factors[g] for g in seq]
        result = tuple(sum(p <= y for p in largest) for y in (1,5,31,127,4096))
        require(result+(max(largest),) == expected, "example counts")
        print("smooth counts and maximum", *result, max(largest))


def det(a):
    # Fraction-free elimination with pivot swaps.
    a = [list(row) for row in a]
    last = sign = 1
    for k in range(len(a)-1):
        pivot = next((i for i in range(k,len(a)) if a[i][k]), None)
        if pivot is None:
            return 0
        if pivot != k:
            a[k], a[pivot] = a[pivot], a[k]
            sign *= -1
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                num = a[i][j]*a[k][k]-a[i][k]*a[k][j]
                a[i][j], rem = divmod(num,last)
                require(rem == 0, "nonexact division")
        last = a[k][k]
    return sign*a[-1][-1]


def columns(h, y, z, shift=0):
    return [t*h**i for t in (y,z) for i in range(shift,shift+3)] + [y*y,y*z,z*z]


def block(m, shift=0, omit=False):
    offsets = []
    raw, changed, pure, divisors = [], [], [], []
    for h in range(1,55):
        x = m+h
        f, g = 31*x*x+11*x, 19*x*x-7*x+9
        y, z = f//17, g//23
        common = gcd(y,z)
        if common <= 1:
            continue
        offsets.append(h)
        divisors.append(common)
        raw.append(columns(h,17*y,23*z,shift))
        pure.append(columns(h,-f,-g,shift))
        errors = columns(h,17*y-f,23*z-g,shift)
        changed.append([a-b for a,b in zip(errors,pure[-1])] if not omit else errors)
        if len(raw) == 9:
            break
    scale = (17*23)**6
    original, rem = divmod(det(raw),scale)
    require(rem == 0 and original and original % prod(divisors) == 0, "row divisors")
    require(det(changed) == original*scale, "column transformation")
    for indices in combinations(range(9),6):
        for j in range(9):
            require(det([[1, *[offsets[i]**k for k in range(1,5)],
                          pure[i][j]] for i in indices]) == 0, "rank bound")
    return original


def phases():
    units = (1,1j,-1,-1j)
    coherent = 0
    for d in range(1,4):
        for a in product(range(4),repeat=d):
            z = [units[sum(c*n**j for j,c in enumerate(a,1))%4] for n in range(1,33)]
            total = sum(z)
            square = int(total.real)**2+int(total.imag)**2
            require(square == 32+2*sum(int((x*y.conjugate()).real)
                                       for x,y in combinations(z,2)), "lags")
            if square == 32**2:
                coherent += 1
                require(all(2*c%4 == 0 for c in a), "coherence denominator")
    print("84 phase lists, coherent",coherent)


def orbit(p,a,b):
    steps = {(i*b%p,-i*a%p) for i in range(p)}
    require(len(steps)==p,"collapsed orbit")
    targets = set(product((-1,0,1),repeat=2))
    for x,y in product(range(p),repeat=2):
        hits = [((u-x)%p,(v-y)%p) in steps for u,v in targets]
        congruent = [(a*(x-u)+b*(y-v))%p==0 for u,v in targets]
        require(hits == congruent,"orbit congruence")


def elimination():
    total = 0
    for p in (2,3,5,7,11,13,17,19):
        image = {((x*x+2*x)%p,(3*x*x-x)%p) for x in range(p)}
        for u,v in product(range(-17,18),repeat=2):
            if (u%p,v%p) in image:
                z = 3*u-v
                require((z*z+14*z-49*u)%p==0,"elimination")
                total += 1
    require(total==1685,"hit count")
    print("common-root triples",total)
    for q,n in product(range(1,13),range(1,201)):
        for r,sign in ((2,1),(3,-1)):
            a = sign*isqrt(r*n**4) - (sign < 0)
            P = n*n+2*n
            e = sign*isqrt(r*q*q*n**4) - (sign < 0) - P
            residue = P%q
            require(P-q*a == residue-q*((residue+e)//q),"floor reduction")
    print("signed floor reductions",4800)


def main():
    if len(sys.argv)>1:
        if sys.argv[1]=="shift":
            block(0,shift=1)
        elif sys.argv[1]=="omit":
            block(0,omit=True)
        elif sys.argv[1]=="orbit":
            orbit(5,0,5)
        elif sys.argv[1]=="density":
            require(sum(floors(n)[0]==1 for n in range(1,4097))>2048,"dependent pair")
        elif sys.argv[1]=="denominator":
            require(any((n*n-n)%2 for n in range(1,33)), "integer-valued quadratic")
        else:
            raise ValueError("unknown control")
        return
    phases()
    for m in (0,37,1200):
        print("block",m,"determinant",block(m))
    directions = {(a//gcd(a,b),b//gcd(a,b)) for a,b in product(range(-5,6),repeat=2) if a or b}
    for p in (5,7,11,13):
        for a,b in directions:
            orbit(p,a,b)
    print("primitive directions",len(directions),"primes 5 7 11 13")
    elimination()
    D = 10000
    count = sum((D-2*j+1)*(j+1) for j in range(1,D//2+1))
    require(count==41704167500 and count>200*D*(D+1),"column count")
    print("quadratic columns",count)
    examples()


if __name__=="__main__":
    main()
