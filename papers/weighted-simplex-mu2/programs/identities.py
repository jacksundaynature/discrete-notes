"""Exact checks (Fractions only) of the algebra in Sections 2-4 of paper.md.
1. barycentric values b0(0,0), b1(1,1), b2(0,1) of T(p,q,r) and t = G(p,q,r);
2. the inequalities (A),(B),(C) are equivalent to b_k(z) < b_k(z_k), and have no
   integer solution in a box, for random p,q >= r;
3. the certificate point x: min over lattice translates of the gauge equals G;
4. the identities for G - F;
5. the surface-area bound of [CSS, Cor. 4.11] for T(r,q,r) equals G;
6. the family (1,1,c,c) and the maximum of the ratio."""
from fractions import Fraction as F
import random, math
random.seed(20270102)
def bary(p,q,r,z):
    x,y=F(z[0]),F(z[1]); D=1+r/p+2*r/q
    b0=(1-x/p-y/q)/D; return (b0,(x+r*b0)/p,(y+2*r*b0)/q)
def G(p,q,r): return (p+q+2*r)/(p*q+2*p*r+q*r)
def Fm(a,b,c): return (a+b+c)/(a*b+a*c+b*c)
def rnd(lo=1,hi=8): return F(random.randint(lo*12,hi*12),12)
n1=n2=n3=n4=0
for _ in range(300):
    r=rnd(1,3); p=r+rnd(0,4); q=r+rnd(0,6)
    Dl=p*q+2*p*r+q*r
    b=bary(p,q,r,(0,0)); assert b[0]==p*q/Dl
    assert bary(p,q,r,(1,1))[1]==(q+r+q*r)/Dl and bary(p,q,r,(0,1))[2]==(p+r+2*p*r)/Dl
    t=bary(p,q,r,(0,0))[0]+bary(p,q,r,(1,1))[1]+bary(p,q,r,(0,1))[2]-1
    assert t==G(p,q,r); n1+=1
    c0,c1,c2=bary(p,q,r,(0,0))[0],bary(p,q,r,(1,1))[1],bary(p,q,r,(0,1))[2]
    for i in range(-15,16):
        for j in range(-15,16):
            bb=bary(p,q,r,(i,j))
            A=q*i+p*j>0; B=(q+2*r)*i-r*j<q+r; C=(p+r)*(j-1)<2*r*i
            assert (bb[0]<c0)==A and (bb[1]<c1)==B and (bb[2]<c2)==C
            assert not (A and B and C)
    n2+=1
    # certificate point: facet functionals l_k = 1 - b_k/lambda_k, lambda = b(0)
    lam=bary(p,q,r,(0,0))
    def l(k,z): return 1-bary(p,q,r,z)[k]/lam[k]
    # solve l_0(x)=t+l_0(0,0)=t, l_2(x)=t+l_2(0,1); l_k linear: l_k(x)=a_k x+b_k y
    a=[(l(k,(1,0)),l(k,(0,1))) for k in range(3)]
    rhs=[t+l(0,(0,0)), t+l(1,(1,1)), t+l(2,(0,1))]
    det=a[0][0]*a[2][1]-a[0][1]*a[2][0]
    x=((rhs[0]*a[2][1]-a[0][1]*rhs[2])/det, (a[0][0]*rhs[2]-rhs[0]*a[2][0])/det)
    assert a[1][0]*x[0]+a[1][1]*x[1]==rhs[1]
    R=int(3*(p+q+r))+3
    m=min(max(a[k][0]*(x[0]-i)+a[k][1]*(x[1]-j) for k in range(3)) for i in range(-R,R+1) for j in range(-R,R+1))
    assert m==t; n3+=1
    # G - F identities
    w0,w1,w3=r,p,q; w2=q
    assert G(w1,w3,w0)-Fm(w0,w1,w2)==w0*(w0*w3-w1**2)/((w1*w3+w0*w1+w0*w3)*(w1*w3+2*w0*w1+w0*w3))
    w2=w1+(w3-w1)*rnd(0,1)/8
    lhs=G(w1,w3,w0)>Fm(w0,w1,w2)
    rhs_=w2*(w1**2+w0*w1+2*w0**2) > w3*(w1**2+w0*w1+w0**2)+w0*w1**2
    assert lhs==rhs_; n4+=1
print('barycentric values and t = G: %d random (p,q,r)'%n1)
print('(A),(B),(C) equivalent to the barycentric conditions and without integer solution in [-15,15]^2: %d'%n2)
print('certificate point x: min over translates of the gauge equals G: %d'%n3)
print('G-F identity for w2=w3 and the criterion for w2<=w3: %d'%n4)
# 5. surface-area bound for T(p,q,r): Surf = (2p+q)+(2r+q)+(p+r), normalized Vol = pq+2pr+qr
for _ in range(50):
    r=rnd(1,3); q=r+rnd(0,6); p=r
    surf=(2*p+q)+(2*r+q)+(p+r); vol=p*q+2*p*r+q*r
    assert surf/2/vol==G(p,q,r)
    p=r+rnd(1,4); surf=(2*p+q)+(2*r+q)+(p+r); vol=p*q+2*p*r+q*r
    assert surf/2/vol-G(p,q,r)==(p-r)/(2*vol)
print('surface-area bound equals G when p=r, exceeds it by (p-r)/(2 Vol) otherwise: 50+50 cases')
# calibration of the normalization on S(a,b,c): Surf=2(a+b+c), normalized Vol=ab+ac+bc
for _ in range(20):
    a=rnd();b=rnd();c=rnd(); assert F(2*(a+b+c))/2/(a*b+a*c+b*c)==Fm(a,b,c)
print('calibration: the same normalization gives equality for S(a,b,c): 20 cases')
# 6. family (1,1,c,c)
for c in [F(k,4) for k in range(5,60)]:
    assert G(F(1),c,F(1))==(c+3)/(2*c+2)
    assert (c+3)/(2*c+2)-(c+2)/(2*c+1)==(c-1)/((2*c+2)*(2*c+1))
    mu3=(c*c+4*c+1)/(2*c*c+2*c)   # covering radius of S(1,1,c,c), [CSS, Thm 1.4]
    s2=1+4*c+c*c; s3=2*c+2*c*c; assert mu3==s2/s3 and mu3-(c+3)/(2*c+2)==1/(2*c)
def ratio(c): return (c+3)*(2*c+1)/((2*c+2)*(c+2))
c0=1+math.sqrt(6)
print('(1,1,c,c): G=(c+3)/(2c+2), G-F=(c-1)/((2c+2)(2c+1)) for c=5/4..59/4')
print('ratio G/F at c=1+sqrt6: %.12f, 7/2-sqrt6 = %.12f; at c0+-0.01: %.12f %.12f'%(ratio(c0),3.5-math.sqrt(6),ratio(c0-0.01),ratio(c0+0.01)))
