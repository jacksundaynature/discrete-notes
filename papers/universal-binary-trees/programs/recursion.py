#!/usr/bin/env python3
"""The numbers v(n) of Proposition 9, compared with u(n) for n <= 20. usage: recursion.py"""
u=[0,1,2,3,5,6,9,10,14,16,19,21,28,30,34,36,44,47,54,57,64]
v=[0,1];S=[0]
def s(m):
    while len(S)<=m:
        k=len(S);S.append(v[k]+S[(k-1)//2]+S[k//2])
    return S[m]
for n in range(2,32):
    w=[(s(n-a-1)+v[a]+v[n//2],a) for a in range(1,n)];m=min(w)[0];v.append(m)
    print('n',n,'v',m,'a',[a for x,a in w if x==m],'' if n>20 else 'u = v' if u[n]==m else 'FAIL')
assert v[:21]==u;print('v(n) = u(n) for n <= 20: OK')
