"""Integrated neutral moments for a uniform singleton on K(m,n)."""
from fractions import Fraction as Q


def coefficients(m, n, d):
    size = m+n
    u = d + (1-d)*Q(n,m)
    v = d + (1-d)*Q(m,n)
    alpha, gamma = Q(m-1,m), Q(n-1,n)
    D = (2 + v*alpha/u + u*gamma/v)/(size*(v/m + u/n))
    A = alpha*(D + 1/(size*u))/2
    B = gamma*(D + 1/(size*v))/2
    S = m*A + n*B - size*D/2
    L = Q(m-1,n) + Q(n-1,m) - 4
    assert 2*size*u*v*(v/m+u/n)*S == L*u*v - gamma*u*u - alpha*v*v
    R = Q(m*n,size)*(A-B)
    gain = (1-d)/size * (n*v + m*u)*S
    loss = d*(m*v*B+n*u*A) + (1-d)*(n*v/m*(m*D/2-R) + m*u/n*(n*D/2+R))
    return gain/(u+v), loss/(u+v)


if __name__ == "__main__":
    for d in [Q(0), Q(9,10), Q(1)]:
        gain, loss = coefficients(2,16,d)
        print("delta", d, "benefit", gain, "cost penalty", loss, "slope", 1000*gain-loss)
    for m in range(1,13):
        for n in range(m,41):
            for k in range(21):
                gain, loss = coefficients(m,n,Q(k,20))
                assert loss >= 0 and (loss == 0) == (m == n == 1 and k == 20)
                if k == 20 or n*n + m*m <= 6*m*n:
                    assert gain <= 0
                if k == 0 and n > 1:
                    assert gain < 0
            near, _ = coefficients(m,n,Q(99999,100000))
            assert (near > 0) == (m*m + n*n > 6*m*n)
    print("Moment and sign checks passed for 1 <= m <= 12, m <= n <= 40, delta = k/20 for k = 0,...,20.")
    print("Threshold comparison passed on the same part sizes at delta = 99999/100000.")
