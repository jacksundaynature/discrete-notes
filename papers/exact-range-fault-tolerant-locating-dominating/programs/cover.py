"""d>=41: every s with 2d-1<=s<=2d+10 has a base system, a number t and the least delta; checked for d<1000 (the proof gives the inequalities for all d)"""
import json
from base import group,good
base=json.load(open('base.json'))
assert all(good(w,k,x,C) or (k==0 and C==[]) for w,k,x,C in base.values())
for d in range(41,1000):
    for s in range(2*d-1,2*d+11):
        par=s%2;c=(s-1)//2-d+2 if par else s//2-d+1;assert 1<=c<=6
        g,per=group(par,c);w,k,x,C=base['%d,%d,%d'%(par,c,s%per)];t=(s-w)//g
        assert g*t+w==s and t>=3 and w<=g*(t-1) and (g*(t-1)+w)%2==0 and g*t%2==0 and (g*g*t*(t-1)//2+g*t*w)%3==0
        assert k+(s-w)//2==d-2 and base['%d,%d,g'%(par,c)][1]+(s-g)//2==d-2 and x==s*(d-2)%3
print('bases',len(base),'cover ok')
