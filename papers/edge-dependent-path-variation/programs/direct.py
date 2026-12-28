"""Small exact checks from the metric definition, independent of the cut search."""
from fractions import Fraction
from itertools import product
from math import gcd

def variation(x):
    return sum(abs(a-b) for a, b in zip(x, x[1:]))

def turns(x):
    signs = [a < b for a, b in zip(x, x[1:]) if a != b]
    return variation(signs)

def block_height(values):
    height = 0
    for value in values:
        if not value:
            break
        height = max(value,height)
    return height

def check(n, alphabet):
    scale = 1
    for d in range(1, n+1):
        scale = scale*d//gcd(scale,d)
    rows = []
    for x in range(n):
        balls = []
        for r in range(n):
            ball = [j for j in range(n) if abs(j-x) <= r]
            balls.append((ball,scale//len(ball)))
        rows.append(balls)
    counts = [0,0,0,0]
    for u in product(range(alphabet), repeat=n):
        if min(u) or not max(u):
            continue
        g = [max(w*sum(u[j] for j in ball) for ball,w in options)
             for options in rows]
        bound = sum((scale-scale//(1+max(k,n-k)))*abs(u[k]-u[k-1])
                    for k in range(1,n))
        assert variation(g) <= bound
        spike = (u[1:]==(0,)*(n-1) or u[:-1]==(0,)*(n-1))
        assert (n*variation(g)==(n-1)*scale*variation(u)) == spike
        if turns(u)<=2:
            assert turns(g)<=2
        contacts = [x for x in range(n) if u[x]]
        counts[0] += 1
        if any(g[x]!=scale*u[x] for x in contacts):
            continue
        counts[1] += 1
        for a,b in zip(contacts,contacts[1:]):
            if b==a+1:
                continue
            left = block_height(u[a::-1])
            right = block_height(u[b:])
            loss = g[a]+g[b]-variation(g[a:b+1])
            assert n*loss >= scale*(left+right)
            counts[2] += 1
            counts[3] += left>u[a] or right>u[b]
    print(n,alphabet,*counts)

def endpoint_example():
    # One-based centers and inclusive ends, as in the paper.
    u = [0, 52] + [0]*10 + [6, 8, 10, 0]
    n = len(u)
    g = [None]
    active = [None]
    for i in range(1, n+1):
        averages = {}
        for r in range(max(i-1, n-i)+1):
            left, right = max(1, i-r), min(n, i+r)
            averages[left, right] = Fraction(sum(u[left-1:right]), right-left+1)
        best = max(averages.values())
        g.append(best)
        active.append([ball for ball in averages if averages[ball] == best])
        if u[i-1]:
            assert best == u[i-1]
    assert g[3:15] == [Fraction(52, 2*i-3) for i in range(3, 7)] + [
        Fraction(76, 15), Fraction(66, 13), *([Fraction(76, 15)]*4), 6, 8]
    assert active[8] == [(2, 14)]
    a, b = active[8][0]
    target = Fraction((b-a+1)*u[14], n)
    assert g[b-1] < g[b] == 8 < target == Fraction(65, 8)
    assert all((2*(b-z)+1)*g[z] >= target for z in range(a, b))
    loss = u[1]+u[14]-variation(g[2:16])
    assert loss == Fraction(1972, 195) >= Fraction(u[1]+u[14], n)
    print("P16 endpoint", g[b], "<", target, "gap loss", loss)

def control():
    # Vertices 0 and 6 are peaks, 4 and 12 are valleys.
    def accepts(r,s,t):
        for k in range(1,13):
            def prefix(x,z):
                ball = [i for i in range(13) if abs(i-x)<=z]
                return sum(i<k for i in ball)*(360360//len(ball))
            value = (360360*(1+2*(k>6))-prefix(4,r)-prefix(4,s)-prefix(12,t))
            if abs(value)>360360-360360//(1+max(k,13-k)):
                return False
        return True
    assert not any(accepts(r,r,t) for r in range(9) for t in range(13))
    assert accepts(2,4,9)
    print("P13 single radii rejected (117 pairs), mixed witness accepted")

if __name__=="__main__":
    print("n alphabet inputs contact_inputs gaps gaps_with_higher_block_maximum")
    for alphabet,n in [(2,12),(3,9),(4,7)]:
        check(n,alphabet)
    control()
    endpoint_example()
