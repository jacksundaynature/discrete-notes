"""Numerical tests. Integrate layers of f, and solve for x at fixed radius r."""
from math import exp, fsum


def integrate(fun, a, b, n=512):
    step = (b-a)/n
    return step/3 * (fun(a) + fun(b) + fsum(
        (4 if j % 2 else 2)*fun(a+j*step) for j in range(1,n)))


def solve(density, r):
    # Each layer [-t,t] has weight -f'(t) dt.
    # At level f(r), balance the excess on [-r,r] with the loss on [r,x].
    core = 2*integrate(lambda t: t*density(t), 0, r)
    def moment(x):
        return core - integrate(lambda t: (x-t)*density(t), r, x)
    lo, hi = r, 2*r
    while moment(hi) > 0:
        hi *= 2
        assert hi < 100
    for _ in range(56):
        mid = (lo+hi)/2
        if moment(mid) > 0:
            lo = mid
        else:
            hi = mid
    x = (lo+hi)/2
    return x, -integrate(density,r,x)/(x+r)


def power(t,k):
    return 2*t*exp(-t*t)*(t*t-1)**(2*k)


def flat(t):
    return 0.0 if t == 1 else t*exp(-t*t-1/(t*t-1)**2)


# Compare changes of slope on successive disjoint intervals.
# Energy = length times (absolute secant slope of M')^p.
for label, d, p in [('Gaussian',lambda t: power(t,0),2),
                    ('k=1',lambda t: power(t,1),1.5),
                    ('k=2',lambda t: power(t,2),1.25),
                    ('flat',flat,1.5)]:
    x0, v0 = solve(d,1)
    print('%s  x(1)=%.8f  M\'(x(1))=%.8f' % (label,x0,v0))
    for side in [-1,1]:
        steps = [.25,.20,.16,.14] if label == 'flat' else [2.0**(-n) for n in range(4,9)]
        pairs = [solve(d,1+side*h) for h in steps]
        widths = [abs(x-x0) for x,v in pairs]
        assert all((x-x0)*side > 0 for x,v in pairs)
        assert abs(pairs[-1][1]-v0) < abs(pairs[0][1]-v0)
        if label == 'flat':
            print("  side %+d  last dx %.3g  slope change %.3g" % (side,widths[-1],abs(pairs[-1][1]-v0)))
        energies = []
        for (x,v),(y,w) in zip(pairs,pairs[1:]):
            length = abs(x-y)
            energies.append([length*(abs(v-w)/length)**q for q in (1,p,2)])
        ratios = [b/a for a,b in zip(energies[-2],energies[-1])]
        print('  side %+d  last ratios (1, %.2f, 2) = %.4f %.4f %.4f' %
              (side,p,*ratios))
        if label == "flat":
            assert ratios[0] < .7 and ratios[1] > 2 and ratios[2] > 2
            continue
        if label == 'Gaussian':
            assert max(ratios) < .6
        else:
            assert ratios[0] < .6 and abs(ratios[1]-1) < .02 and ratios[2] > 1.7
