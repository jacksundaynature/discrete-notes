"""Theorem A and Corollary B: exact least period and the shape of the preperiod for c=r mod h, c large.
Rows from the win/loss rule; least Grundy period and preperiod from direct.c. usage: check_periods.py direct hmax hpre"""
import sys,subprocess
from collections import Counter
from math import gcd
from check_steps import seq,rows,kinks
exe=sys.argv[1]; hmax,hpre=map(int,sys.argv[2:4]); C=Counter(); ex={}
def rec(k,ok,x):
    C[k,bool(ok)]+=1
    if not ok: ex.setdefault(k,[]).append(x)
def direct(L):
    o=subprocess.run([exe],input='\n'.join('%d %d %d'%x for x in L),capture_output=True,text=True,check=True).stdout.splitlines()
    assert len(o)==len(L); return [tuple(map(int,l.split()[3:5])) for l in o]
J=[]
for h in range(3,hmax+1):
  for a in range(1,(h+1)//2):
    b=h-a
    for r in range(h):
        T=min(h+8,40); c=(T+4)*h+r; z=seq(a,b,c,(T+1)*c); Y=rows(z,c,h,T); d=gcd(gcd(a,b),r); g=gcd(a,b)
        Y0,Y1=Y[T-1],Y[T]; K=kinks(Y0,a,h); mv=lambda s:frozenset((y+s+r)%h for y in Y0)
        if Y0==Y1: ty='H'
        elif K and Y1==mv(a): ty='A'
        elif Y1==mv(b): ty='B'
        else: C['not settled']+=1; ex.setdefault('not settled',[]).append((a,b,r)); continue
        q=min(k for k in range(1,h+1) if frozenset((y+k)%h for y in Y0)==Y0); J.append((a,b,r,h,ty,q,bool(K)))
cs=[[(a,b,(60+i)*h+r) for a,b,r,h,*_ in J] for i in range(3)]; res=[direct(L) for L in cs]
for i,(a,b,r,h,ty,q,hasK) in enumerate(J):
    ps=[]
    for m in range(3):
        c=cs[m][i][2]; l,p=res[m][i]; ps.append((l,p)); want={'H':q,'A':a+c,'B':b+c}[ty]
        rec('TA(2) exact period, '+ty,p==want,(a,b,c,p,want))
        S=[s for s in (a+b,a+c,b+c) if s%p==0]; G=0
        for s in S: G=gcd(G,s)
        rec('gcd clause (not proved for type H), '+ty,p==G,(a,b,c,p,S))
        if ty=='H': C['fixed rows: p=a+b' if p==h else 'fixed rows: p<a+b']+=1
        C['control: p=a+b on fixed rows',ty!='H' or p==h]+=1
    rec('Grundy preperiod affine in c (computed only)',ps[0][0]+ps[2][0]==2*ps[1][0],(a,b,r,ps))
    if h<=hpre:
        T=min(h+8,40); L=[]
        for m in range(3):
            c=(T+6+m)*h+r; l,p=direct([(a,b,c)])[0]; n=(T+3)*c; z=seq(a,b,c,n); u=n-p-1
            while u>=0 and z[u]==z[u+p]: u-=1
            L.append(u+1)
        rec('CB(ii) outcome preperiod affine in c',L[0]+L[2]==2*L[1],(a,b,r,L)); C['control: outcome preperiod constant',L[0]==L[1]]+=1
for k in sorted(C,key=str): print(k,C[k])
print('exceptions:'); [print(' ',k,len(ex[k]),ex[k][:4]) for k in ex]
