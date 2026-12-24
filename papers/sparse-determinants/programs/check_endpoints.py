# Section 3.3 (endpoints k = 3, 4, 5) in exact rational arithmetic, and the comparison with the bound of Hu and Zuo (Section 6).
from fractions import Fraction as F
from mpmath import mp, mpf, log, findroot
mp.dps = 40

def low(t):                          # log t > 2(z + z^3/3 + z^5/5), z = (t-1)/(t+1), for t > 1
    z = (t - 1) / (t + 1)
    return 2 * (z + z**3 / 3 + z**5 / 5)

def par(k):
    q, N = mpf(k - 1), mpf(k * k - k + 1)
    L = log(k * k / q)
    return q, N, L, (N / q - L) / N**2, (log(q) + L / N) / 2

def phi_end(k):                      # phi(1/k) from its definition
    b = k * par(k)[3]
    return log(k) - 1 + mpf(1) / k - b * (mpf(k * k - 1) / 2 - 1 + mpf(1) / k)

closed = {3: (F(3), F(10, 49), F(9, 2), F(29, 21), F(234511, 12884080)),
          4: (F(4), F(27, 169), F(16, 3), F(75, 52), F(30195749331, 154756187500))}
f = lambda x: mpf(x.numerator) / x.denominator
for k, (x, c, y, d, want) in closed.items():
    err = abs(log(f(x)) + f(c) * log(f(y)) - f(d) - phi_end(k))
    bound = low(x) + c * low(y) - d
    print("k", k, "closed form error", mp.nstr(err, 3), "value", mp.nstr(phi_end(k), 12),
          "| exact lower bound", bound, "as stated:", bound == want, "positive:", bound > 0)
print("k 2 value", mp.nstr(phi_end(2), 12))
print("log 5 > 53/35:", low(F(5)) > F(53, 35), "| 53/35 - 4/5 = 5/7:", F(53, 35) - F(4, 5) == F(5, 7))
print("control, log 5 > 57/35 is not certified:", not low(F(5)) > F(57, 35))
b0 = findroot(lambda x: x**4 - x - 1, 1.2)
print("b0", mp.nstr(b0, 12), "| (6/5)^4 < 6/5 + 1:", F(6, 5)**4 < F(11, 5))
logH = lambda k: mpf(k - 1) / 3 * log(2) if k < 5 else mpf(4) / 3 * log(2) + (k - 5) * log(b0)
print("k = 2, log H - C:", mp.nstr(logH(2) - par(2)[4], 3))
m = [(logH(k) - par(k)[4], k) for k in range(3, 1001)]
print("k = 3..1000, min of log H - C:", mp.nstr(min(m)[0], 8), "at k =", min(m)[1], "| all positive:", min(m)[0] > 0)
