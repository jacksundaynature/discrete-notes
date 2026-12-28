"""Two blocks with residue restrictions kept at both levels."""
from math import isqrt, gcd


def test(a,t,m,h,k,j,l):
    B = a-1
    X = m*(m+1)-a+2
    if (m+1)**2 % 3 == a%3 or (l-j)%3 == 0:
        return False
    if not (m>=t+2 and m+3<=B and t<=j<l and 4*l<=B and
            t<=h<h+k<B and k%6==0 and gcd(h,6)==1):
        return False
    strips = []
    for p,f in ((j,h+k),(l,h)):
        s = B-p
        n = B-f
        if 2*n-9 < 30*f:
            return False
        low = p*X-1-s*m
        strips.append((f*low+1-n*X, f*(low+s)+1-n*(X+6)))
    z = max(x for x,y in strips)
    if z < 100 or z+9 > min(y for x,y in strips):
        return False

    def block(f):
        N = z-1+(B-f)*X
        return (N-6*(B-f)+12+f-1)//f, N//f-3
    A,C = block(h+k)
    D,E = block(h)
    M = 14*t+6
    S = B-t
    return (t < A < C < D < E < z and
            (B-2*t-4)*(min(C-A,E-D)-58) >= E-A+4*max(C-A,E-D) and
            (B-2*t-4)*(E-A-58) >= 4*(E-A)+2*z+18*t+2*E+2*M+2 and
            2*t*((S-5)*(E-29)-z-9*t-9-M) >= S*z and
            S*(A+29)+4*E+M <= (t-1)*z and 9*t+5 <= 4*B)


def check(a):
    t = isqrt(4*a-1)-2
    for m in range(t+2,t+6):
        for h in range(t,t+7):
            for k in (6,12,18):
                for j in range(t,t+5):
                    for offset in (4,8,7,5,10,11,13,14):
                        if test(a,t,m,h,k,j,j+offset):
                            return k
    raise ValueError(a)

if __name__ == "__main__":
    from collections import Counter
    print("counts by k:", sorted(Counter(check(a) for a in range(1424,22801)).items()))
