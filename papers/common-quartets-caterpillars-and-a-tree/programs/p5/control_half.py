#!/usr/bin/env python3
"""Control for halfsat.py: real configurations must satisfy the formula.  For each configuration (tree, S orders without a common quartet) every inner vertex
gives three classes; the leaves are numbered as the formula wants (order 1 increasing in each class, orders reversed), the pair variables are fixed by unit clauses,
and the solver must answer SAT.  Second control: the classes are kept and two orders are replaced by copies of order 1; then the answer must be UNSAT.
Configurations: caterpillars (types) for S=4 made here with 2^(S+1)+1 leaves, and lines 'tree ... orders ...' of files.
usage: control_half.py CADICAL_WRAPPER WORKDIR CUTS2 CUTS3 CUTS4 S [FILE]"""
import sys,itertools,subprocess,re,ast,os
cad,W,c2,c3,c4,s=sys.argv[1:7]; s=int(s); P=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,P)
from extend import leaves,splits,quartets
def cater(k):
    """k orders with 2^k+1 leaves without a common quartet: found by the recursion y -> two blocks sharing nothing, plus one; checked below"""
    # positions as words over levels; level l has the vector v_l (first component 1); 2^(k-1) levels with 2 leaves and one with 3, nested: outer leaves around the inner block
    vec=list(itertools.product((1,-1),repeat=k-1)); blocks=[]; 
    def build(i,o):
        if i==len(vec): return [[o] for _ in range(k)],o+1
        inner,m=build(i+1,o+2); res=[]
        for j in range(k):
            e=1 if j==0 else vec[i][j-1]; a,b=(o,o+1) if e==1 else (o+1,o); res.append([a]+inner[j]+[b])
        return res,m
    return build(0,0)[0]
conf=[]
if len(sys.argv)>7:
    for l in open(sys.argv[7]):
        m=re.search(r'tree (\(.*) orders (.*)$',l)
        if m: conf.append((ast.literal_eval(m[1]),ast.literal_eval(m[2])))
else:
    O=cater(s+1); t=O[0]; T=t[0]
    for x in t[1:]: T=(T,x)
    conf.append((T,O[1:]))
for T,O in conf:
    n=len(O[0]); q=quartets(T,O); print('configuration leaves',n,'orders',len(O),'common quartets',len(q)); assert not q
    full=frozenset(range(n)); parts=[]
    def walk(t,up):
        L=[frozenset(leaves(u)) for u in t]
        if up and len(L)==2: parts.append(L+[full-L[0]-L[1]])
        if not up and len(L)==3: parts.append(L)
        if not up and len(L)==2: pass
        for u in t:
            if isinstance(u,tuple): walk(u,True)
    walk(T,False); done=set(); r=[0,0,0]; lim=2**s
    for p in parts:
        p=sorted(p,key=len,reverse=True)
        if len(p[2])<1 or len(p[0])>lim: continue
        for w,Q in(('real',O),('control',[O[0]]*3+list(O[3:]))):
            lab={}; 
            for c in p:
                for x in sorted(c,key=O[0].index): lab[x]=len(lab)
            R=[[lab[x] for x in o] for o in Q]; R=[o if i==0 or o.index(0)<o.index(n-1) else o[::-1] for i,o in enumerate(R)]
            if w=='control':
                if R[0].index(0)>R[0].index(n-1): continue
            f=W+'/ctl.cnf'; subprocess.run([sys.executable,P+'/halfsat.py',str(s),*map(str,map(len,p)),c2,c3,c4,f],check=True,capture_output=True)
            un=[];k=0
            for o in R:
                pos={x:i for i,x in enumerate(o)}
                for x in range(n):
                    for y in range(x+1,n): k+=1; un.append(k if pos[x]<pos[y] else -k)
            h,b=open(f).read().split('\n',1); _,_,v,m=h.split(); open(f,'w').write(f'p cnf {v} {int(m)+len(un)}\n'+b+''.join(f'{u} 0\n' for u in un))
            a=subprocess.run([cad,'-q','-t','60',f],capture_output=True,text=True).stdout; a='SAT' if 's SAT' in a else 'UNSAT' if 's UNSAT' in a else 'none'
            print(' sizes',tuple(map(len,p)),w,a,flush=True)
            assert a==('SAT' if w=='real' else 'UNSAT')
