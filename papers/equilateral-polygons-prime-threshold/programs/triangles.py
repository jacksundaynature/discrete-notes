"""Two finite enumerations of the parameters realizable with three directed vectors."""
from itertools import combinations_with_replacement
from math import isqrt
from pathlib import Path


def kernel(n):
    d = 2
    while d*d <= n:
        while n % (d*d) == 0:
            n //= d*d
        d += 1
    return n


def from_parts(p):
    results = set()
    for A, B, C in combinations_with_replacement(range(1, p, 2), 3):
        if A+B+C != p:
            continue
        m = kernel(p*A*B*C)
        a, b, c = [(p-t)//2 for t in (A, B, C)]
        D = c*c - a*a - b*b
        T = isqrt(p*A*B*C//m)
        length = 2*a*b*c
        runs = [(a, length, 0), (b, c*D, c*T), (c, -b*(2*a*a+D), -b*T)]
        if not (a+b+c == p and T > 0 and m % 4 == 3 and m % p == 0
                and all(x*x+m*y*y == length**2 for count, x, y in runs)
                and sum(count*x for count, x, y in runs) == 0
                and sum(count*y for count, x, y in runs) == 0):
            raise RuntimeError((p, A, B, C))
        results.add(m)
    return results


def possible(p, m):
    # Enumerate the multiplicities without using a squarefree-part routine.
    for a in range(1, p-1):
        for b in range(1, p-a):
            c = p-a-b
            determinant = (2*a*b)**2 - (c*c-a*a-b*b)**2
            if determinant > 0 and m * isqrt(determinant//m)**2 == determinant:
                return True
    return False


def main():
    cases = [int(line.split()[0]) for line in
             Path(__file__).with_name('edges.txt').read_text().splitlines()]
    by_area = {m for m in cases if possible(29, m)}
    if by_area != from_parts(29):
        raise RuntimeError('different parameter sets')
    if possible(29, max(cases)) or possible(5, 3):
        raise RuntimeError('unexpected three-direction solution')
    print('above the three-direction bound:', sum(27*m > 29**4 for m in cases))
    print('three directions at 29:', len(by_area))
    print(*sorted(by_area))
    print('negative controls: (29, 3234846615) and (5, 3) excluded')
    for p in range(3, 202, 2):
        if all(p % d for d in range(2, isqrt(p)+1)):
            found = from_parts(p)
            for q in range(1, p, 2):
                if kernel(q) == q and p*q % 4 == 3 and p*q not in found:
                    raise RuntimeError((p, q))
    print('all odd primes through 199: constructions and small cofactors checked')


if __name__ == '__main__':
    main()
