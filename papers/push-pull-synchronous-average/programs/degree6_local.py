"""Exact smallest values of D and of the gain (D-1)/p for sets with two boundary vertices, c = 1/3, all degrees at most X.   usage: degree6_local.py X
A configuration: degrees M1 <= M2 of the boundary vertices, adjacent or not (b), i1, i2 informed neighbours, z of them common, m common neighbours in R, and the degrees of the informed neighbours.
For fixed other data D and p are affine in 1/degree of each informed neighbour, and (D-1)/p is a quotient of such functions.  So both are smallest when each of these degrees is as small or as large
as possible: 1 or X, for a common informed neighbour 2 or X.  Only these values are listed.   Exit status 0 if D > 1 and gain > 1/6 for all of them (Lemma 8, and Lemma 9 for type 3 with k = 2); 3 otherwise."""
import sys
from fractions import Fraction as F
X=int(sys.argv[1]);cnt=0;D0=g0=None;byz={}
for M1 in range(1,X+1):
    for M2 in range(M1,X+1):
        for b in (0,1):
            for i1 in range(1,M1-b+1):
                for i2 in range(1,M2-b+1):
                    N1=M1-b-i1;N2=M2-b-i2
                    for z in range(min(i1,i2)+1):
                        for m in range(min(N1,N2)+1):
                            for a1 in range(i1-z+1):                      # a1, a2, a: number of informed neighbours of the largest degree X
                                for a2 in range(i2-z+1):
                                    for a in range(z+1):
                                        cnt+=1;r=1-F(1,X);one=lambda k,l:F(int(k==l))*r**l      # a neighbour of degree 1 always calls its only neighbour
                                        u1=one(i1-z,a1);u2=one(i2-z,a2);s=F(1,2)**(z-a)*r**a;t=F(int(z==a))*(1-F(2,X))**a
                                        q1=(1-F(i1,M1))*u1*s;q2=(1-F(i2,M2))*u2*s;q=(1-F(i1,M1))*(1-F(i2,M2))*u1*u2*t;p1,p2,p=1-q1,1-q2,1-q
                                        D=p1+p2+((N1-m)*p1+(N2-m)*p2+m*p)/3;g=(D-1)/p;w=(M1,M2,b,i1,i2,z,m,a1,a2,a)
                                        if D0 is None or D<D0[0]:D0=(D,w)
                                        if g0 is None or g<g0[0]:g0=(g,w)
                                        if z not in byz or g<byz[z]:byz[z]=g
print('configurations',cnt);print('smallest D',D0[0],float(D0[0]),'at (M1,M2,b,i1,i2,z,m,a1,a2,a) =',D0[1]);print('smallest gain',g0[0],float(g0[0]),'at',g0[1])
print('smallest gain by number z of common informed neighbours',{z:str(x) for z,x in sorted(byz.items())})
sys.exit(0 if D0[0]>1 and g0[0]>F(1,6) else 3)
