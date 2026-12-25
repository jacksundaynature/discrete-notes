#!/usr/bin/env python3
"""The last step for the sizes A B C: all S orders have a type (table of the numbers of leaves of the classes before the ranks) from a list of types that is
closed up to reversal.  Reverse orders so that every order has exactly one of the listed types, and permute the orders so that the types are sorted:
one formula for each multiset of S types.  The directions are used up by this, so CNF must be written by halfsat.py with FREE=1 (no normalization of directions).
usage: alltypes.py S A B C RANKS CNF SECONDS LOG CHECKER TYPES [NUMBERS]    TYPES: numbers of the cases in the list of cases.py;  NUMBERS: which multisets, default all
environment: CAD, GUARD, WORK as in cases.py; RANKS as for halfsat.py;  EXTRA=file: more clauses (one in each line, ending with 0)"""
import sys,itertools,subprocess,time,os,hashlib,re,json
s,a,b,c=map(int,sys.argv[1:5]); R=[int(x) for x in sys.argv[5].split(',')]; f=sys.argv[6]; sec=int(sys.argv[7]); log=sys.argv[8]; K=sys.argv[9]; T=[int(x) for x in sys.argv[10].split(',')]
n=a+b+c; size=(a,b,c); h=2**(s-1); off=(0,a,a+b); W=os.environ.get('WORK','work')
def ok(v,t): return all(not(v[z]>h and (n-t)-(size[z]-v[z])>h) and not(size[z]-v[z]>h and t-v[z]>h) for z in range(3))
L=[[v for v in itertools.product(*[range(x+1) for x in size]) if sum(v)==t and ok(v,t)] for t in R]
cells=[w for w in itertools.product(*L) if all(p[z]<=q[z] for p,q in zip(w,w[1:]) for z in range(3))]          # the same list as in cases.py
ge=json.load(open(f+'.json')); pair={};k=0
for x in range(n):
    for y in range(x+1,n): k+=1; pair[x,y]=k; pair[y,x]=-k
def units(i,w):
    U=set()
    for t,v in zip(R,w):
        for z in range(3):
            g=ge[f'{i},{t},{z}']
            if v[z]>0: U.add(g[v[z]-1])
            if v[z]<size[z]: U.add(-g[v[z]])
        if i==0:
            B=[off[z]+v[z]-1 for z in range(3) if v[z]]; A=[off[z]+v[z] for z in range(3) if v[z]<size[z]]; U|={pair[x,y] for x in B for y in A}
    return sorted(U)
M=list(itertools.combinations_with_replacement(T,s)); pick=[int(x) for x in sys.argv[11].split(',')] if len(sys.argv)>11 else range(len(M))
extra=[l.split()[:-1] for l in open(os.environ['EXTRA'])] if os.environ.get('EXTRA') else []
hd,body=open(f).read().split('\n',1); _,_,nv,m=hd.split(); tag=f'{W}/all{os.getpid()}'; os.mkfifo(tag+'.pipe')
mem=lambda t: (re.findall(r'largest memory (\d+)',t) or re.findall(r'memory (\d+)',t) or ['?'])[-1]
for j in pick:
    ex=[[u] for i,w in enumerate(M[j]) for u in units(i,cells[w])]+extra
    g=tag+'.cnf'; txt=f'p cnf {nv} {int(m)+len(ex)}\n'+body+''.join(' '.join(map(str,x))+' 0\n' for x in ex); open(g,'w').write(txt); t0=time.time()
    if os.environ.get('DUMP'): os.rename(g,os.environ['DUMP']); os.remove(tag+'.pipe'); sys.exit()
    kp=subprocess.Popen(['sh',os.environ['GUARD'],str(sec+60),K,g,tag+'.pipe'],stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
    r=subprocess.run(['sh',os.environ['GUARD'],str(sec+30),os.environ['CAD'],'-q','-t',str(sec),'--lrat','--no-binary',g,tag+'.pipe'],capture_output=True,text=True,stdin=subprocess.DEVNULL)
    o,e=kp.communicate(); ans='SAT' if 's SAT' in r.stdout else 'UNSAT' if 's UNSAT' in r.stdout else 'no answer'+(' (memory)' if 'stopped: memory' in r.stderr else '')
    line=f"{size} types {M[j]} solver {ans} checker {o.strip()[:120] if ans=='UNSAT' else '-'} | {round(time.time()-t0)} s | KB {mem(r.stderr)} {mem(e)} | {hashlib.sha256(txt.encode()).hexdigest()}"
    print(line,flush=True); open(log,'a').write(line+'\n')
    if ans=='SAT': open(f'{W}/sat_all_{a}_{b}_{c}_{j}.out','w').write(r.stdout)
