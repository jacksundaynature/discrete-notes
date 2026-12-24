"""Lemma 5.2(a): X-type kinks x of K_t, t>=1, |r|<delta, laps 0..11; B is read from the sequence. usage: check_births.py hmin hmax"""
import sys
from collections import Counter
from rowlib import *
C=Counter(); ex={}
def rec(k,ok,x):
    C[k,bool(ok)]+=1
    if not ok: ex.setdefault(k,x)
for h in range(int(sys.argv[1]),int(sys.argv[2])+1):
    for a in range(1,(h+1)//2):
        b=h-a; d=delta(a,b)
        for r in [x%h for x in range(1-d,d)]:
            T=12; c=(T+4)*h+r; z=seq(a,b,c,(T+1)*c); Y=rows(z,c,h,T); K=[kinks(y,a,h) for y in Y]
            for t in range(1,T):
                for x in xtype(K[t],a,r,h):
                    X=(a,b,r,t,x); minus=(x+r)%h not in Y[t+1]; rec('x is isolated',(x+a)%h not in K[t] and (x-a)%h not in K[t],X)
                    x0=(x-t*(r+a))%h; g=(x-r+a)%h; B=next(m-(t-1)*c for m in range((t-1)*c+(g-(t-1)*c)%h,t*c+h,h) if z[m])
                    rec('5.2(a) sign - if and only if B<x_0+ta',minus==(B<x0+t*a),X); rec('x_0 and x_0+r are in K_0',x0 in K[0] and (x0+r)%h in K[0],X)
                    rec('control: B<x_0+ta always',B<x0+t*a,X)
for k in sorted(C,key=str): print(*k,C[k])
print('first exceptions:'); [print(' ',k,ex[k]) for k in sorted(ex)]
