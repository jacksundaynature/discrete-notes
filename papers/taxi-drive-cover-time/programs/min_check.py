# Theorem 3: exact inequality for 16<=n<=401 with the bounds of the proof; trees n<=15 by enumeration; analytic part sampled.
from fractions import Fraction as F
import math
from trees import *
from bounds_fn import *
H=[F(0)]
for i in range(1,402): H.append(H[-1]+F(1,i))
bad=0
for n in range(4,16):
    vals=[]
    for a in trees(n):
        D=dist(a); s=[sum(d) for d in D]; L=[v for v in range(n) if len(a[v])==1]; vals.append((sum(s)*H[len(L)]-F(sum(s[v] for v in L),len(L)),len(L)))
    m=min(vals)[0]; w=[l for v,l in vals if v==m]; bad+= w!=([2] if n<=9 else [n-1])
print('n<=15 minimum: path for n<=9, star for 10..15; bad',bad)
c=0; tight=None
for n in range(16,402):
    star=2*(n-1)**2*H[n-1]-(2*n-3)
    for l in range(2,n-1):
        c+=1; bad+= not B(n,l)*H[l]-sb(n,l)>star
print('16<=n<=401: pairs',c,'bad',bad)
ctl=sum(not B(n,l)*H[l]-sb(n,l)>star for n,star in [(9,2*64*H[8]-15)] for l in range(2,8)); print('control n=9 (must fail):',ctl)
# analytic part, m=n-1>=400
g=0.5772156649
def ok1(m,l): lam=l/m; return (1+lam-3/m)*(math.log(l)+g-.5)>2/math.sqrt(lam)
def ok2(m,l): return (m/l+1)/2*(math.log(l)+g)>2*(math.log(m)+g+1/(2*m))+.5+1/(2*m)
for m in (400,401,500,1000,5000,10**5):
    for l in range(2,m,max(1,m//3000)): bad+= not (ok1(m,l) if 6*l>=m else ok2(m,l))
print('analytic inequalities, bad',bad); raise SystemExit(bad>0 or ctl==0)
