"""Checks of the losses in the proof of Theorem 2 for larger degrees (floating point, kappa=(1-sqrt(3/5))^2).  Exit status 3 on a failure or an undetected control.
1. (m+1)(e+1)/(m+e+1)-1-(3/5)m <= kappa e for 0<=m,e<400.   2. sum of the positive losses at sets with one boundary vertex <= kappa(n-1), for random orders of
chains of complete graphs, joined directly or by single vertices adjacent to a part of the complete graph before (all three cases of the charging argument)."""
import random,sys
random.seed(6);K=(1-.6**.5)**2;b1=c1=0
for m in range(400):
    for e in range(400):
        x=(m+1)*(e+1)/(m+e+1)-1-.6*m;b1+=x>K*e+1e-9;c1+=x>.95*K*e+1e-9
print('scalar inequality: tested',160000,'failures',b1,' control 0.95 kappa:',c1)
b2=c2=N=pos=0;case=[0,0,0];hi=0
for _ in range(3000):
    nb=[];last=None
    def new():nb.append(set());return len(nb)-1
    def edge(u,v):nb[u].add(v);nb[v].add(u)
    for _ in range(random.randint(1,8)):
        s=random.choice((1,1,2,3,6,10,20,40));V=[new() for _ in range(s)]
        for i,u in enumerate(V):
            for v in V[:i]:edge(u,v)
        if last is not None:edge(last,V[0])
        last=random.choice(V)
        if random.random()<.6:
            w=new();q=random.choice((1,2,s));[edge(w,v) for v in random.sample(V,min(q,s))];last=w
    n=len(nb)
    if n<3:continue
    S={0};B=set(nb[0]);tot=0;pv=pi=None
    while B:
        if len(B)==1:
            v=next(iter(B));I=nb[v]&S;i=len(I);p=1-(1-i/len(nb[v]))
            q=1-i/len(nb[v])
            for u in I:q*=1-1/len(nb[u])
            L=1/(1-q)-1-.6*len(nb[v]-S)
            if L>1e-12:
                assert i==1;pos+=1;tot+=L;u=next(iter(I));case[0 if u!=pv else 1 if pi==1 else 2]+=1
            pv,pi=v,i
        v=random.choice(sorted(B));S.add(v);B|=nb[v];B-=S
    N+=1;hi=max(hi,tot/(n-1));b2+=tot>K*(n-1)+1e-9;c2+=tot>.5*K*(n-1)
print('orders',N,'positive losses',pos,'in cases 1,2,3:',case,' failures',b2,' control 0.5 kappa:',c2,' largest sum/(n-1): %.5f, kappa %.5f'%(hi,K))
sys.exit(3 if b1 or b2 or not c1 or not c2 or not all(case) else 0)
