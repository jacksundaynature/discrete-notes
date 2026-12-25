#!/usr/bin/env python3
"""Checks of Sections 2, 3 and 4 from the rule (R) alone.  usage: check_schedule.py HMIN HMAX [nogames]
For all a<b with HMIN<=a+b<=HMAX and all r with gcd(a,b,r)=1 one game with a large C=r mod h is computed, and the rows Y_t, the times
alpha_t, omega_t and the kinks are read from it, for the laps 0..T, T=floor(h/2)+6.  Checked with assert:
  (S2) Lemma 2.1 and 2.2 (times, c-points);  Lemma 2.3 (slopes, 0<=j<=2L);  formula (3) (lineages);
  (S4) if gcd(a,b)>1: Lemmas 4.1, 4.2, 4.3 and 4.4;
  (G)  unless nogames: for every c=r mod h with b<c<=bound+3h: the order conditions of Lemma 2.4 hold for c>=bound (laps up to T), and
       whenever they hold, z is given by the schedule, compared for 0<=n<(T-1)c.  bound = N1 if gcd(a,b)=1, h(w+2) otherwise.
Counters that begin with 'control' count the failures of a statement that was made wrong on purpose."""
import sys
from math import gcd
from collections import Counter
st=Counter()
def sim(a,b,c,N):
    z=bytearray(N)
    for n in range(N):
        if not((n>=a and z[n-a]) or (n>=b and z[n-b]) or (n>=c and z[n-c])):z[n]=1
    return z
def schedule(a,b,r,T):
    h=a+b;C=r+(T+5)*h;Z=sim(a,b,C,C*(T+1))
    on=[{} for _ in range(T+1)];off=[{} for _ in range(T+1)];ev=[[] for _ in range(h)]
    for x in range(h):
        v=0
        for n in range(x,C*(T+1),h):
            if Z[n]!=v:
                v=Z[n];t,q=divmod(n,C);d=on if v else off
                assert x not in d[t];d[t][x]=q;ev[x].append((t,q,v))
    Y=[{n%h for n in range((t+1)*C-h,(t+1)*C) if Z[n]} for t in range(T+1)]
    return on,off,Y,ev
def section2(a,b,r,T,on,off,Y):
    """returns for each lap the dictionaries E and theta of the lineages; c-points are left out"""
    h=a+b;w=b-a;L=h//gcd(a,b);E=[{x:0 for x in on[0]}];th=[dict(on[0])]
    for t in range(T):
        for x,q in off[t+1].items():
            assert on[t][(x-r)%h]==q and (x-r)%h in E[t]                 # (F2), and no c-point switches anything off
        e={};q0={}
        for x,q in on[t+1].items():
            p=(x+a)%h;m=(x-a)%h;cand=[]
            if p in Y[t]:cand.append((on[t][(p-r)%h]+b,1,(p-r)%h))
            if m in Y[t]:cand.append((on[t][(m-r)%h]+a,-1,(m-r)%h))
            st['times']+=1
            if cand:
                v,s,y=max(cand);assert v==q;e[x]=E[t][y]+s;q0[x]=th[t][y]
                assert 0<=q0[x]<b and 2*q==2*q0[x]+(t+1)*h+e[x]*w
            else:
                st['c-points']+=1;assert t>=1 and q==on[t-1][(x-2*r)%h] and (x-2*r)%h in E[t-1]
        E.append(e);th.append(q0)
    for t in range(T+1):
        for u in E[t]:
            for j in range(2*L+1):
                v=(u+j*a)%h
                if v in E[t]:
                    d=2*(on[t][u]-on[t][v]);f=w*j-(j&1)*h;st['slopes']+=1;assert d<=f;st['control: slope bound less h/2']+=d>f-h
    return E
