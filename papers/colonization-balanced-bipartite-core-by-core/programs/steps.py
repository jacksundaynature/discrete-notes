"""Attempt to break every step of the proof on actual core-by-core orders.  NOT part of the proof: floating point, tolerance 1e-9.
  usage: steps.py seed trials [mode]
mode ok | lam (control: lam=1 always) | g (control: payments with g_k replaced by 1) | neq (control: a!=b, where Lemma 3.2 is not claimed)"""
import sys,random
from math import log,floor,lgamma
sd,tr=int(sys.argv[1]),int(sys.argv[2]);mode=sys.argv[3] if len(sys.argv)>3 else 'ok';rnd=random.Random(sd)
lp=lambda z:log(z) if z>1 else 0.
GI=lambda n:n*log(n)-lgamma(n+1) if n>0 else 0.
def G(y): n=int(floor(y+1e-12));return n*log(y)-lgamma(n+1) if n>0 else 0.
def P(y): n=int(floor(y+1e-12));return GI(n)+(y-n)*(GI(n+1)-GI(n))
names=['core (c>=1): net<=G(y)-G(w)','core (c=0): net<=P(y)-P(w)','inactive: net<=0','side sum 1/y<1','z: Z<=G^[l+1](y)','X0 step (w>1)','total C<=P(j)','C = direct sum','paid<=G_{c-1}(y/lam)']
cnt=[0]*9;bad=[0]*9;worst=[9e9]*9
def rec(i,sl):
    cnt[i]+=1;bad[i]+=sl<-1e-9;worst[i]=min(worst[i],sl)
for _ in range(tr):
    a=rnd.choice([2,2,3,3,4,5,7]);b=a+rnd.choice([1,3,8]) if mode=='neq' else a
    typ=rnd.randrange(4);m=a+b
    base=rnd.choice([1,2,5,20]);r=rnd.choice([1.0,1.3,1.8,2.5])
    lv=[min(3000,int(base*r**(m-1-k)*(1 if typ==0 else rnd.random()*2))) if typ<3 else rnd.choice([0,0,1,2,30,500]) for k in range(m)]
    if typ==2: rnd.shuffle(lv)
    # admissible sequence of sides
    while True:
        t=['A']*a+['B']*b;rnd.shuffle(t)
        if rnd.random()<.5: t=(['A']+['B']*b+['A']*(a-1)) if rnd.random()<.5 else (['B']+['A']*a+['B']*(b-1))
        if t[0]!=t[1]: break
    S={'A':b,'B':a};cnts={'A':a,'B':b};d=[S[t[k]]+lv[k] for k in range(m)];N=sum(lv)+m-1
    seen={'A':0,'B':0};I={'A':0.,'B':0.};c=[];g=[];rho=[];q=[]
    for k in range(m):
        o='B' if t[k]=='A' else 'A';q.append(seen[o]);seen[t[k]]+=1;I[t[k]]+=1/d[k]
        c.append(cnts[o]-seen[o]);g.append(cnts[t[k]]-seen[t[k]]);rho.append((cnts['B']-seen['B'])*I['A']+(cnts['A']-seen['A'])*I['B'])
    zt=t[m-1];z=max(k for k in range(m) if t[k]!=zt)
    js=sorted({rnd.randint(1,N) for _ in range(12)}|{1,2,min(N,a+b),N})
    for j in js:
        x=j/N;lam0=lambda s:max(1,x*s);y=[x*e for e in d]
        cost=[sum(lp(x/(rho[k]+r/d[k])) for r in range(0 if k<m-1 else 1,lv[k]+1)) for k in range(m)]
        R=[0.]*m;paid=[0.]*m;act=[False]*m
        for k in range(m-1):
            if k==z: act[k]|=rho[k]<x;continue
            if rho[k]<x:
                act[k]=True;lam=1 if mode=='lam' else lam0(S[t[k]])
                for i in range(k):
                    if t[i]!=t[k]:
                        u=lp(y[i]/((1 if mode=='g' else g[k])*lam));R[k]+=u;paid[i]+=u
                        if u>0: act[i]=True
        C=sum(cost);rec(7,1e-7-abs(C-sum(cost[k]+paid[k]-R[k] for k in range(m))))
        Zc=0
        for k in range(m-1):
            w=x*S[t[k]];net=cost[k]+paid[k]-R[k];lam=1 if mode=='lam' else lam0(S[t[k]])
            rec(8,sum(lp(y[k]/lam/e) for e in range(1,c[k]))-paid[k])
            if k==z:
                Zc=net;rec(4,sum(lp(y[k]/r) for r in range(1,lv[k]+2))-net);continue
            if not act[k]: rec(2,-net)
            elif c[k]: rec(0,G(y[k])-G(w)-net)
            else: rec(1,P(y[k])-P(w)-net)
        for T in 'AB':
            I1=[k for k in range(m-1) if t[k]==T and act[k] and c[k]>=1]
            if I1: rec(3,1-sum(1/y[k] for k in I1))
        w=x*a
        if w>1 and mode!='neq': rec(5,P(y[z]+y[m-1]-x)-Zc-cost[m-1]-(.12 if a==2 else .25))
        rec(6,P(j)-C)
print('mode',mode,'orders',tr)
for n,c_,b_,w_ in zip(names,cnt,bad,worst): print(f"  {n:34s} checks {c_:8d} fail {b_:6d} min slack {w_:.5f}")
