"""Arithmetic behind the hand-computed tables of sections 3 and 5.
Double precision with explicit safety margins (1e-6 unless stated); these are
numerical confirmations, not interval-certified enclosures."""
from math import log, exp, asin, pi, sqrt, comb
from fractions import Fraction as Q

MARG = 1e-6
primes = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53]


def E(M):
    return M/4+.55*M*M+exp(-8/(3*M))+exp(2.5*(1-1/(2*M)))/(2.1*(1-2*M))


# Bessel bound (section 3): J0(2), J1(2) from the series.
def bessel(n, x, terms=40):
    return sum(Q((-1)**k, 1)*Q(x, 2)**(2*k+n)/(Q(1)*__import__('math').factorial(k)*__import__('math').factorial(k+n)) for k in range(terms))


J0, J1 = bessel(0, 2), bessel(1, 2)
assert Q(2238, 10000) < J0 < Q(2240, 10000) and Q(5766, 10000) < J1 < Q(5768, 10000)
energy = 2*(Q(5768, 10000)-Q(2238, 10000)/4)**2+2*Q(17, 16)*Q(2240, 10000)**2
assert energy < Q(650, 1000)
assert Q(650, 1000)**2*(Q(21, 10)+Q(1, 4)) < 1
assert all(Q(650, 1000)**2*(1+Q(21, 10)*x*x) <= x*x for x in (2, 3))   # then all x>=2
print("Bessel energy", float(energy))

# blocks 2-6: bound (3) with s=6 ; block 1: bound (4) on 1<=r<=2
blocks = [(1320, .150, .093, .764), (1680, .210, .055, .676), (2040, .242, .038, .579),
          (2520, .247, .0343, .515), (3360, .275, .0265, .479), (4999, .298, .0178, .383)]


def simple3(a, M, d, s, c=.084):
    # c bounds 1/(4 pi sqrt(1-a^2)); .084 needs a<=.32, .088 covers a<=.41
    assert c >= 1/(4*pi*sqrt(1-a*a))
    return .25-.159*a+.2*d+c*a*d*d+exp(-s)/2+s*E(M)/2


for top, a, M, d in blocks:
    print("block", top, "bound (3):", round(simple3(a, M, d, 6)+MARG, 4))


def bound4(a, M, d, r0=1.0, r1=2.0):
    Ev, tot = E(M), 0.0
    i = round(r0*100)
    while i < round(r1*100):
        r, t = i/100, i/100+.01
        b = sqrt(2*(1-d/r))
        tot += (b+min(b, a))/(2*pi)*max(0, exp(-r*r/2)-exp(-t*t/2)-Ev*(t*t-r*r)/2)
        i += 1
    return .5-tot


a, M, d = blocks[0][1:]
print("block 1000-1320 bound (4), r in [1,2]:", round(bound4(a, M, d)+MARG, 4))
Ev = .0281
assert E(M) < Ev
assert sqrt(2*(1-d)) > .68
hand = (.68+.15)*7/44*(.6065-.1354-1.5*Ev)
assert hand > .0565
print("hand bound for 1000-1320: delta <", round(.5-.0565, 4))

# ---- section 5 tail ----
def Hmin(qmin, wmax=60):
    best = 10**9
    for w in range(1, wmax+1):
        prod = 1
        for p in primes[:w]:
            prod *= p
        q = max(qmin, prod)
        best = min(best, log(q)-sum(log(p)/(p-1) for p in primes[:w])-2.42)
    return best


def phimin(qmin, wmax):
    best = 10**30
    for w in range(1, wmax+1):
        prod, ph = 1, 1.0
        for p in primes[:w]:
            prod *= p
            ph *= 1-1/p
        best = min(best, max(qmin, prod)*ph)
    return best


def Bq(q):
    T = sqrt(q/2)
    return log(2)+(4.5*log(q)+3.5*log(2)+4*log(T))/T


def Tq(q):
    return (3*log(q)**2+2*log(q)+2)/q


def minphi(j):  # least totient for R=2^j, j>=2, and the matching least modulus
    odd = [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41]
    ph, q = 4, 8
    for p in odd[:j-2]:
        ph *= p-1
        q *= p
    return ph, q


assert minphi(6) == (1920, 9240) and minphi(10)[0] == 145981440 and minphi(11) == (4087480320, 25878772920)
# the three options for the 2-part (1 or 2, 4, 8 or more) never beat the last one
odd = [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41]
for j in range(3, 12):
    A = 1
    for p in odd[:j]: A *= p-1
    Bv = 2
    for p in odd[:j-1]: Bv *= p-1
    assert minphi(j)[0] < min(A, Bv)