def section4(a,b,r,T,on,Y,E):
    h=a+b;d=gcd(a,b);L=h//d;K=[{}];V=[{}];line=lambda x,t:(x-t*r)%d
    for i,x in enumerate(x for x in range(h) if x not in Y[0] and (x+a)%h not in Y[0]):K[0][i]=x;V[0][i]=0
    for t in range(T):
        kn={x for x in range(h) if x not in Y[t+1] and (x+a)%h not in Y[t+1]};k={};v={};old=set(K[t].values())
        for i,x in K[t].items():
            p=(x+r)%h;s=1 if p in Y[t+1] else -1
            if (x+a)%h not in old and (x-a)%h not in old:k[i]=(p+s*a)%h;v[i]=V[t][i]+s
        assert set(k.values())==kn and len(k)==len(kn);K.append(k);V.append(v)
    n=[Counter(line(x,t) for x in K[t].values()) for t in range(T+1)]
    assert len({n[0][k] for k in range(d)})==1
    for t in range(T+1):
        on_line={}
        for x,e in E[t].items():on_line.setdefault(line(x,t),[]).append(e)
        for i,x in K[t].items():
            for e in on_line.get(line(x,t),[]):
                st['Lemma 4.1']+=1;g=abs(e+V[t][i]);assert g<=L-3;st['control: 4.1 with L-5']+=g>L-5
            for k,y in K[t].items():
                if line(y,t)==(line(x,t)+r)%d:
                    st['Lemma 4.2']+=1;g=abs(V[t][k]-V[t][i]);assert g<=L+1;st['control: 4.2 with L']+=g>L
        for k in range(d):
            if n[t][(k+r)%d]==0:
                if t<T:
                    for x in on[t+1]:
                        if line(x,t+1)==k:st['Lemma 4.3(a)']+=1;assert x in E[t+1] and (x+a)%h in Y[t] and on[t][(x+a-r)%h]+b==on[t+1][x]
                if t+L//2<=T:st['Lemma 4.3(b)']+=1;assert n[t+L//2][k]==0
        if E[t]:
            g=max(E[t].values())-min(E[t].values());st['Lemma 4.4']+=1;assert g<=2*h-3;st['max of spread of E, in 1/1000 of h']=max(st['max of spread of E, in 1/1000 of h'],1000*g//h)
            tm=[on[t][x] for x in E[t]];S=max(tm)-min(tm);B=2*(b-1)+(2*h-3)*(b-a);st['S<=S_0 (proof of Theorem 1)']+=1;assert 2*S<=B
            st['max of S/S_0, in 1/1000']=max(st['max of S/S_0, in 1/1000'],2000*S//B)
def games(a,b,r,T,ev):
    h=a+b;w=b-a;bound=(w*(h+1)+2*h)/2 if gcd(a,b)==1 else h*(w+2);need=0
    for x in range(h):
        al=[(s+k,q+dl,v,i) for i,(y,dl,k) in enumerate(((x,0,0),(x-a,a,0),(x-b,b,0),(x-r,0,1))) for s,q,v in ev[y%h]]
        for s,q,v,i in al:
            for s2,q2,v2,k in al:
                if s<s2<=T and ((v and not v2) or (i==0 and not v and v2) or (k==0 and v2 and not v)):need=max(need,(q-q2)/(s2-s))
    assert need<=bound
    c=r
    while c<=b:c+=h
    while c<=bound+3*h:
        N=c*(T-1);z=sim(a,b,c,N);ok=True
        for x in range(h):
            u=bytearray(N);s0=None
            for s,q,v in ev[x]+[(T+1,0,0)]:
                if v:s0=s*c+q
                elif s0 is not None:
                    for m in range(s0,min(N,s*c+q),h):u[m]=1
                    s0=None
            if any(u[m]!=z[m] for m in range(x,N,h)):ok=False;break
        if c>=need:assert ok;st['games with the order conditions']+=1
        if c>=bound:assert ok;st['games with c>=bound']+=1
        if not ok:st['control: games below the bound that differ']+=1
        c+=h
if __name__=='__main__':
    h0,h1=int(sys.argv[1]),int(sys.argv[2]);full=len(sys.argv)<4
    for h in range(h0,h1+1):
        for a in range(1,(h+1)//2):
            b=h-a
            for r in range(h):
                if gcd(gcd(a,b),r)>1:continue
                T=h//2+6;st['triples (a,b,r)']+=1;on,off,Y,ev=schedule(a,b,r,T);E=section2(a,b,r,T,on,off,Y)
                if gcd(a,b)>1:section4(a,b,r,T,on,Y,E)
                if full:games(a,b,r,T,ev)
    print('a+b=%d..%d: no assertion failed'%(h0,h1))
    for k in sorted(st):print('  %s: %d'%(k,st[k]))
