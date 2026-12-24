"""random a<b with 60<=a+b<=160, any r, c=200(a+b)+r: least period is a+c, b+c or a divisor of a+b (scaled by gcd); gcd clause. usage: check_random.py direct n"""
import sys,random,subprocess
from math import gcd
from collections import Counter
random.seed(24); L=[]; C=Counter()
while len(L)<int(sys.argv[2]):
    h=random.randint(60,160); a=random.randint(1,(h-1)//2); r=random.randrange(h); L.append((a,h-a,200*h+r))
o=subprocess.run([sys.argv[1]],input='\n'.join('%d %d %d'%x for x in L),capture_output=True,text=True,check=True).stdout.splitlines(); assert len(o)==len(L)
for (a,b,c),l in zip(L,o):
    p=int(l.split()[4]); w='edge ' if not (abs(b%(2*a)-a)<=c%(a+b)<=a+b-abs(b%(2*a)-a)) else 'inner '
    C[w+('a+c' if p==a+c else 'b+c' if p==b+c else 'divides a+b' if (a+b)%p==0 else 'OTHER')]+=1
    G=0
    for s in (a+b,a+c,b+c):
        if s%p==0: G=gcd(G,s)
    C['gcd clause',G==p]+=1
for k in sorted(C,key=str): print(k,C[k])
