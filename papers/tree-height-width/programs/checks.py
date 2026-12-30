"""Finite checks by path enumeration, integer recursion and generating series."""
from fractions import Fraction as Q
from math import comb, lcm


def enumerate_walks(limit):
    def visit(path):
        s = path[-1]
        if s == 0:
            yield path[:-1]
        elif len(path)-1+s <= limit:
            yield from visit(path + (s+1,))
            yield from visit(path + (s-1,))
    return list(visit((1,)))


def direct(paths):
    return sum(max(w)*sum(Q(1,j) for j in w)/(len(w)*2**len(w)) for w in paths)


def dynamic(limit):
    scale = lcm(*range(1, limit+1))
    active = {(1,1): (1,scale)}
    result = Q()
    for length in range(1, limit+1):
        step = {}
        for (s,m), (count,weight) in active.items():
            if s == 1:
                result += Q(m*weight-length*count*scale, length*scale*2**length)
            for z in (s-1,s+1):
                if 0 < z <= limit-length:
                    key = (z,max(m,z))
                    a,b = step.get(key,(0,0))
                    step[key] = a+count, b+weight+count*(scale//z)
        active = step
    return 1+result


def occupation(paths, k, j, power, square=True):
    # Substitute s=2x/(1+x^2) into the enumerated discounted walk sum.
    value = Q()
    for w in paths:
        if max(w) >= k:
            continue
        n = len(w)
        gap = power-n-1
        if gap >= 0 and gap % 2 == 0:
            i = gap//2
            value += w.count(j) * (-1)**i * comb(n+i-1,i)
    # Coefficient in (1+x^2) times f_j squared, or f_j times x^j.
    predicted = 0
    exponent = 2 if square else 1
    for a in (0, 2):
        for b in range(exponent+1):
            gap = power-a-2*j-2*b*(k-j)
            if gap >= 0 and gap % (2*k) == 0:
                coeff = (1+gap//(2*k)) if square else 1
                predicted += (-1)**b * comb(exponent,b) * coeff
    return value == predicted


def prefix_test():
    # Generation laws from multiplying the one-parent polynomial repeatedly.
    checked = 0
    for law,q in [([Q(1)],Q(1)), ([Q(1,4), Q(3,4)],Q(1)),
                  ([Q(1,2),0,Q(1,2)],Q(1)), ([Q(4,5),0,0,0,0,Q(1,5)],Q(1)),
                  ([Q(3,4),0,Q(1,4)],Q(1,3))]:
        # 'law' is the extinction-conditioned law. Undo that tilt first.
        original = [v*q**(1-i) for i,v in enumerate(law)]
        assert sum(original)==1
        for y in [Q(1,4),Q(1,2),Q(3,4)]:
            x = q*y
            phi = sum(v*x**i for i,v in enumerate(original))
            s = x/phi
            tilted = [v*x**i/phi for i,v in enumerate(original)]
            for k in range(2,9):
                active = {1: Q(1)}
                hit = Q()
                for h in range(1,9):
                    following = {}
                    for z,mass in active.items():
                        dist = [Q(1)]
                        for _ in range(z):
                            row = [Q()]*(len(dist)+len(law)-1)
                            for i,a in enumerate(dist):
                                for j,b in enumerate(tilted):
                                    row[i+j] += a*b
                            dist = row
                        for w,prob in enumerate(dist):
                            if w>=k:
                                hit += mass*prob
                            elif w and prob:
                                following[w] = following.get(w,Q()) + mass*prob
                    active = following
                    assert hit <= y**(k-1)/k
                    checked += 1
            # A tree consisting of a root with i leaf children.
            for i,v in enumerate(original):
                assert tilted[i]*tilted[0]**i == v*original[0]**i*s**(i+1)/x
    print("First-hit bounds:", checked, "exact finite-horizon comparisons")


def rounding_control():
    # epsilon = 1/10. Prove a rational bracket for -log(9/10).
    a = sum(Q(1, i*10**i) for i in range(1,6))
    b = a + Q(10,9*6*10**6)
    tree = [(None,200), (0,120), (0,332), (1,108), (1,550), (3,760), (3,1000)]
    deaths = []
    rounded = []
    for parent,ms in tree:
        life = Q(ms,1000)
        steps = 1+life//b
        assert (steps-1)*b < life < steps*a
        deaths.append(life + (0 if parent is None else deaths[parent]))
        rounded.append(steps + (0 if parent is None else rounded[parent]))
    times = sorted([0]+deaths)
    assert min(y-x for x,y in zip(times,times[1:])) > Q(1,10)

    def width(ends):
        births = [0 if parent is None else ends[parent] for parent,_ in tree]
        return max(sum(start<=t<end for start,end in zip(births,ends)) for t in births)

    assert width(deaths) == 4 and width(rounded) == 3
    print("Rejected: event spacing alone preserves width (4 continuous, 3 rounded)")


def check():
    prefix_test()
    rounding_control()
    paths = enumerate_walks(15)
    for n in range(1,16,2):
        group = [w for w in paths if len(w)==n]
        t = (n-1)//2
        assert len(group) == comb(2*t,t)//(t+1)
        short = [w for w in paths if len(w)<=n]
        mass = sum(Q(1,2**len(w)) for w in short)
        assert direct(short)+1-mass == dynamic(n)
    assert dynamic(5) == Q(17,15)
    print("Walks through length 15:",len(paths), "all odd cutoffs agree")
    for k in range(2,9):
        for j in range(1,k):
            for n in range(1,16):
                assert occupation(paths,k,j,n)
    print("Killed occupation coefficients agree for k = 2..8, 1 <= j < k, degrees 1..15")
    value = dynamic(151)
    assert Q('1.45400402147072') < value < Q('1.45400402147073')
    print("Length 151 with baseline tail lies in (1.45400402147072, 1.45400402147073)")
    assert not occupation(paths,2,1,4,square=False)
    assert not value >= Q('1.454004021471')
    # Critical binary, x=1/2. Tilted root alone reaches two with chance 1/5.
    assert Q(1,5) > Q(1,2)**2 / 2
    print("Rejected: single killing factor, rounded-up lower bound, extra power of x")


if __name__ == "__main__":
    check()
