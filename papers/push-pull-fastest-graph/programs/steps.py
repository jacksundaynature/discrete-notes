"""Tests of the steps of the lower bound on graphs.  Exact fractions for rates, floating point for exponentials.  Not part of the proofs.
Exit status 3 if a step fails or a control does not fail."""
import random,math,sys
from fractions import Fraction as F
from small import g6
random.seed(4);bad={};ctl={}
def chk(k,v,t=bad): b=t.setdefault(k,[0,0]);b[0]+=1;b[1]+=not v
def rates(n,E):
    d=[0]*n
    for i,j in E:d[i]+=1;d[j]+=1
    N=[{} for _ in range(n)]
    for i,j in E:N[i][j]=N[j][i]=F(1,d[i])+F(1,d[j])
    return d,N,[sum(x.values()) for x in N]
G=[g6(l) for l in open(sys.argv[1])];G=[g for g in G if g[0]<=6]
for n,E in G:                                    # A(S) <= 2|S| + eta n for all S
    d,N,q=rates(n,E);x=sum(max(0,y-2) for y in q)
    chk('sum of q = 2n',sum(q)==2*n)
    for s in range(1,2**n-1):
        A=sum(r for u in range(n) if s>>u&1 for v,r in N[u].items() if not s>>v&1);z=bin(s).count('1')
        chk('Lemma 3.1: A(S) <= 2|S| + eta n',A<=2*z+x);chk('A(S) <= 2|S|',A<=2*z,ctl)
# Theorem 1.1: (n-1)/(2n-1) (log(n-1)+gamma) <= a(G,v), exact a for all graphs with at most 6 vertices
from small import times
for n,E in [g for g in G if g[0]<=6]:
    d,a=times(n,E);c=(n-1)/(2*n-1);m=float(min(a))
    chk('Theorem 1.1 for the best start',c*(math.log(n-1)+.5772156649)<=m*(1+1e-12));chk('Theorem 1.1 with 1/2+0.4 in place of 1/2',(c+.4)*(math.log(n-1)+.5772156649)<=m,ctl)
# Lemma 2.1 against simulation: P(every v in W has a ring near it by time t) in the one-clock and in the two-clock model
def wheel(n):return n,[(i,i%(n-1)+1) if i<i%(n-1)+1 else (i%(n-1)+1,i) for i in range(1,n)]+[(0,i) for i in range(1,n)]
R=4000
for n,E in (wheel(12),(12,[(0,i) for i in range(1,12)]),(12,[(i,i+1) for i in range(11)]),(12,[(i,j) for j in range(12) for i in range(j)])):
    d,N,q=rates(n,E);W=range(1,n);L=[(u,v,float(N[u][v])) for u,v in E]
    for t in (.7,1.2):
        two=one=0
        for _ in range(R):
            a=set();b=set()
            for u,v,r in L:
                if random.random()<-math.expm1(-r*t):a|={u,v}
                if random.random()<-math.expm1(-r*t):b.add(u)
                if random.random()<-math.expm1(-r*t):b.add(v)
            one+=all(v in a for v in W);two+=all(v in b for v in W)
        ex=math.prod(1-math.exp(-float(q[v])*t) for v in W);se=(ex*(1-ex)/R)**.5+1/R
        chk('two clocks: frequency = product within 5 s.e.',abs(two/R-ex)<=5*se);chk('product <= exp(-m)',ex<=math.exp(-sum(math.exp(-float(q[v])*t) for v in W)))
        chk('one clock: frequency = product within 5 s.e.',abs(one/R-ex)<=5*se,ctl)
# the last step of Theorem 1.2: 8 sum 2^-j (log(y)/2+(j+2)log2-11)^+ + 1 < y/2 for y >= 16.5
f=lambda y:8*sum(2.**-j*max(0,.5*math.log(y)+(j+2)*math.log(2)-11) for j in range(200))+1
for k in range(3000):
    y=16.5*1.01**k;chk('scalar inequality for y >= 16.5',f(y)<y/2);chk('scalar inequality with 1 in place of 11',8*sum(2.**-j*max(0,.5*math.log(y)+(j+2)*math.log(2)-1) for j in range(200))+1<y/2,ctl)
for t,x in (('',bad),('control ',ctl)):
    for k,v in x.items():print('%-52s tested %8d failures %d'%(t+k,*v))
sys.exit(3 if any(v[1] for v in bad.values()) or not all(v[1] for v in ctl.values()) else 0)
