"""Checks for Section 6 (Theorems 4-6), exact rational arithmetic, standard library only.
Written from the statements in the paper; the programs of ANS-733 were not seen.
 1. phi' = N/(SQP) at rational points, against phi' = s'/s - (w'/w)'/(w'/w) - sum alpha_i sigma_i/x_i - w'/w, and deg N <= 3n-2
 2. formula for G' in the proof of Theorem 6, against a derivative computed from truncated power series
 3. Sturm counts of the zeros of N in Z, all species on one side: at most 1 under the condition of Theorem 6"""
import random,sys
from fractions import Fraction as Fr
bad=0
def say(ok,msg):
    global bad
    if not ok: bad=1
    print(('ok   ' if ok else 'FAIL ')+msg,flush=True)
# polynomials: lists of Fractions, lowest degree first
def trim(p):
    while p and p[-1]==0: p.pop()
    return p
def add(p,q,c=1):
    r=[Fr(0)]*max(len(p),len(q))
    for i,a in enumerate(p): r[i]+=a
    for i,a in enumerate(q): r[i]+=c*a
    return trim(r)
def mul(p,q):
    if not p or not q: return []
    r=[Fr(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): r[i+j]+=a*b
    return trim(r)
def der(p): return trim([i*a for i,a in enumerate(p)][1:])
def ev(p,t):
    v=Fr(0)
    for a in reversed(p): v=v*t+a
    return v
def polys(al,d,r,sg):
    n=len(al); X=[[r[i],sg[i]] for i in range(n)]
    P=[Fr(1)]
    for x in X: P=mul(P,x)
    def comb(c):
        out=[]
        for i in range(n):
            q=[c[i]*sg[i]]
            for j in range(n):
                if j!=i: q=mul(q,X[j])
            out=add(out,q)
        return out
    S=add([Fr(0)]+comb(al),P,-1); Q=comb(d); B=comb([a+b for a,b in zip(al,d)])
    N=add(add(mul(mul(der(S),Q),P),mul(mul(S,der(Q)),P),-1),mul(mul(S,Q),B),-1)
    return P,S,Q,N
def rem(a,b):
    a=a[:]
    while len(a)>=len(b):
        c=a[-1]/b[-1]; k=len(a)-len(b)
        for i,y in enumerate(b): a[i+k]-=c*y
        a.pop(); trim(a)
    return a
def sturm(p):
    c=[p,der(p)]
    while c[-1]:
        q=[-x for x in rem(c[-2],c[-1])]
        if q: m=abs(q[-1]); q=[x/m for x in q]
        c.append(q)
    return c[:-1]
def var(vals):
    v=[x for x in vals if x!=0]; return sum((a<0)!=(b<0) for a,b in zip(v,v[1:]))
def at(c,t): return var([ev(p,t) for p in c])
def atinf(c): return var([p[-1] for p in c])
def zeros(al,d,r,sg):
    """number of distinct zeros of N in Z=(z,oo); all sg>0 and sum(al)>1, so s increases from -1 to sum(al)-1"""
    P,S,Q,N=polys(al,d,r,sg); c=sturm(N); hi=Fr(1)
    while ev(S,hi)<=0: hi*=4
    lo=Fr(0)
    for _ in range(400):
        m=(lo+hi)/2; m=m if lo==0 or hi/lo<4 else Fr(int(m*2**20)+1,2**20) if m<1 else m
        if ev(S,m)>0: hi=m
        else: lo=m
        if lo>0 and ev(N,lo)!=0 and at(c,lo)-at(c,hi)==0: return at(c,hi)-atinf(c)   # no zero of N in (lo,hi], and z lies there
    return None
R=random.Random(733)
q=lambda lo,hi:Fr(R.randint(int(lo*1000),int(hi*1000)),1000)
wide=lambda k:Fr(10)**R.randint(0,k)*q(1,9)
# 1
cnt=top=0
for _ in range(60):
    n=R.randint(1,8); sg=[R.choice((1,-1))*q(.1,5) for _ in range(n)]; r=[q(.2,5) for _ in range(n)]; al=[q(5,9) for _ in range(n)]
    d=[(1 if s>0 else -1)*q(.05,3) for s in sg]; P,S,Q,N=polys(al,d,r,sg)
    assert len(N)-1<=3*n-2; top+=len(N)-1==3*n-2
    T=min([-r[i]/sg[i] for i in range(n) if sg[i]<0] or [Fr(10)])
    for k in range(1,6):
        t=T*Fr(k,6); x=[r[i]+sg[i]*t for i in range(n)]
        s=sum(a*g*t/y for a,g,y in zip(al,sg,x))-1; s1=sum(a*g*b/y**2 for a,g,b,y in zip(al,sg,r,x))
        v=sum(a*g/y for a,g,y in zip(d,sg,x)); v1=-sum(a*g*g/y**2 for a,g,y in zip(d,sg,x))
        if s==0: continue
        # log(-u'/w') = log s - log A - log w - log v + const
        direct=s1/s-sum(a*g/y for a,g,y in zip(al,sg,x))-v-v1/v
        assert ev(N,t)/(ev(S,t)*ev(Q,t)*ev(P,t))==direct; cnt+=1
say(cnt>250 and top>0,f"identity for phi' at {cnt} points, degree at most 3n-2 in 60 systems, equal to 3n-2 in {top}")
# 2
cnt=neg=0
for _ in range(400):
    n=R.randint(1,12); a=[wide(3) for _ in range(n)]; d=[q(0,1.5) for _ in range(n)]; d[0]=q(.1,1); t=wide(3)
    v=[1/(t+b) for b in a]; W=[None]+[sum(e*y**j for e,y in zip(d,v)) for j in (1,2,3)]
    f=sum(e*b*y**2 for e,b,y in zip(d,a,v))-sum(e*b*y**3 for e,b,y in zip(d,a,v))/W[1]+t*(W[3]/W[1]-(W[2]/W[1])**2)
    # G(t+h) to first order: v_i(t+h)=v_i-h v_i^2
    W1=(W[1],-W[2]); W2=(W[2],-2*W[3]); quo=(W2[0]/W1[0],(W2[1]*W1[0]-W2[0]*W1[1])/W1[0]**2); g=(W1[0]-quo[0],W1[1]-quo[1])
    G,G1=t*g[0],g[0]+t*g[1]; assert G1==f
    m=min(b for b,e in zip(a,d) if e>0)
    if sum(e*m/b for e,b in zip(d,a))>=1: cnt+=1; assert G>=0 and G1>=0
    elif G<0 or G1<0: neg+=1
say(cnt>50 and neg>50,f"formula for G' in 400 systems; G, G' >= 0 in all {cnt} systems with the condition; control: not in {neg} of the others")
# 3
for name,cond in (("with the condition",True),("control, without it",False)):
    h={};k=0
    while k<400:
        n=R.randint(2,5); r=[wide(9) if not cond else wide(1) for _ in range(n)]; r[0]=Fr(1); sg=[Fr(1)]*n
        d=[q(.05,.95) for _ in range(n)]; m=min(r); c=sum(e*m/b for e,b in zip(d,r))
        if (c>=1)!=cond: continue
        al=[Fr(0)]*n; al[0]=1+Fr(R.randint(1,60),R.choice((100,1000,10000)))
        for i in range(1,n): al[i]=q(0,2)
        z=zeros(al,d,r,sg); assert z is not None; h[z]=h.get(z,0)+1; k+=1
    say((max(h)<=1) if cond else max(h)>=3,f"Theorem 6, {name}: 400 systems, zeros of phi' in Z: {dict(sorted(h.items()))}")
E5=[("E1",(Fr(1,4),)*2,(Fr(649,640),1),10**10),("E2",(Fr(1,2),)*2,(Fr(803,800),1),10**10),("E3",(Fr(3,4),)*2,(Fr(3203,3200),1),10**9),("E4",(Fr(9,10),)*2,(Fr(4001,4000),3),10**10),("E5",(Fr(1,2),Fr(0)),(Fr(803,800),1),10**10)]
res=[zeros([Fr(x) for x in al],list(d),[Fr(1),Fr(c)],[Fr(1)]*2) for _,d,al,c in E5]
ctl=[zeros([Fr(x) for x in al],[Fr(1)]*2,[Fr(1),Fr(c)],[Fr(1)]*2) for _,d,al,c in E5]
say(res==[3]*5 and ctl==[1]*5,f"E1-E5: zeros of phi' in Z {res}; control with gaps 1: {ctl}")
print("RESULT all checks passed" if not bad else "RESULT some checks failed"); sys.exit(bad)
