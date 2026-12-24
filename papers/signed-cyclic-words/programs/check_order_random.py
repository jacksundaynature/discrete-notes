"""Theorem 8.1. random start words of length up to 30, many pairs lost: the reductions in a random order against the final word. usage: check_order_random.py seed trials"""
import random,sys
from collections import Counter
from words import run
rg=random.Random(int(sys.argv[1])); C=Counter()
for _ in range(int(sys.argv[2])):
    l=rg.randint(6,30); s=[rg.choice((-1,1)) for _ in range(l)]; m=rg.choice((1,2,4,9)); e=[rg.choice((0,rg.randint(0,m))) for _ in range(l)]
    if len(set(s))<2 or abs(sum(a*(1+2*c) for a,c in zip(s,e)))>=l: continue
    w,_=run([a*(1+2*c) for a,c in zip(s,e)]); b=[n for n in range(l) if s[n]!=s[(n+1)%l]]
    x=[(n+sum(e[(n-k)%l] for k in range((n-b[i-1])%l or l)),s[n]) for i,n in enumerate(b)]; K=len(x)
    while 1:
        k=len(x); g=lambda i:x[i%k][0]+l*(i//k); I=[i for i in range(k) if g(i)>=g(i+1)<g(i+2)]
        if not I or k==2: break
        i=rg.choice(I); j=(i+2)%k; y=list(x); y[j]=(g(i)-g(i+1)+g(i+2)-l*((i+2)//k),x[j][1]); x=[v for t,v in enumerate(y) if t not in (i%k,(i+1)%k)]
    C['pairs lost %d'%((K-len(x))//2),{(v%l,t) for v,t in x}=={(n,w[n]) for n in range(l) if w[n]!=w[(n+1)%l]}]+=1
for k in sorted(C,key=lambda k:(len(k[0]),k)): print(k,C[k])
