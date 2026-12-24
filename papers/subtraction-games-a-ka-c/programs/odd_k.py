"""Corollary 2 of the paper for odd k: direct check that l=0, and p=2a if c/a is an odd integer, p=c+ka otherwise."""
from verify import direct
n=bad=0
for k in (3,5,7,9):
    for a in range(1,13):
        for c in range(k*a+1,k*a+4*(k+1)*a+1):
            g=bytes(direct(a,k*a,c,3*(c+k*a)+5)); p=next(p for p in range(1,c+k*a+1) if g[p:]==g[:len(g)-p])
            n+=1; bad+= p!=(2*a if c%a==0 and (c//a)%2==1 else c+k*a)
print('odd k: games',n,'failures',bad)
