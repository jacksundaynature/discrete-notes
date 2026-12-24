# Exact verification (rational arithmetic) of the finite parts of the hand proof of Lemma 3.1.
# Lemma 3.1: c>=1, d=c+1, integers D_1>=...>=D_c>=1:  S=sum_m 1/(m/d+sum_{i<=m}1/D_i) <= sum_i (D_i+1)/3.
# c>=4: 1/(sum x_j)<=sum l_j^2/x_j (sum l_j=1) with l = 1/s_m (m copies of 1/d), e_i/s_m; e_i=(9i^2-9i+11)/10, s_m=m+sum_{i<=m}e_i=3m(m^2+6)/10.
from fractions import Fraction as F
import sys
ok=[]                                                 # all decisions; exit status 3 if one is False
def dec(v): ok.append(bool(v));return bool(v)
b=F(sys.argv[1]) if len(sys.argv)>1 else F(1,3)      # control: a smaller slope than 1/3 must fail
e=lambda i:F(9*i*i-9*i+11,10)
s=lambda m:F(3*m*(m*m+6),10)
assert all(s(m)==m+sum(e(i) for i in range(1,m+1)) for m in range(1,40))
M=60
P=[F(0)]
for m in range(1,M+1): P.append(P[-1]+1/s(m)**2)
tail6=F(100,9)/(5*M**5)                               # sum_{m>M} 1/s_m^2 <= (100/9) sum m^-6 <= (100/9)/(5M^5)
kap=[e(i)**2*(P[M]-P[i-1]+tail6) for i in range(1,9)]
print('(a) kappa_i<=b for i=1..8:',dec(all(k<=b for k in kap)),['%.4f'%k for k in kap])
print('    i>=9: 9i^2-9i+11<=9i^2 and 9*(1/i^2+1/(5i)) at i=9 = %s <= b: %s'%(9*(F(1,81)+F(1,45)),dec(9*(F(1,81)+F(1,45))<=b)))
C=lambda c:sum(m/s(m)**2 for m in range(1,c+1))
tau=lambda m:sum(e(i)**2 for i in range(1,m+1))/s(m)**2
g=lambda c:2*b*c-(c+1)*C(c)-sum(tau(m) for m in range(1,c+1))
print('(b) g(4)=%.6f >=0: %s ; g(1..3) = %s (not claimed)'%(g(4),dec(g(4)>=0),['%.4f'%g(c) for c in (1,2,3)]))
Cinf=C(M)+F(100,9)/(4*M**4)
inc=[2*b-Cinf-m*m/s(m)**2-tau(m) for m in range(5,9)]
print('(c) increments m=5..8 >=0:',dec(all(x>=0 for x in inc)),['%.4f'%x for x in inc])
t9=9*(F(1,45)+F(1,162)+F(1,3*729))+F(40,9*9**6)
print('    m>=9 bound: %.4f >=0: %s'%(2*b-Cinf-81/s(9)**2-t9,dec(2*b-Cinf-81/s(9)**2-t9>=0)))
# c=3: S is concave in D, so S<=tangent plane at p.  Need slopes<=b and tangent value at (1,1,1) <= 2.
best=None
for x in range(20,50):
    for y in range(10,30):
        p=(F(x,10),F(y,10),F(1));t=F(0);T=[]
        for q in p: t+=1/q+F(1,4);T.append(t)
        sl=[sum(1/u**2 for u in T[i:])/p[i]**2 for i in range(3)];v=sum(1/u for u in T)+sum(sl[i]*(1-p[i]) for i in range(3))
        if max(sl)<=b and (best is None or v<best[0]): best=(v,p,sl)
print('(d) c=3 tangent point',None if best is None else (tuple(map(str,best[1])),'slopes',['%.4f'%z for z in best[2]],'value at (1,1,1) %.4f <= %s: %s'%(best[0],6*b,dec(best[0]<=6*b))))
if best is None: dec(False)
# c=2 polynomial identity, c=1 identity
h=lambda a:(a+3)**2*(5*a+3)-9*a*(5*a+3)-9*a*(a+3)
print('(e) c=2 identity:',dec(all(h(a)==(a-3)*(5*a*a-6*a-9) for a in range(-5,6))),' values a=1..5:',[h(a) for a in range(1,6)])
sys.exit(0 if all(ok) else 3)
