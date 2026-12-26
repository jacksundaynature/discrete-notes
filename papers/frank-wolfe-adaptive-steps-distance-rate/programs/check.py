"""Checks of the steps of the proofs. Iterates, scores and ratios are rational (exact);
norms, logarithms and cumulative margins are floating point."""
from fractions import Fraction as Q
import random, math

TRAP = [(Q(-1),Q(0)),(Q(1),Q(0)),(Q(-4),Q(1)),(Q(4),Q(1))]
RECT = [(Q(-1),Q(0)),(Q(1),Q(0)),(Q(-1),Q(1)),(Q(1),Q(1))]   # control

def lmo(V,p):
    x,y=p
    sc=[x*a+(y+Q(1,2))*b for a,b in V]
    m=min(sc)
    return [v for v,s in zip(V,sc) if s==m]

def r(p): return max(p[1],(abs(p[0])-Q(1,2))/4)
def move(p,v,g): return ((1-g)*p[0]+g*v[0],(1-g)*p[1]+g*v[1])
def norm(p): return math.hypot(p[0],p[1])
def candidates(p,v,rng):
    """step sizes an adaptive rule might try, chosen after seeing v"""
    out=[Q(0),Q(1),Q(5,6),Q(rng.randint(0,1000),1000),Q(1,rng.randint(2,50))]
    dx,dy=v[0]-p[0],v[1]-p[1]
    for num,den in ((-p[0],dx),(-p[1],dy),(-(p[0]*dx+p[1]*dy),dx*dx+dy*dy),
                    (-(p[0]*dx+(p[1]+Q(1,2))*dy),dx*dx+dy*dy)):   # reach x=0, y=0, nearest, line search
        if den and 0<=num/den<=1: out.append(num/den)
    return out

def interior(rng):
    w=[rng.randint(1,30) for _ in TRAP]; s=sum(w)
    return (sum(Q(a,s)*v[0] for a,v in zip(w,TRAP)),sum(Q(a,s)*v[1] for a,v in zip(w,TRAP)))

def one_step_test(rng,n=200000):
    worst=Q(10**9); wlog=-1e9; count=0; pts=list(TRAP)+[(Q(0),Q(1))]
    while count<n:
        if pts and rng.random()<0.1: p=pts[rng.randrange(len(pts))]
        else:
            p=interior(rng)
            k=rng.randint(0,6); p=(p[0]/2**k,p[1]/2**(rng.randint(0,6)))
            if not (p[1]<=1 and abs(p[0])<=1+3*p[1]): continue
        if r(p)<=0: continue
        for v in lmo(TRAP,p):
            for g in candidates(p,v,rng):
                q=move(p,v,g); ratio=r(q)/r(p)
                worst=min(worst,ratio); count+=1
                if ratio>0:
                    s=norm(p)+norm(q)
                    wlog=max(wlog,math.log(1/float(ratio))-6*s)
                if ratio<Q(1,16): raise AssertionError(("ratio",p,v,g))
    return count,worst,wlog

def trajectories(rng,runs=3000,T=60):
    margin=1e9
    for it in range(runs):
        p=(Q(0),Q(1)) if it%2 else TRAP[rng.randrange(4)]
        r0=r(p); S=norm(p); mode=it%3
        for k in range(T):
            opts=[(move(p,v,g)) for v in lmo(TRAP,p) for g in candidates(p,v,rng)]
            if mode==0:   # greedy: nearest to the solution
                q=min(opts,key=norm)
            elif mode==1: # greedy on r
                q=min(opts,key=r)
            else: q=opts[rng.randrange(len(opts))]
            p=q
            S+=norm(p)
            need=math.log(float(r0)*(k+2))/13
            margin=min(margin,S-need)
            if q[1].denominator>10**40: break
    return margin

rng=random.Random(174)
c,w,wl=one_step_test(rng)
print("one-step transitions:",c,"min r'/r =",w,"=",float(w),"(proof: >= 1/16)")
print("max of log(r/r') - 6(d+d'):",wl,"(proof: <= 0)")
print("min of S_T - log(r0 (T+1))/13 over trajectories:",trajectories(rng),"(proof: >= 0)")
# control 1: on the rectangle an adaptive rule reaches the solution exactly
p=(Q(0),Q(1))
v=[v for v in lmo(RECT,p) if v==(Q(1),Q(0))][0]; p=move(p,v,Q(1)); print("rectangle, after a full step:",p)
v=[v for v in lmo(RECT,p) if v==(Q(-1),Q(0))][0]; p=move(p,v,Q(1,2)); print("rectangle, after a half step:",p,"(the solution)")
# control 2: a too strong constant is rejected on the trapezoid
bad=0
for _ in range(20000):
    p=interior(rng)
    for v in lmo(TRAP,p):
        for g in (Q(1),Q(5,6)):
            if r(p)>0 and r(move(p,v,g))/r(p)<Q(1,2): bad+=1
print("control: transitions violating r' >= r/2:",bad,"(must be > 0)")
assert bad>0
# Proposition 4: exact line search / short step on [-1,1]x[0,1], f=(x^2+y^2)/2, start (0,1/4)
x,y=Q(0),Q(1,4)
for k in range(12):
    vx=Q(-1) if x>=0 else Q(1)
    dx,dy=vx-x,-y
    g=-(x*dx+y*dy)/(dx*dx+dy*dy)
    u=abs(x); D=(1+u)**2+y*y
    x,y2=x+g*dx,y+g*dy
    assert 0<=g<=1 and abs(x)==y*y/D and y2==(1+u)*y/D
    y=y2
    assert abs(x)<=2*y*y and 1/y**2<=16+7*(k+1)
print("Proposition 4: identities and y_k >= (16+7k)^(-1/2) hold exactly for k <= 12; y_12 =",float(y))
