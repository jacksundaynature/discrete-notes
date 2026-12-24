"""standalone checker for data/bars3d_m*.txt (plain Python, no other module of this project). usage: check_packings.py ../data/bars3d_m*.txt
checks: bars disjoint, no free window of m cells in any direction, exact density; control: deleting one bar must create a free window."""
import sys
from fractions import Fraction
def check(m,T,L):
    occ=bytearray(T[0]*T[1]*T[2]);ix=lambda x:(x[0]%T[0]*T[1]+x[1]%T[1])*T[2]+x[2]%T[2]
    for i,*x in L:
        for t in range(m):
            j=ix(x);x[i]+=1
            if occ[j]:return 'OVERLAP',0
            occ[j]=1
    free=0;st=(T[1]*T[2],T[2],1)
    for i in range(3):
        for b in range(len(occ)):
            if (b//st[i])%T[i]:continue
            line=[occ[b+k*st[i]] for k in range(T[i])];s=sum(line[t%T[i]] for t in range(m))
            for k in range(T[i]):
                free+=(s==0);s+=line[(k+m)%T[i]]-line[k]
    return free,sum(occ)
ok=len(sys.argv)>1
for fn in sys.argv[1:]:
    R=[tuple(map(int,l.split())) for l in open(fn) if l[0]!='#'];m,*T,N=R[0];L=R[1:]
    assert len(L)==N and min(T)>=m and all(0<=x[1+i]<T[i] for x in L for i in range(3))
    f,c=check(m,T,L);g,_=check(m,T,L[1:]);M=Fraction(2*m,m*m+1) if m>3 else Fraction(24,41);W={3:Fraction(21,40),4:Fraction(4,9),5:Fraction(25,67),6:Fraction(10,31)}[m]
    ok&=(f==0 and Fraction(c,T[0]*T[1]*T[2])==W<M and g!=0)
    print(fn.split('/')[-1],'torus',T,'bars',N,'free windows',f,'density',Fraction(c,T[0]*T[1]*T[2]),'< plane',M,Fraction(c,T[0]*T[1]*T[2])<M,'| control (one bar deleted): free windows',g)
sys.exit(0 if ok else 1)
