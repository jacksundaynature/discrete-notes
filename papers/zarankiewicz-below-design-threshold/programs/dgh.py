"""Does the linear program of Davies, Gill and Horsley (arXiv:2411.18842, Theorem 1.2, all v
and k) already give a bound? A size profile {size: number of columns} that satisfies Roman's
constraint and every constraint of that theorem, with more ones than the claimed bound, shows
that the program does not."""
from fractions import Fraction
from math import comb

def violated(m, s, t, prof):
    lam = t-1
    if sum(k*c for k, c in prof.items()) < 0: return []
    bad = []
    if sum(comb(k, s)*c for k, c in prof.items()) > lam*comb(m, s): bad.append("roman")
    for v in range(1, s):
        for k in range(s, m+1):
            d = comb(k-v, s-v)
            al = (lam*comb(m-v, s-v)) % d
            if al == 0 and d == 1: continue
            lhs = sum(Fraction((comb(i-v, s-v) if i >= v else 0)-al, d-al)*comb(i, v)*c for i, c in prof.items() if i < k)
            lhs += sum(comb(i, v)*c for i, c in prof.items() if i >= k)
            if lhs > comb(m, v)*Fraction(lam*comb(m-v, s-v)-al, d): bad.append((v, k))
    return bad

if __name__ == "__main__":
    fam = [m for m in range(10, 401) if m % 6 in (2, 4)]
    out = [m for m in fam if violated(m, 3, 2, {4: comb(m, 3)//4-12, 5: 4})]
    print(f"family, 10<=m<=400: profile (n-4 columns of size 4, 4 of size 5), 4n+4 ones; rejected for m in {out[:10]} ({len(out)} values)")
    for m in (7, 10, 13, 16, 22, 25, 31):
        T = 2*comb(m, 4)//5
        cs = range(2, 2*T//3+1, 2)
        yes = [c for c in cs if violated(m, 4, 3, {5: T-c-c//2, 6: c//2})]
        print(f"s=4, t=3, m={m}: the program rejects 5n+c/2 ones for {len(yes)} of {len(cs)} even c: "
              + (f"{yes[:4]} ... {yes[-3:]}" if len(yes) > 7 else f"{yes}") + f"; 2m(m-1)/45 = {2*m*(m-1)/45:.2f}")
    print("z(11,130;4,3), profile with 651 ones:", violated(11, 4, 3, {5: 129, 6: 1}))
    print("z(8,25;3,3), c=3, profile with 4n+2 = 102 ones:", violated(8, 3, 3, {4: 23, 5: 2}))
    out = [m for m in range(10, 200, 2) if comb(m, 3) % 4 == 0 and violated(m, 3, 2, {4: comb(m, 3)//4-5, 5: 2})]
    print(f"t=2, c=3, profile with 4n+2 ones: rejected for m in {out[:10]} ({len(out)} values)")
