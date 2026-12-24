#!/usr/bin/env python3
"""Reads configurations, one in each line (tree ... orders ...), and computes the largest common agreement set with agree.cpp
(straight from the quartets).  usage: check_found.py ./agree FILE...    Control: the same tree with two leaves exchanged."""
import re,ast,subprocess,sys
def path(t,p,d):
    if isinstance(t,int): d[t]=p
    else: path(t[0],p+'0',d); path(t[1],p+'1',d)
def run(t,O):
    d={}; path((t[0],(t[1],t[2])),'',d); n=len(d); assert sorted(d)==list(range(n)) and all(sorted(o)==list(range(n)) for o in O)
    txt=f'{n} {len(O)} 9\n'
    for o in O:
        p=[0]*n
        for r,x in enumerate(o): p[x]=r
        txt+=' '.join(map(str,p))+'\n'
    txt+='\n'.join(d[i] for i in range(n))+'\n'
    return n,int(subprocess.run([sys.argv[1]],input=txt,text=True,capture_output=True,check=True).stdout.split()[0])
def swap(t,x,y): return (y if t==x else x if t==y else t) if isinstance(t,int) else tuple(swap(u,x,y) for u in t)
for f in sys.argv[2:]:
    for l in open(f):
        m=re.search(r'tree (\(.*) orders (.*)$',l)
        if not m: continue
        t,O=ast.literal_eval(m[1]),ast.literal_eval(m[2]); n,b=run(t,O)
        w=sum(run(swap(t,x,y),O)[1]>3 for x in range(n) for y in range(x))
        print('leaves',n,'orders',len(O),'largest common agreement set',b,'; CONTROL after exchanging two leaves of the tree:',w,'of',n*(n-1)//2,'have 4 or more')
