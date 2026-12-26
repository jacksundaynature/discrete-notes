from fractions import Fraction as F
from visited_sets import cover_all
def T(l,r):  # centre 0; legs of length r+1, r+1, l ; returns n, edges, u, v, start
    E=[];k=1;first=[];last=[]
    for L in (r+1,r+1,l):
        p=0;f=None
        for _ in range(L): E.append((p,k)); f=f or k; p=k; k+=1
        first.append(f); last.append(p)
    return k,E,first[0],first[1],last[2]
for l in range(0,4):
    for r in ((1,2,3) if l<3 else (1,))+(4*l+5,4*l+6,4*l+7):
        n,E,u,v,s=T(l,r); x,_=cover_all(n,E); y,_=cover_all(n,E+[(u,v)])
        R=r+1

        ok=(y[s]-x[s]==F(r-6-4*l,3))
        print('l',l,'r',r,'n',n,'old',x[s],'new',y[s],'diff formula',ok,'old = l^2+3lR+5R^2',x[s]==l*l+3*l*R+5*R*R,'| max old',max(x),'at start',x[s]==max(x),'max new',max(y),'at start',y[s]==max(y),'<<< EQ' if x[s]==y[s] else '',flush=True)
        assert ok and (x[s]==y[s])==(r==4*l+6)
