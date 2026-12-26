# phi is abelian-square-free: every abelian square in phi(w) lifts to a defect delta with M delta = -(2 p1 - p0 - p2).  list all solutions
import sys
from collections import defaultdict
s=open(sys.argv[1]).read().strip();L=len(s);im=[[(int(c)+a)%4 for c in s] for a in range(4)]
pre=[]
for a in range(4):
    p=[0]*4;l=[]
    for c in im[a]:l.append(tuple(p));p[c]+=1
    pre.append((l,tuple(p)))
M=[pre[a][1] for a in range(4)]   # columns
from fractions import Fraction
def solve(v):
    A=[[Fraction(M[j][i]) for j in range(4)]+[Fraction(v[i])] for i in range(4)]
    for i in range(4):
        k=next(r for r in range(i,4) if A[r][i]);A[i],A[k]=A[k],A[i];q=A[i][i];A[i]=[x/q for x in A[i]]
        for r in range(4):
            if r!=i and A[r][i]:f=A[r][i];A[r]=[x-f*y for x,y in zip(A[r],A[i])]
    return [A[i][4] for i in range(4)]
units=[solve([int(i==j) for i in range(4)]) for j in range(4)]  # inverse columns
from math import lcm
De=lcm(*[x.denominator for u in units for x in u]);U=[[int(x*De) for x in u] for u in units]  # U[j] = De*M^-1 e_j
def cls(v):return tuple(sum(U[j][i]*v[j] for j in range(4))%De for i in range(4))
P=sorted({p for l,_ in pre for p in l});print('distinct prefix vectors',len(P),'exponent',De)
c={p:cls(p) for p in P};T=defaultdict(list)
for p in P:T[tuple(2*x%De for x in c[p])].append(p)
sol=defaultdict(int)
for p0 in P:
    for p2 in P:
        k=tuple((x+y)%De for x,y in zip(c[p0],c[p2]))
        for p1 in T.get(k,()):
            v=[p0[i]+p2[i]-2*p1[i] for i in range(4)];d=tuple(sum(U[j][i]*v[j] for j in range(4))//De for i in range(4));sol[d]+=1
print('defects:',dict(sol))
u=[tuple(x) for x in im]
def lin(w):
    n=len(w);Q=[(0,)*4]
    for x in w:q=list(Q[-1]);q[x]+=1;Q.append(tuple(q))
    return not any(all(2*Q[i+m][k]==Q[i][k]+Q[i+2*m][k] for k in range(4)) for m in range(1,n//2+1) for i in range(n-2*m+1))
print('phi(a) free of abelian squares:',[lin(x) for x in im])
bad=[]
for a in range(4):
    for b in range(4):
        if a!=b and not lin(im[a]+im[b]):bad.append((a,b))
print('pairs with a square',bad)
trip=[(a,b,c) for a in range(4) for b in range(4) for c in range(4) if a!=b and b!=c and not lin(im[a]+im[b]+im[c])];print('triples with a square',trip)
# criterion: for every solution with cut letters a0,a1,a2 some shift of the cuts by 0 or 1 letter gives defect 0 (then w itself has a square, or everything lies in two adjacent blocks)
by=defaultdict(list)
for a in range(4):
    for t,p in enumerate(pre[a][0]):by[p].append(a)
let={p:sorted(set(v)) for p,v in by.items()}
nb=0;nt=0
def fix(d,a0,a1,a2):
    for x in (0,1):
        for y in (0,1):
            for z in (0,1):
                e=list(d);e[a0]-=x;e[a1]+=2*y;e[a2]-=z
                if not any(e):return True
    return False
for p0 in P:
    for p2 in P:
        k=tuple((x+y)%De for x,y in zip(c[p0],c[p2]))
        for p1 in T.get(k,()):
            v=[p0[i]+p2[i]-2*p1[i] for i in range(4)];d=tuple(sum(U[j][i]*v[j] for j in range(4))//De for i in range(4))
            for a0 in let[p0]:
                for a1 in let[p1]:
                    for a2 in let[p2]:
                        nt+=1
                        if not fix(d,a0,a1,a2):nb+=1
print('solutions with letters',nt,'without a shift to defect 0:',nb)
# a square that ends at the end of phi(w): the last cut is |w|, with offset 0, no letter after it and no shift.  M delta = p0 - 2 p1
be=0;bf=0
for p0 in P:
    for p1 in T.get(c[p0],()):
        v=[p0[i]-2*p1[i] for i in range(4)];d=tuple(sum(U[j][i]*v[j] for j in range(4))//De for i in range(4))
        for a0 in let[p0]:
            for a1 in let[p1]:
                be+=1;ok=False
                for x in (0,1):
                    for y in (0,1):
                        e=list(d);e[a0]-=x;e[a1]+=2*y
                        if not any(e):ok=True
                if not ok:bf+=1
print('solutions with letters, square at the end of the image',be,'without a shift to defect 0:',bf)
if nb==0 and bf==0 and not bad and all(lin(x) for x in im):print('keranen: ok')
