"""Exact arithmetic for the binary set theorem. No external packages."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, prod

@lru_cache(None)
def gaussian(n, j):
    if j < 0 or j > n:
        return 0
    if j == 0:
        return 1
    return gaussian(n-1, j-1) + 2**j * gaussian(n-1, j)

@lru_cache(None)
def cores(k, j):
    if j < 0 or j > k:
        return 0
    # Decompose by the union of zero and coloop positions.
    return gaussian(k, j) - sum(
        comb(k, t) * sum(comb(t, b) * cores(k-t, j-b)
                         for b in range(max(0, t-k+j), min(j, t)+1))
        for t in range(1, k+1))

def mu(j):
    return 2**comb(j, 2)

@lru_cache(None)
def charge(k, j, L):
    # Solving s pivots contributes L**s, with one L removed by normalization.
    return sum(min(comb(k, i), gaussian(j, i)*mu(i)) *
               (j-i)*(k-j+i-1)*L**(j-i-1)
               for i in range(j) if (k+j+i) % 2)

def fourier(r, L):
    N = 2**r
    a = F(1, L-1)
    J = [1]
    for i in range(r):
        J.append(J[-1]*(N-2**i))
    # Sum over additional coloop positions after fixing the core.
    def factor(k, j):
        return sum(F(comb(r-k, h)*mu(j+h)*N**k, J[k+h]*N**(j-1))
                   for h in range(r-k+1))
    main = r*a-2+(2+(r-2)*a)*(1-a)**(r-1)
    error = F(0)
    for k in range(3, r+1):
        term = F(0)
        if k % 2 == 0:
            term += (k-2)*(factor(k, 1)-1)
        for j in range(2, k):
            term += cores(k, j)*factor(k, j)*charge(k, j, L)
        error += comb(r, k)*a**k*term
    return error/main

def extensions(r, c, refine):
    N, d = 2**r, 2**(r-c)
    W = [F(0)]*(r+1)
    for k in reversed(range(2, r)):
        W[k] = (comb(r, k+1) - (d-2**(k+1))*W[k+1])/(N-2**k)
    coef = {}
    for l in range(2, r):
        # Iterate the minimum from the last term back to the first.
        value = F(0)
        for k in reversed(range(l, r)):
            x = max(0, d-2**k+1) if value >= 0 else max(0, d-k-1)
            value = (-1)**k * W[k]*comb(k, l) + value*x/(N-2**k)
        coef[l] = value/prod(N-2**i for i in range(l))
    assert coef[2] > 0
    lower = coef[2]
    for l in range(3, r):
        upper = (l-1)*prod(max(0, d-i) for i in range(3, l+1))
        lower += min(0, coef[l])*upper
    if refine:
        assert (r,c) == (8,2) and coef[4] > 0 and coef[3]+44*coef[4] < 0
        lower += 4984*coef[4]
    return lower/coef[2]

def main():
    for r in range(4, 9):
        for c in range(2, r-1):
            quality = extensions(r, c, (r,c)==(8,2))
            assert quality > F(1,100)
            print("extension", r, c, "margin x 10000 floor", int(quality*10000))
    ratios = []
    for r in range(8, 51):
        ratio = fourier(r, 8)
        ratios.append(ratio)
        assert 0 <= ratio < F(718,1000)
        print("Fourier", r, "loss ratio x 1000000 floor", int(ratio*1000000))
    assert max(ratios) == ratios[0] and int(10**6 * ratios[0]) == 717056
    r = 51
    scale = 7**3*(F(r,7)-2)
    def tail_term(j):
        base = F(1, 2**(j-1)) + F(9, 28)
        return 32*r*r*F(343*8**(j-1), mu(j+1))*base**r

    majorant = (16*r*(r+1)*343*F(9,14)**r
                + sum(tail_term(j) for j in range(2, 7)) + 2*tail_term(7))
    print("tail at 51, ratio x 1000000 floor", int(1000000*majorant/scale))
    assert 692225 <= 1000000*majorant/scale < 692226
    assert F(52,51)**2 * F(23,28) < 1
    obstruction = fourier(7, 8)
    assert obstruction == F(1709957538302, 1638667647855) > 1
    print("Fourier 7,3 loss ratio", obstruction)
    # A single admissible summand exceeds the earlier inner estimate.
    failed = F(min(comb(51,3), gaussian(49,3)*mu(3))*8**45*46*4) / (
               51**2*7**48*F(8,7)**51)
    assert failed > 1
    print("control rejected: old inner estimate, term/bound", failed)
    for name, test in [('unrefined 8,2',extensions(8,2,False)),
                       ('extension 9,2',extensions(9,2,False)),
                       ('Fourier 9,2',1-fourier(9,4)),
                       ('Fourier 6,3',1-fourier(6,8))]:
        assert test < 0
        print("control rejected", name, "margin x 10000 truncated", int(test*10000))

if __name__ == "__main__":
    main()

