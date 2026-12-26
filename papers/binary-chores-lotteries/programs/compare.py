"""Compares the lists of cover.cpp (output/minimal_*.txt) and second.cpp (output/second_*.txt): the totals, the numbers without flat
allocation, and the multisets without flat allocation themselves, up to renaming the agents.  usage: compare.py n_r_h ..."""
import sys
from flat import key
def read(f,n):
    L=open(f).read().split('\n');X=[[int(x) for x in l.split()[1:]] for l in L if l[:1]=='X'];w=[l for l in L if l[:1]=='n'];assert len(w)==1
    w=w[0].split();tot,bad=int(w[w.index('total')+1]),int(w[w.index('without')+1]);S={key(n,x) for x in X};assert len(X)==len(S)==bad
    return tot,bad,S,X
ctl=0
for a in sys.argv[1:]:
    n=int(a[0]);p,q=read('output/minimal_%s.txt'%a,n),read('output/second_%s.txt'%a,n);assert p[:3]==q[:3],a
    print(a,'total',p[0],'without flat allocation',p[1],': both lists agree')
    for i,x in enumerate(q[3]):   # control: one multiset with one chore missing must be noticed
        ctl+={key(n,y[1:] if i==j else y) for j,y in enumerate(q[3])}!=p[2]
print('control: a changed multiset is noticed in',ctl,'of',sum(int(read('output/second_%s.txt'%a,int(a[0]))[1]) for a in sys.argv[1:]))
