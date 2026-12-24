"""Simulation of the mean time for trees of cliques, floating point, against the bound (1.3) of Theorem 1.6 (smallest value over eps) and n-5/3.
Not part of the proofs and not run by run_all.sh; last digits can differ on another machine."""
import random,math
random.seed(5)
def sim(sz,par):
    T=len(sz);deg=[s-1 for s in sz];E=[]                       # an edge joins one port of each clique; ports are distinct vertices of degree s, others have degree s-1
    ports=[0]*T
    for j in range(1,T): E.append((par[j],ports[par[j]],j,ports[j]));ports[par[j]]+=1;ports[j]+=1
    a=[0]*T;pi=[set() for _ in sz];t=0;a[0]=1                  # a: informed vertices that are not ports; the start is not a port
    while any(a[i]+len(pi[i])<sz[i] for i in range(T)):
        ev=[]
        for i,s in enumerate(sz):
            k=ports[i];x,y=a[i],len(pi[i])
            if x+y==0 or x+y==s: continue
            p,q=1/(s-1),1/s;ux=s-k-x;uy=k-y                    # push&pull rate of an edge: 1/d+1/d'
            if ux: ev.append((ux*(x*2*p+y*(p+q)),0,i))
            if uy: ev.append((uy*(x*(p+q)+y*2*q),1,i))
        for i,pu,j,pv in E:
            if (pu in pi[i])!=(pv in pi[j]): ev.append((1/sz[i]+1/sz[j],2,(i,pu,j,pv)))
        R=sum(e[0] for e in ev);t+=random.expovariate(R);r=random.random()*R
        for e in ev:
            r-=e[0]
            if r<=0: break
        if e[1]==0: a[e[2]]+=1
        elif e[1]==1: i=e[2];pi[i].add(random.choice([z for z in range(ports[i]) if z not in pi[i]]))
        else: i,pu,j,pv=e[2];pi[i].add(pu);pi[j].add(pv)
    return t
def bound(n,d):
    H=sum(1/i for i in range(1,d+1));return min(n/(2*(1-2*e))+n/(d+1)*(1/e+8*H) for e in [k/1000 for k in range(1,480)])
def run(name,sz,par,N):
    x=[sim(sz,par) for _ in range(N)];m=sum(x)/N;se=(sum((y-m)**2 for y in x)/(N-1)/N)**.5;n=sum(sz);d=min(sz)-1;print('%-34s min degree %5d n %6d mean/n %.4f +- %.4f  bound A/n %.4f  (n-5/3)/n %.4f'%(name,d,n,m/n,se/n,bound(n,d)/n,1-5/3/n),flush=True)
row=lambda T:[None]+list(range(T-1))
for s,T,N in ((29,20,200),(100,20,100),(400,20,40),(1000,20,20)): run('row of %d cliques of %d'%(T,s),[s]*T,row(T),N)
s=400;sz=[s];pa=[None];h=0
for _ in range(12): sz+=[52,s];pa+=[h,h];h=len(sz)-1
run('hubs of 400 with leaves of 52',sz,pa,40)
run('star: 400 and 12 of 100',[400]+[100]*12,[None]+[0]*12,40)
