"""Exact test of the rates in Section 4 (c1 in A, c2 in B).  e,f = occupied cores other than c1,c2.  Fractions only."""
from fractions import Fraction as F
import sys
def opp(mx,ctl=0):
    n=bad=0;ex=set()
    for a in range(2,mx+1):
     for b in range(2,mx+1):
      for L1 in range(1,4):
       for L2 in range(1,4):
        D1=b+L1;D2=a+L2
        for e in range(a):
         for f in range(b):
          # neither centre: births have rate >=1
          if (e>=1 and f>=1) or (e+f==1):
              R=F((b-f)*e,b)+F((a-e)*f,a); n+=1; bad+=R<1+ctl
          # c1 only (g others of A empty); birth of an A vertex needs f>=1
          g=a-1-e
          if f>=1 and g>=1:
              R0=F((b-f)*e,b)+F(g*f,a); n+=1
              if R0<1:
                  ok=(e==0 and f==1 and R0==1-F(1,a)) or (a,b,e,f,R0)==(3,2,1,1,F(5,6))
                  bad+=not ok; ex.add((a,b,e,f) if a<=4 and b<=4 else 'e=0,f=1')
    return n,bad,sorted(map(str,ex))
print("opposite sides:",opp(9)); print("control (>=1.01):",opp(9,F(1,100))[:2])
