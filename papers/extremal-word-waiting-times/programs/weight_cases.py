# Checks the inequalities used in the proof of Theorem 4 (fixed number of ones), word by word, in integers/rationals.
import itertools, sys
from fractions import Fraction as F
from weight import words, claim
bad=0; cnt=0; crit=0; ctl=0
P=[F(1,100),F(1,5),F(1,2),F(4,5),F(99,100)]
for r in range(2,8):
    for N in range(1,{2:30,3:20,4:16,5:14,6:12,7:9}[r]+1):
        cl=claim(r,N)
        b=-(-N//(r+1))
        for w in words(r,N):
            x=[i for i,c in enumerate(w) if c]; g=[x[0]]+[x[i+1]-x[i]-1 for i in range(r-1)]+[len(w)-1-x[-1]]
            n=len(w); by={}
            for k in range(1,n):
                if w[:k]==w[n-k:]:
                    j=sum(w[:k])
                    if j: 
                        bad+= (r-j) in by; by[r-j]=N-(k-j)          # at most one border for each i; L_i
                    else: bad+= k>min(g[0],g[-1])
            for i,L in by.items():
                cnt+=1; m=-(-(r+1)//i); bad+= N>m*L; ctl+= N>(m-1)*L   # (4.2); control with one window fewer
            if 1 in by: bad+= set(by)!=set(range(1,r)) or any(by[i]!=i*by[1] for i in by)
            elif cl and r>=3 and (r,N)!=(3,2):
                if 2 in by and by[2]<=b:
                    crit+=1; bad+= not(r==4 and N==3*b and 3 not in by)
                bad+= any(by[i]<=b for i in by if i>=3) or (N+1)//2<=b
                for p in P:
                    q=1-p; s=sum(p**(i-1)*q**(by[i]-b) for i in by)+p**(r-2)*q**(N-b-min(g[0],g[-1])); bad+= s>=1
print('borders with a one:',cnt,'; critical words r=4, N=3b:',crit,'; bad',bad,'; control violated',ctl); sys.exit(bad>0 or ctl==0)