def row(name, qmin, H0, t0, b0, tau, phi, R, kind):
    f = (qmin+1)/(qmin-1)
    l = (H0-t0)/f
    us = f*(H0+.01+b0+tau)
    a = 1-us/(2*l)
    M = 128/(phi*(4*l-us))
    d = R*R/(2*phi*l)
    d = sqrt(d)
    print(name, "a>=%.4f M<=%.5g d<=%.4f" % (a, M, d))
    return a, M, d


def upper(a, M, d, s=6, c=.084):
    return simple3(a, M, d, s, c)+MARG


assert Hmin(5000, 5) > 3.888 and Hmin(5000) > 3.888
assert Tq(5000)+8*log(5000)/5000 < .061 and Tq(5000) < .048 and Bq(5000) < 1.822
a, M, d = row("R<=32 or R>=128", 5000, 3.888, .061, 1.822, .048, 1000, 32, 1)
assert Q(5000)*Q(16, 77) > 1038 and phimin(5000, 6) >= 1000 and 1024/1000 <= 1.024 and minphi(7)[0] == 23040 and 128**2/23040 < 1.024
assert a >= .245 and M <= .0135 and d <= .367
print("  bound", round(upper(.245, .0135, .367), 4))
assert Hmin(10920, 60) > 4.65 and Tq(10920) < .026 and Bq(10920) < 1.526
a, M, d = row("R=64, q!=9240", 10920, 4.65, .061, 1.526, .026, 2304, 64, 1)
assert a >= .320 and M <= .0049 and d <= .448
print("  bound", round(upper(.320, .0049, .448), 4))
assert 8*3*5*7*13 == 10920 and 4*2*4*6*12 == 2304
H9240 = log(9240)-sum(log(p)/(p-1) for p in (2, 3, 5, 7, 11))-2.42
assert H9240 > 4.50 and Tq(9240)+.001 < .033 and Tq(9240) < .030
a, M, d = row("q=9240", 9240, 4.50, .033, .697, .030, 1920, 64, 1)
assert a >= .410 and M <= .0054 and d <= .489
assert upper(.410, .0054, .489, 6, .088) < .297
print("  bound", round(upper(.410, .0054, .489, 6, .088), 4))

# ---- q >= 7e9 ----
pi_hi = 3.141592653589794


def upper20(a, d):
    s = sum(comb(2*i, i)*a**(2*i+1)/(4**i*(2*i+1)) for i in range(24))
    return .25-s/(2*pi_hi)+d/5+d*d/20+2e-8


rows = [("R<=512", 7_000_000_000, 10, 1_100_000_000, 512, 17.22, .696, .4794, .00275),
        ("R=1024, w<=9", 7_000_000_000, 9, 1_145_000_000, 1024, 17.34, .696, .4796, .00515),
        ("R=1024, w>=10", 12_939_386_460, 60, 2_043_740_160, 1024, 17.83, .696, .4802, .00380),
        ("R>=2048", 25_878_772_920, 60, 4_087_480_320, 2048, 18.52, .6951, .4809, .00527)]
worst = 0
for name, qm, wm, phi, R, H0, b0, a_t, d_t in rows:
    assert Hmin(qm, wm) >= H0 and Bq(qm) < b0 and Tq(qm) < 1e-6
    assert 8*log(qm)/qm+Tq(qm) < 1e-6
    if name != "R>=2048" and name != "R=1024, w>=10":
        assert phimin(qm, wm) >= phi
    a, M, d = row(name, qm, H0, 1e-6, b0, 1e-6, phi, R, 3)
    assert a >= a_t and M <= 3e-9 and d <= d_t
    assert exp(-20)/2+20*E(3e-9)/2 < 2e-8
    v = upper20(a_t, d_t)
    worst = max(worst, v)
    print("  density below", round(v, 9))
assert worst < .171425
print("largest", round(worst, 9))
# exact totient fractions: prod (1-1/p) over the first 9 and 10 primes
f9 = f10 = Q(1)
for p in primes[:9]: f9 *= 1-Q(1, p)
for p in primes[:10]: f10 *= 1-Q(1, p)
assert f10 == Q(442368, 2800733) and f9 == Q(110592, 676039)
assert 7*10**9*f10 > 1_105_630_561 > 1_100_000_000 and 7*10**9*f9 > 1_145_117_367 > 1_145_000_000
# R>=2048: the ratio R^2/phi decreases from R=2048 onwards
# each doubling multiplies the least totient by p-1 >= 28 > 4
for j in range(11, 14):
    assert 4**(j+1)/minphi(j+1)[0] < 4**j/minphi(j)[0]
# R=1024, w>=10: either 4 and nine odd primes, or ten odd primes
assert 2*1021870080 == 2043740160 and 4*3234846615 == 12939386460
assert 36495360*28*30 > 2043740160 and 3234846615*31 > 12939386460
print("analytic checks done")
