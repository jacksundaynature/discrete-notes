from fractions import Fraction as F
def B(n,l):          # lower bound for S: ordered pairs, N_1=2(n-1), N_2<=l(l-1)+2(n-l-1), N_j<=nl
    rest=n*(n-1)-2*(n-1); S=2*(n-1); t=min(rest,l*(l-1)+2*(n-l-1)); S+=2*t; rest-=t
    a,r=divmod(rest,n*l); return S+n*l*(a*(a+5)//2)+r*(a+3)
def sb(n,l): e=n-1-l; return F((e+2)*(2*n-3-e),2)      # upper bound for s_v, v a leaf
def U(n,l): return (n-1)**2+sum((n-1-max(l,2*(j-1)))*(n-2*j+1) for j in range(2,n//2+1))   # upper bound for W
