#!/usr/bin/env python3
"""(1) Lower bound: blocks R(r-j,j), r-a<=j<=d, on a path, rooted at every edge between two blocks.
(2) Gluing: for every rooted tree R with up to NMAX leaves and all (r;a,d) with a,d<=r<=a+d, 2<=r<=5:
    the glued tree has largest agreement set <= r+1  if and only if  a(R)<=a, d(R)<=d, largest(R)<=r+1.
(3) Control: the gluing with one block kept that R should replace (block r-a) must fail for some admissible R."""
import sys
from chains import Tree,edges,delannoy
from check_construct import R
def sh(t,s): return t+s if isinstance(t,int) else (sh(t[0],s),sh(t[1],s))
def par(t,n):
    if n==1: return 0,0,1
    E=edges(t,n); T=Tree(n,E); a,d=T.ad(E[-1],frozenset(range(n))); return a,d,(T.largest() if n>3 else n)
def G(r,a,d): return sum(delannoy(r-j,j) for j in range(r-a,d+1))
def rooted(n):
    """all rooted binary trees with leaves 0..n-1"""
    L=[0]
    def ins(t,x):
        yield (t,x)
        if not isinstance(t,int):
            for u in ins(t[0],x): yield (u,t[1])
            for u in ins(t[1],x): yield (t[0],u)
    for x in range(1,n): L=[u for t in L for u in ins(t,x)]
    return L
def glue(t,n,r,a,d,extra=0):
    B=[]; s=0
    for j in range(0,r-a+extra): b,k=R(r-j,j,s); B.append(b); s+=k
    B.append(sh(t,s)); s+=n
    for j in range(d+1,r+1): b,k=R(r-j,j,s); B.append(b); s+=k
    u=B[0]
    for b in B[1:]: u=(u,b)
    return u,s
def main():
    c=0
    for r in range(2,8):
        for a in range(1,r+1):
            for d in range(max(1,r-a),r+1):
                B=[];s=0
                for j in range(r-a,d+1): b,k=R(r-j,j,s); B.append(b); s+=k
                assert s==G(r,a,d)
                for l in range(1,len(B)) if len(B)>1 else [1]:
                    x=B[0]
                    for b in B[1:l]: x=(x,b)
                    if len(B)>1:
                        y=B[-1]
                        for b in reversed(B[l:-1]): y=(b,y)
                        x=(x,y)
                    p=par(x,s); assert p[0]<=a and p[1]<=d and p[2]<=r+1,(r,a,d,l,p); c+=1
    print('(1) rooted trees of the lower bound, 2<=r<=7:',c,'all within the bounds')
    for n in range(2,int(sys.argv[1])+1):
        yes=no=bad=0; ctl=0
        for t in rooted(n):
            A,D,H=par(t,n)
            for r in range(2,6):
                for a in range(1,r+1):
                    for d in range(max(1,r-a),r+1):
                        adm=A<=a and D<=d and H<=r+1
                        u,s=glue(t,n,r,a,d); q=Tree(s,edges(u,s)).largest()<=r+1
                        yes+=adm; no+=not adm; bad+=adm!=q
                        if adm and n<=5: u,s=glue(t,n,r,a,d,1); ctl+=Tree(s,edges(u,s)).largest()>r+1
        print('(2) n',n,'admissible',yes,'not admissible',no,'exceptions',bad,'(3) control fails',ctl if n<=5 else '-',flush=True)
    print('G(r;a,d):',' '.join('(%d;%d,%d)=%d'%(*q,G(*q)) for q in((2,2,2),(3,2,2),(3,3,1),(3,3,2),(3,3,3),(4,1,4),(5,1,5),(4,2,3))))
if __name__=='__main__': main()
