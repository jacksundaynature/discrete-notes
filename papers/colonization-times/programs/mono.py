# Does adding an edge increase T? Rational arithmetic, all connected graphs with n<=6. Usage: python3 mono.py
import sys; sys.argv=['x','2']
from exact_graphs import classes,run
from itertools import combinations
for n in (3,4,5,6):
    up=tot=upmax=0;ex=None
    for b in classes(n):
        E=run(b,n,False)[0]
        for i,j in combinations(range(n),2):
            if not b[i]>>j&1:
                c=list(b);c[i]|=1<<j;c[j]|=1<<i;F=run(c,n,False)[0]
                for r in range(n):
                    tot+=1
                    if F[1<<r]>E[1<<r]:
                        up+=1
                        q=float(F[1<<r]/E[1<<r])
                        if ex is None or q>ex[0]: ex=(q,[(x,y) for x,y in combinations(range(n),2) if b[x]>>y&1],(i,j),r,str(n*E[1<<r]),str(n*F[1<<r]))
                upmax+=max(F[1<<r] for r in range(n))>max(E[1<<r] for r in range(n))
    print('n',n,'(G,e,start)',tot,'T increases',up,'max-start T increases',upmax,'biggest',ex,flush=True)
