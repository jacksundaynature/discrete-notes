# The finite sums in the proof of the variance (path) against the closed forms; n*sum is a polynomial of degree <=6.
from fractions import Fraction as F
bad=0
for n in range(3,41):
    m=n-1; s=lambda i:sum(abs(i-j) for j in range(n)); r=lambda i:sum((i-j)**2 for j in range(n))
    a=lambda j:F(n*n-1,6)-F(j*(m-j),n); b=lambda j:F(n*n-1,3)-F(j*(m-j),n)
    A2=F(1,2*n)*sum(r(j)+2*a(j)*(s(j)-m) for j in range(1,m)); B2=F(n*(n*n-1),6)+F(2,n)*sum(b(j)*(s(j)-m+2*j) for j in range(m))
    bad+= A2!=F((n-2)*(n-1)*(5*n**3-12*n*n+4*n+6),90*n) or B2!=F(2*(n-1)*(n+1)*(5*n**3-6*n*n-5*n+9),45*n)
    EA=F((n-1)*(n-2),6); EB=F(n*n-1,3); v=A2+B2+2*EA*EB-F(n*(n-1),2)**2
    bad+= v!=F((n-2)*(n-1)*(n+1)*(25*n*n-22*n-24),180*n)
print('n=3..40 bad',bad); raise SystemExit(bad>0)
