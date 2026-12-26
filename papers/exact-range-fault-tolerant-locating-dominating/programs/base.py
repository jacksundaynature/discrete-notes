"""Small systems for ERR:LD: s points, H = cycle 0,1,...,s-1 (distance-2 pairs {i,i+2}), traces inside the s points, every point in exactly k traces.
delta = (sum of sizes) - 3*(number).  Everything is tested by `good` from the conditions; the search itself needs no proof."""
import random,sys,json
from itertools import combinations
def good(s,k,delta,C):
    """conditions of ERR:LD that only involve detectors and traces: degrees, sizes, two traces, a trace and a detector, two detectors (cycle of length >=5)"""
    if s<5 or any(len(set(c))!=len(c) or len(c) not in(3,4) for c in C):return False
    if sum(map(len,C))-3*len(C)!=delta:return False
    c=[0]*s
    for a in C:
        for v in a:c[v]+=1
    if c!=[k]*s:return False
    S=[set(a) for a in C]
    if any(len(a^b)<3 for a,b in combinations(S,2)):return False
    return all(len((a^{(u+1)%s,(u-1)%s})-{u})>=2 for a in S for u in range(s))
def climb(s,cap,fb,R,steps):
    V=range(s);t=[dict() for _ in V];deg=[0]*s
    def rem(a,b):
        c=t[a][b]
        for x,y in((a,b),(b,c),(c,a)):del t[x][y];del t[y][x]
        for x in(a,b,c):deg[x]-=1
    for _ in range(steps):
        L=[v for v in V if deg[v]<cap[v]]
        if not L:return [q for q in {tuple(sorted((a,b,c))) for a in V for b,c in t[a].items()}]
        x=R.choice(L);f=[y for y in V if y not in t[x] and y not in fb[x] and cap[y]]
        if len(f)<2:
            if t[x]:rem(x,R.choice(list(t[x])))
            continue
        g=[y for y in f if deg[y]<cap[y]];y=R.choice(g) if g and R.random()<.9 else R.choice(f)
        z=[z for z in f if z!=y and z not in fb[y]]
        if not z:continue
        zz=[w for w in z if deg[w]<cap[w]];z=R.choice(zz) if zz and R.random()<.9 else R.choice(z)
        if z in t[y]:rem(y,z)
        for w in(y,z):
            if deg[w]>=cap[w]:rem(w,R.choice(list(t[w])))
        for a,b,c in((x,y,z),(y,z,x),(z,x,y)):t[a][b]=c;t[a][c]=b;deg[a]+=1
    return None
def system(s,k,delta,seeds=60,steps=None,start=0):
    """one search: `a` extra traces with 4 elements chosen first, the other missing incidences added to triples"""
    if (s*k-delta)%3 or s*k<delta:return None
    fb=[{v,(v+2)%s,(v-2)%s} for v in range(s)]
    for seed in range(start,start+seeds):
        R=random.Random(10**6*s+10**4*k+100*delta+seed);cap=[k]*s;A=[]
        if delta and seed%2:
            A=[R.sample(range(s),4)]
            for v in A[0]:cap[v]-=1
        W=[]
        for _ in range(delta-len(A)):
            L=[v for v in range(s) if cap[v]>0]
            if not L:break
            v=R.choice(L);cap[v]-=1;W.append(v)
        if len(W)<delta-len(A) or min(cap)<0:continue
        T=climb(s,cap,fb,R,steps or 300*s*s)
        if T is None:continue
        T=[list(q) for q in T];used=set();ok=1
        for w in W:
            for i in R.sample(range(len(T)),len(T)):
                q=set(T[i])|{w}
                if i in used or len(q)<4 or any(len(q&set(z))>2 for z in A) or any({(u+1)%s,u,(u-1)%s}<=q for u in q):continue
                used.add(i);T[i].append(w);A.append(T[i]);break
            else:ok=0;break
        C=T+(A[:1] if delta and seed%2 else [])
        if ok and good(s,k,delta,C):return C
    return None
def group(par,c):
    """group size g (0 mod 6, or 3 mod 6 for odd s) and the period of w"""
    if par==0:g=12 if c<6 else 18;return g,g
    g=9 if c<5 else 15;return g,2*g
if __name__=='__main__':
    out={};miss=[]
    for par in(0,1):
        for c in range(1,7):                                  # leave degree 2c+1 (even s) or 2c (odd s)
            g,per=group(par,c);low=2*c+2-par;ks=lambda w:(w-low)//2
            C=system(g,ks(g),0);assert ks(g)*g%3==0
            if C is None and ks(g)>0:miss.append((par,c,'g'))
            out['%d,%d,g'%(par,c)]=[g,ks(g),0,C or []];row=[]
            for res in range(par,per,2):
                w=res
                while w<max(low,5):w+=per
                first=w;C=None
                while C is None and w<=first+per:
                    k=ks(w);delta=w*k%3;C=[] if k==0 else system(w,k,delta)
                    if C is None:w+=per
                if C is None:miss.append((par,c,res))
                else:out['%d,%d,%d'%(par,c,res)]=[w,k,delta,C];row.append((w,delta))
            print('s','odd' if par else 'even','c',c,'group',g,'(w,delta)',*row,flush=True)
    print('missing',miss);json.dump(out,open('base.json','w'))
