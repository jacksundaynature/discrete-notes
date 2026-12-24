"""Adds one vertex with every nonempty neighbourhood to every graph with N vertices in FILE (graph6): this gives every connected graph with N+1 vertices at least once
(a connected graph has a vertex whose removal leaves it connected).  usage: extend.py FILE N > OUT"""
import sys
N=int(sys.argv[2]);m=N*(N+1)//2;pad=-m%6;out=sys.stdout.write
for l in open(sys.argv[1]):
    l=l.strip()
    if ord(l[0])-63!=N:continue
    b=0;k=N*(N-1)//2
    for c in l[1:]:b=b<<6|ord(c)-63
    b>>=6*(len(l)-1)-k
    for x in range(1,1<<N):
        y=(b<<N|x)<<pad;out(chr(64+N)+''.join(chr(63+(y>>i&63)) for i in range(m+pad-6,-1,-6))+'\n')
