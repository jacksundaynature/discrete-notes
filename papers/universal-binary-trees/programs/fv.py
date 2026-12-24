#!/usr/bin/env python3
"""The numbers f(n) of Proposition 10 (recursion (1) of doi:10.5281/zenodo.24567082) and v(n) of Proposition 9 for n <= 200.
For n = 33 the slots of a smallest solution are written down, and it is checked directly that every sequence of
requests fits. usage: fv.py [control]   (control: one slot of the list for n = 33 is made smaller by one)"""
import sys
from functools import lru_cache
sys.setrecursionlimit(10000)
N=200;f=[0]*(N+1);f[1]=1
@lru_cache(None)
def C(i,j):                      # least cost for the interval [i,j], and the position of the largest slot
    if i>j:return 0,None
    m=min(j-i+1,j//2);w,k=min((C(i,k-1)[0]+C(k+1,j)[0],k) for k in range(i,j+1));return f[m]+w,k
for n in range(2,N+1):f[n]=1+C(2,n)[0]
v=[0,1];S=[0]
for n in range(2,N+1):
    while len(S)<n:k=len(S);S.append(v[k]+S[(k-1)//2]+S[k//2])
    v.append(min(S[n-a-1]+v[a]+v[n//2] for a in range(1,n)))
def slots(i,j):                  # list of (position, capacity), from the root down
    if i>j:return []
    k=C(i,j)[1];return slots(k+1,j)+[(k,min(j-i+1,j//2))]+slots(i,k-1)
def fits(c,n):                   # c: capacities from the root down; every sequence of requests of size at most n fits
    @lru_cache(None)
    def ok(r,p):                 # r leaves left, slots c[p:] free; taking the first slot that is large enough is best
        for d in range(1,r//2+1):
            q=next((q for q in range(p,len(c)) if c[q]>=d),None)
            if q is None or not ok(r-d,q+1):return False
        return True
    return ok(n,0)
c=[m for k,m in slots(2,33)]
if 'control' in sys.argv:
    bad=[i for i in range(len(c)) if not fits(c[:i]+[c[i]-1]+c[i+1:],33)]
    print('n = 33, one slot smaller by one:',len(bad),'of',len(c),'lists fail');sys.exit(0 if bad else 1)
print('f(1..40)',*f[1:41]);print('v(1..40)',*v[1:41])
d=[n for n in range(1,N+1) if f[n]!=v[n]]
assert all(f[n]<v[n] for n in d)
print('f(n) < v(n) for',len(d),'of the n <=',N,'and f(n) = v(n) for the others; the first are',*('n=%d: %d, %d;'%(n,f[n],v[n]) for n in d[:6]))
print('largest v(n)/f(n) for n <= %d: %.5f'%(N,max(v[n]/f[n] for n in d)))
print('f(32), f(128)',f[32],f[128],'(the table of the record has 149, 1910)');assert (f[32],f[128])==(149,1910)
print('n = 33, slots from the root down:',*c);print('leaves',1+sum(f[m] for m in c),'all requests fit:',fits(c,33))
assert 1+sum(f[m] for m in c)==f[33]==154 and fits(c,33)
