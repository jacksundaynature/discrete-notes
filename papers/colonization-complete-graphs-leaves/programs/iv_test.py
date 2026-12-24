# Tests of iv.py with exact rational numbers.  Control: the same tests without the outward step must fail.
import random
from fractions import Fraction as F
import numpy as np
import iv
from iv import *
# ln 2 = 2 atanh(1/3) exactly enclosed by rationals
s=sum(F(2,(2*k+1)*3**(2*k+1)) for k in range(60)); tail=F(2,121*3**121)*F(9,8)
print('ln2 enclosed:',F(float(LN2.lo))<s and s+tail<F(float(LN2.hi)))
print('series tail bound:',F(2)*F(172,1000)**23/23/(1-F(172,1000)**2)<F(1,10**17),'| |z| bound:',(F(14143,10000)-1)/(F(14143,10000)+1)<F(172,1000) and (1-F(7071,10000))/(1+F(7071,10000))<F(172,1000))
rng=random.Random(2)
def lnQ(t,n=40):                    # rational enclosure of ln t
    t=F(t); e=0
    while t>F(3,2): t/=2; e+=1
    while t<F(3,4): t*=2; e-=1
    z=(t-1)/(t+1); z=F(int(z*2**200),2**200); zz=z*z; a=F(0); p=z
    for k in range(n): a+=2*p/(2*k+1); p=F(int(p*zz*2**200),2**200)
    err=F(1,2**60*10**6)
    return a+e*s-err,a+e*s+err
def run():
    bad=[0]*6; N=4000
    for _ in range(N):
        a,b=[rng.uniform(-3,3)*2.0**rng.randint(-20,20) for _ in 'ab']; A,B=F(a),F(b)
        for i,(r,x) in enumerate(((I(a)+I(b),A+B),(I(a)-I(b),A-B),(I(a)*I(b),A*B),(I(a)/I(abs(b)),A/abs(B)))): bad[i]+=not F(float(r.lo))<=x<=F(float(r.hi))
        t=abs(a); L=lnQ(t); r=lnpt(t); bad[4]+=not(F(float(r.lo))<=L[0] and L[1]<=F(float(r.hi)))
        u=rng.random(); L=lnQ(u); r=taupt(u); bad[5]+=not(F(float(r.lo))<=F(u)*(1-L[1]) and F(u)*(1-L[0])<=F(float(r.hi)))
    return N,bad
print('containment failures in (+,-,*,/,ln,tau):',*run())
t=np.array([rng.uniform(1e-3,1e3) for _ in range(10**5)]); r=lnpt(t); print('max width of ln %.1e'%(r.hi-r.lo).max())
iv.dn=iv.up=lambda a:a
print('control without outward rounding   :',*run())
