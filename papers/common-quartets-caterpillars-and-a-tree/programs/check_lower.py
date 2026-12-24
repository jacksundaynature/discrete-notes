#!/usr/bin/env python3
"""Lower bound x_1=p_(m-1), x_j=p_(m-3)*x_(j-1)+2 for q=2^(k-2) types: build the tree and the k-1 orders, compute the largest
common agreement set with the compiled agree.cpp (definition by quartets).  Must be m-1.  usage: check_lower.py ./agree
Controls: (a) the end leaves z,z' replaced by full blocks; (b) the outer tree U(m-3) instead of U(m-4)."""
import itertools,subprocess,sys
from chains import pell
from check_construct import U
def size(t): return 1 if isinstance(t,int) else size(t[0])+size(t[1])
def build(m,q,ctl=''):
    """nested tree with words (tuples) at the leaves; level 0 is the outermost"""
    inner,_=U(m-2)
    def lab(t,pre): return pre+(t,) if isinstance(t,int) else (lab(t[0],pre),lab(t[1],pre))
    if m-4+(ctl=='b')>=1: T0,n0=U(m-4+(ctl=='b'))
    else: T0,n0=0,1
    def go(j,pre):
        if j==q-1: return lab(inner,pre)
        def sub(t): return go(j+1,pre+(t,)) if isinstance(t,int) else (sub(t[0]),sub(t[1]))
        end=lambda x: go(j+1,pre+(x,)) if ctl=='a' else pre+(x,)
        return ((end(-1),sub(T0)),end(n0))
    return go(0,())
def run(m,k,ctl=''):
    q=2**(k-2); t=build(m,q,ctl); L=[]
    def leaves(t,path):
        if isinstance(t,tuple) and t and isinstance(t[0],int): L.append((t,path)); return
        leaves(t[0],path+'0'); leaves(t[1],path+'1')
    leaves(t,''); n=len(L)
    types=[(1,)+e for e in itertools.product((1,-1),repeat=k-2)]
    out=[]
    for i in range(k-1):
        ix=sorted(range(n),key=lambda a:tuple(types[j][i]*c for j,c in enumerate(L[a][0])))
        pos=[0]*n
        for r,a in enumerate(ix): pos[a]=r
        out.append(pos)
    txt=f'{n} {k-1} {m+3}\n'+'\n'.join(' '.join(map(str,o)) for o in out)+'\n'+'\n'.join(p for _,p in L)+'\n'
    r=subprocess.run([sys.argv[1]],input=txt,text=True,capture_output=True,check=True).stdout.split()
    return n,int(r[0])
for m,k in((4,3),(5,3),(6,3),(4,4),(5,4),(4,5)):
    q=2**(k-2); x=pell(m-1)
    for _ in range(q-1): x=pell(m-3)*x+2
    n,b=run(m,k); assert n==x
    print('m',m,'k',k,'leaves',n,'largest',b,'expected',m-1,'OK' if b==m-1 else 'BAD',flush=True)
for c,m,k in(('a',4,3),('a',5,3),('b',5,3),('b',4,3)):
    n,b=run(m,k,c); print('CONTROL',c,'m',m,'k',k,'leaves',n,'largest',b,'(bound m-1 =',m-1,')',flush=True)
