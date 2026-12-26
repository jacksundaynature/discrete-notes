# Inputs: near_graphs9.txt, near_trees.txt, near_paths.txt in output/, written by small_cases.sh.
# exact re-computation of every pair whose floating-point relative difference was small
import re
from visited_sets import cover_all
from pathedge import cover
res={}
def rec(k,z): res.setdefault(k,[0,0]); res[k][0]+=1; res[k][1]+=z
memo={}
def ca(n,E):
    k=(n,tuple(sorted(E)))
    if k not in memo: memo[k]=cover_all(n,E)[0]
    return memo[k]
for f in ('output/near_graphs9.txt',):
    for L in open(f):
        if not L.startswith('EQ'): continue
        w=L.split(); W=w[0]=='EQW'; i=w.index('adj'); a=[int(x,16) for x in w[i+1:i+10]]; u,v=map(int,w[i-2:i])
        E=[(x,y) for x in range(9) for y in range(x) if a[x]>>y&1]; p,q=ca(9,E),ca(9,E+[(max(u,v),min(u,v))])
        rec('9 vertices '+('worst' if W else 'fixed'),max(p)==max(q) if W else p[int(w[2])]==q[int(w[2])])
for L in open('output/near_trees.txt'):
    if not L.startswith('EQ'): continue
    W=L.startswith('EQW'); n=int(re.search(r'n=(\d+)',L)[1]); u,v=map(int,re.search(r'uv=(\d+),(\d+)',L).groups()); par=list(map(int,L.split('par')[1].split(':')[0].split()))
    E=[(i+1,p) for i,p in enumerate(par)]; p,q=ca(n,E),ca(n,E+[(v,u)]); s=int(re.search(r's=(\d+)',L)[1]) if not W else 0
    e=max(p)==max(q) if W else p[s]==q[s]; rec('trees '+('worst' if W else 'fixed'),e)
    if e: print('equality',L.strip())
for L in open('output/near_paths.txt'):
    if not L[:3] in('FIX','WOR'): continue
    d=dict((k,int(x)) for k,x in re.findall(r'(\w)=(\d+)',L)); N=d['N']; t=cover(N,d['a'],d['b']); W=L[:3]=='WOR'
    e=max(t)==N*N+(N//2)*(N-N//2) if W else t[d['s']]==N*N+d['s']*(N-d['s']); rec('paths '+('worst' if W else 'fixed'),e)
    if e: print('equality',L.strip())
for k in sorted(res): print(k,'rechecked',res[k][0],'equalities',res[k][1])
