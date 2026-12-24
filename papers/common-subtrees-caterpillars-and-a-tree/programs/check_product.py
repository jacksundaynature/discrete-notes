#!/usr/bin/env python3
"""Several linear orders and one unrooted binary tree.  (1) the product trees with p_(r-1)^q leaves have no agreement set with
more than r+1 leaves; (2) the partition by Mirsky's theorem on random instances.  Integers only.
usage: check_product.py PATH_OF_THE_COMPILED_agree.cpp
Control: the same trees with orders that are not reversed at the lower levels."""
import itertools,random,subprocess,sys
from chains import Tree,edges,pell,random_tree
from check_construct import U
def subst(t,f):
    return f(t) if isinstance(t,int) else (subst(t[0],f),subst(t[1],f))
def product(r1,q,same=False):
    """T_1[T_2[...T_q]] and the q orders; level j is reversed in order i exactly if bit pattern j of the sign vectors says so"""
    t,n=U(r1); T=t
    for _ in range(q-1): T=subst(T,lambda x,T0=t: subst(T0,lambda y: x*n+y))
    N=n**q; s=1
    while 2**(s-1)<q: s+=1
    O=[]
    for i in range(s):
        def key(x,i=i):
            dg=[x//n**(q-1-j)%n for j in range(q)]
            return tuple(-d if (i and not same and j>>(i-1)&1) else d for j,d in enumerate(dg))
        o=sorted(range(N),key=key); pos=[0]*N
        for p,x in enumerate(o): pos[x]=p
        O.append(pos)
    return T,N,O
def largest(T,N,O,cap):
    """largest common agreement set by the program agree.cpp (straight from quartets); stops when cap is reached"""
    path={}
    def go(t,p):
        if isinstance(t,int): path[t]=p
        else: go(t[0],p+'0'); go(t[1],p+'1')
    go(T,'')
    txt='%d %d %d\n'%(N,len(O),cap)+'\n'.join(' '.join(map(str,o)) for o in O)+'\n'+'\n'.join(path[i] for i in range(N))
    return int(subprocess.run([sys.argv[1]],input=txt,text=True,capture_output=True,check=True).stdout.split()[0])
def mirsky(n,O,Y,sg):
    """level of x: the longest chain ending in x in the partial order of the sign vector sg"""
    lv={}
    for x in sorted(Y,key=O[0].__getitem__):
        lv[x]=1+max((lv[y] for y in lv if all((o[y]<o[x])==(e>0) for o,e in zip(O,sg))),default=0)
    return lv
if __name__=='__main__':
    for r1,q in((1,2),(1,3),(1,4),(2,2),(3,2),(2,3)):
        T,N,O=product(r1,q); k=largest(T,N,O,99); assert N==pell(r1+1)**q and k<=r1+3
        print('r-2 =',r1,'orders',len(O),'types',q,'leaves',N,'largest agreement set',k,'<=',r1+3)
        T,N,O=product(r1,q,True); print('  CONTROL without reversals: largest agreement set at least',largest(T,N,O,r1+4))
    rng=random.Random(5); cnt=0; mx={}
    for t in range(600):
        s=rng.choice((2,3)); n=rng.randrange(6,30); E=random_tree(n,rng,rng.random()); O=[list(range(n))]
        for _ in range(s-1): o=list(range(n)); rng.shuffle(o); O.append(o)
        Tr=Tree(n,E); classes=[list(range(n))]; r=1
        for sg in itertools.product((1,-1),repeat=s-1):
            sg=(1,)+sg; lv=mirsky(n,O,range(n),sg); top=max(lv,key=lv.get); ch=[top]
            while lv[ch[-1]]>1: x=ch[-1]; ch.append(next(y for y in lv if lv[y]==lv[x]-1 and all((o[y]<o[x])==(e>0) for o,e in zip(O,sg))))
            r=max(r,Tr.largest(frozenset(ch))-1); assert max(lv.values())==len(ch)<=pell(max(r,2)+1)
            classes=[[x for x in c if lv[x]==i] for c in classes for i in range(1,len(ch)+1)]; classes=[c for c in classes if c]
        assert all(len(c)==1 for c in classes) and n<=pell(max(r,2)+1)**(2**(s-1)); cnt+=1
    print('random instances',cnt,': the levels of all types together separate all leaves, and each chain has at most p_(r+1) leaves')
