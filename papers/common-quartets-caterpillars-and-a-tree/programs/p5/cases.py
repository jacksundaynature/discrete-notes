#!/usr/bin/env python3
"""Cases by the numbers of leaves of the three classes before given ranks of order 1, each solved by CaDiCaL and its LRAT proof checked while it is written.
Order 1 has the leaves of every class in the order of their numbers, so a case is a set of unit clauses on order 1.
The list of cases is not taken for granted: '--cover' makes the formula with one clause for each case that says that the case does not hold.
usage: cases.py S A B C RANKS CNF SECONDS LOG CHECKER [NUMBERS]     NUMBERS: 'all', 'cover', 'plain' (the formula itself), comma separated, or
'auto:60,150,400' (all cases not yet excluded, with these time limits one after the other, until all are excluded);  CNF from halfsat.py
environment: CAD solver, GUARD run.sh (memory 3 GB, measured for the solver and for the checker), WORK folder.
Symmetry of the orders: if no configuration has order 1 in the case w, then no order of a configuration is in w or in an image of w under reversal of the
order or exchange of classes of equal sizes (permute the orders and number the leaves again).  So the images of the cases in DONE (environment, comma
separated numbers, already excluded) are forbidden for all orders in the later formulas.  RANKS must be symmetric (t and n-t) for this, and the formula
must be written with the same RANKS in the environment.  Only one case of each class of images is run by 'all'.
Every line of LOG: sizes, number of the case, the case, answer of the solver, answer of the checker, seconds, memory in KB of solver and checker, SHA-256 of the formula"""
import sys,itertools,subprocess,time,os,hashlib,re
s,a,b,c=map(int,sys.argv[1:5]); R=[int(x) for x in sys.argv[5].split(',')]; f=sys.argv[6]; sec=int(sys.argv[7]); log=sys.argv[8]; K=sys.argv[9]; which=sys.argv[10] if len(sys.argv)>10 else 'list'
n=a+b+c; size=(a,b,c); h=2**(s-1); off=(0,a,a+b); W=os.environ.get('WORK','work')
def ok(v,t): return all(not(v[z]>h and (n-t)-(size[z]-v[z])>h) and not(size[z]-v[z]>h and t-v[z]>h) for z in range(3))
L=[[v for v in itertools.product(*[range(x+1) for x in size]) if sum(v)==t and ok(v,t)] for t in R]
cells=[w for w in itertools.product(*L) if all(p[z]<=q[z] for p,q in zip(w,w[1:]) for z in range(3))]
def images(w):
    out=set()
    for rev in (0,1):
        v={t:x for t,x in zip(R,w)}
        if rev: v={n-t:tuple(size[z]-x[z] for z in range(3)) for t,x in v.items()}
        for p in itertools.permutations(range(3)):
            if all(size[p[z]]==size[z] for z in range(3)): out.add(tuple(tuple(v[t][p[z]] for z in range(3)) for t in R))
    return out
assert sorted(n-t for t in R)==sorted(R); idx={w:j for j,w in enumerate(cells)}; cls=[sorted(idx[x] for x in images(w)) for w in cells]
if which=='list':
    for j,w in enumerate(cells): print(j,w,'' if cls[j][0]==j else f'image of {cls[j][0]}')
    sys.exit()
pair={};k=0
for i in range(s):
    for x in range(n):
        for y in range(x+1,n): k+=1; pair[i,x,y]=k; pair[i,y,x]=-k
def units(w):
    U=set()
    for v in w:
        B=[off[z]+v[z]-1 for z in range(3) if v[z]]; A=[off[z]+v[z] for z in range(3) if v[z]<size[z]]
        U|={pair[0,x,y] for x in B for y in A}
    return sorted(U)
import json
ge=json.load(open(f+'.json')); done={int(x) for x in os.environ.get('DONE','').split(',') if x}
def notcase(i,w):
    cl=[]
    for t,v in zip(R,w):
        for z in range(3):
            g=ge[f'{i},{t},{z}']
            if v[z]>0: cl.append(-g[v[z]-1])
            if v[z]<size[z]: cl.append(g[v[z]])
    return cl
hd,body=open(f).read().split('\n',1); _,_,nv,m=hd.split()
jobs=[which] if which in('cover','plain') else [] if which[:5]=='auto:' else [j for j in range(len(cells)) if cls[j][0]==j] if which=='all' else [int(x) for x in which.split(',')]
tag=f'{W}/run{os.getpid()}'; os.mkfifo(tag+'.pipe')
mem=lambda t: (re.findall(r'largest memory (\d+)',t) or re.findall(r'memory (\d+)',t) or ['?'])[-1]
def work():
    if which[:5]!='auto:':
        for j in jobs: yield j,sec
        return
    for lim in map(int,which[5:].split(',')):
        for j in range(len(cells)):
            if cls[j][0]==j and j not in done: yield j,lim
    left=[j for j in range(len(cells)) if cls[j][0]==j and j not in done]; open(log,'a').write(f'{size} open cases {len(left)}: {left}\n'); print('open',left,flush=True)
for j,sec in work():
    ex=[] if j=='plain' else [[-u for u in units(w)] for w in cells] if j=='cover' else [[u] for u in units(cells[j])]+[notcase(i,cells[y]) for i in range(s) for x in sorted(done) for y in cls[x]]
    g=tag+'.cnf'; txt=f'p cnf {nv} {int(m)+len(ex)}\n'+body+''.join(' '.join(map(str,x))+' 0\n' for x in ex); open(g,'w').write(txt); t0=time.time()
    if os.environ.get('DUMP'): os.rename(g,os.environ['DUMP']); os.remove(tag+'.pipe'); sys.exit()      # only write the formula (for the control)
    kp=subprocess.Popen(['sh',os.environ['GUARD'],str(sec+60),K,g,tag+'.pipe'],stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
    r=subprocess.run(['sh',os.environ['GUARD'],str(sec+30),os.environ['CAD'],'-q','-t',str(sec),'--lrat','--no-binary',g,tag+'.pipe'],capture_output=True,text=True,stdin=subprocess.DEVNULL)
    o,e=kp.communicate(); ans='SAT' if 's SAT' in r.stdout else 'UNSAT' if 's UNSAT' in r.stdout else 'no answer'+(' (memory)' if 'stopped: memory' in r.stderr else '')
    line=f"{size} case {j} {cells[j] if isinstance(j,int) else ''} forbidden {sorted(done) if isinstance(j,int) else []} solver {ans} checker {o.strip()[:120] if ans=='UNSAT' else '-'} | {round(time.time()-t0)} s | KB {mem(r.stderr)} {mem(e)} | {hashlib.sha256(txt.encode()).hexdigest()}"
    print(line,flush=True); open(log,'a').write(line+'\n')
    if ans=='UNSAT' and o.startswith('VERIFIED') and isinstance(j,int): done.add(j)      # used in the later formulas of this run
    if ans=='SAT': open(f'{W}/sat_{a}_{b}_{c}_{j}.out','w').write(r.stdout)
