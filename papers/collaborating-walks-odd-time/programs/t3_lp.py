"""Second route for T=3. D/q = p s^3 + int (l-s)^2 (l+(1+p)s) dnu, s=m_1/q in [0,1]; increasing in p, so take p=7/20.
Find W(y)=sum c_k y^k (k odd, c_k>=0) and e with, for all y in [0,1] and all s in a cell:
 (-) W(y)(1+y)^2+e >= (y+s)^2 (y-(1+p)s)
 (+) W(y)(1-y)^2-e <= p s^3+(y-s)^2 (y+(1+p)s)
Then D/q>=-e by (F). This file only proposes c,e in floats; t3_certificates.py checks them exactly."""
import numpy as np
from fractions import Fraction as F
from scipy.optimize import linprog
p=F(7,20); ks=(1,3,5,7,9,15)
Y=np.unique(np.concatenate([np.linspace(0,1,401),np.geomspace(1e-4,1,200)]))
def lp(sg):
    A=[];b=[]
    for s in sg:
        for sign in (1,-1):
            for y in Y:
                w=[y**k*(1+sign*y)**2 for k in ks]
                if sign==1: A.append([-x for x in w]+[-1]); b.append(-(y+s)**2*(y-1.35*s))
                else: A.append(w+[-1]); b.append(.35*s**3+(y-s)**2*(y+1.35*s))
    R=linprog([0]*len(ks)+[1],A_ub=A,b_ub=b,bounds=(0,None),method='highs'); return R.x
