"""gst_a of the double star with n vertices (n even), started at a centre, by quadrature: the edges are independent (a tree), T = max(M, E+M'),
E ~ Exp(4/n), M, M' maxima of m=n/2-1 independent Exp(1+2/n).  Floating point; not part of the proofs."""
import math
def gst(n):
    m=n//2-1;a=1+2/n;b=4/n;Fm=lambda x:math.exp(m*math.log1p(-math.exp(-a*x))) if x>0 else 0.
    def tail(t):                                 # 1-F(t) int_0^t b e^{-bs} F(t-s) ds, substitution x=t-s, F(x)=1 for x>60 up to rounding
        c=min(t,60.);K=4000;h=c/K;s=sum((1 if i in(0,K) else 4 if i%2 else 2)*b*math.exp(-b*(t-i*h))*Fm(i*h) for i in range(K+1))*h/3
        return 1-Fm(t)*(s+(1-math.exp(-b*(t-c))))
    lo,hi=0.,n*math.log(n)+50
    for _ in range(50):
        x=(lo+hi)/2
        if tail(x)>1/n:lo=x
        else:hi=x
    return hi
for n in(10,100,1000,10**4,10**5):
    g=gst(n);L=math.log(n);print(f'n {n:6d} gst from a centre {g:12.3f}  over (n/4) log n: {g/(n*L/4):.4f}  gst-(n/4)log n: {g-n*L/4:.3f}')
