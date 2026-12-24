#!/usr/bin/env python3
"""Does the CNF with the counting ("skeleton") clauses exclude a real configuration by mistake?  s=3, q=4, n=17 and 18.
Configurations: three orders with colour classes and no quartet (two leaves of one colour | two leaves not of it) separated in all orders,
found by anneal3col or cadical and checked here from the definition.  Each is changed at random by permuting and reversing the orders,
renamed as the CNF expects, and its orders are added as unit clauses: the CNF must stay satisfiable.
Control: the same after moving one leaf so that such a quartet appears: it must be unsatisfiable.
usage: check_encoding.py ANNEAL3COL SKEL.py SOLVER DIR"""
import itertools,random,subprocess,sys,os
ann,skel,solver,d=sys.argv[1:]; rng=random.Random(7); n0=n1=c0=c1=0
def bad(col,P):
    n=len(col)
    for x,y in itertools.combinations(range(n),2):
        if col[x]!=col[y]: continue
        S=[z for z in range(n) if col[z]!=col[x]]
        cand=set(range(1<<len(P)))
        side={}
        for z in S:
            t=0
            for i,p in enumerate(P):
                if p[z]>max(p[x],p[y]): t|=1<<i
                elif p[z]>min(p[x],p[y]): t=None; break
            if t is not None:
                if t in side: return True
                side[t]=z
    return False
def test(a,b,c,P,cnf):
    n=a+b+c; col=[0]*a+[1]*b+[2]*c
    new=[]
    for lo,m in((0,a),(a,b),(a+b,c)): new+=sorted(range(lo,lo+m),key=P[0].__getitem__)
    Q=[[p[x] for x in new] for p in P]
    Q=[Q[0]]+[p if p[0]<p[n-1] else [n-1-v for v in p] for p in Q[1:]]
    h,body=open(cnf).read().split('\n',1); nv,m=h.split()[2:]; u=[]; k=0
    for p in Q:
        for x in range(n):
            for y in range(x+1,n): k+=1; u.append(k if p[x]<p[y] else -k)
    f=os.path.join(d,'enc.cnf'); open(f,'w').write(f'p cnf {nv} {int(m)+len(u)}\n'+body+''.join(f'{x} 0\n' for x in u))
    return subprocess.run([solver,'-q','-n',f],capture_output=True,text=True).returncode==10
def variant(P):
    P=[p[:] for p in P]; rng.shuffle(P); n=len(P[0]); return [[n-1-v for v in p] if rng.random()<.5 else p for p in P]
conf=[]
for cl in((8,8,1),(8,7,2),(8,6,3),(8,5,4),(7,7,3),(7,6,4),(7,5,5),(6,6,5)):
    for sd in(1,2,3):
        o=subprocess.run([ann,'3',*map(str,cl),'20',str(sd)],capture_output=True,text=True).stdout.strip().split('\n')
        if 'FOUND' not in o[0]: continue
        P=[]
        for l in o[1:4]:
            p=[0]*17
            for r,x in enumerate(map(int,l.split())): p[x]=r
            P.append(p)
        conf.append((cl,P))
for cl in((7,6,5),(8,5,5),(8,6,4)):
    f=os.path.join(d,'e18.cnf'); subprocess.run([sys.executable,skel.replace('sat3col_skel','sat3col'),'3',*map(str,cl),f],check=True)
    for sd in(1,2,3):
        o=subprocess.run([solver,'-q','-t','100',f'--seed={sd}',f],capture_output=True,text=True); M=set()
        if o.returncode!=10: continue
        for l in o.stdout.split('\n'):
            if l[:1]=='v': M|={int(t) for t in l.split()[1:]}
        k=0; P=[]
        for i in range(3):
            p=[0]*18
            for x in range(18):
                for y in range(x+1,18):
                    k+=1
                    if k in M: p[y]+=1
                    else: p[x]+=1
            P.append(p)
        conf.append((cl,P))
for cl,P in conf:
    n=sum(cl); col=[0]*cl[0]+[1]*cl[1]+[2]*cl[2]; assert all(sorted(p)==list(range(n)) for p in P) and not bad(col,P)
    f=os.path.join(d,'enc_base_%d%d%d.cnf'%cl)
    if not os.path.exists(f): subprocess.run([sys.executable,skel,'3',*map(str,cl),f],check=True,stderr=subprocess.DEVNULL)
    for _ in range(6): n0+=1; n1+=test(*cl,variant(P),f)
    for _ in range(3):
        while True:
            R=variant(P); i=rng.randrange(3); x,y=rng.sample(range(n),2); R[i][x],R[i][y]=R[i][y],R[i][x]
            if bad(col,R): break
        c0+=1; c1+=not test(*cl,R,f)
print('configurations',len(conf),'by classes',{c:sum(x==c for x,_ in conf) for c,_ in conf}); print('real configurations accepted',n1,'of',n0,'; CONTROL with a separated quartet rejected',c1,'of',c0)
