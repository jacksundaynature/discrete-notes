#!/usr/bin/env python3
"""Controls for lratcheck: the LRAT proof of a small unsatisfiable formula (sat3col.py 1 2 2 2) is changed.
(1) one hint is removed from one step; (2) the final empty clause is removed; (3) the formula is replaced by a satisfiable one
(sat3col.py 1 2 2 1) with the same proof.  None of these may be VERIFIED.   usage: check_checker.py ./lratcheck SOLVER DIR"""
import os,random,subprocess,sys
chk,solver,d=sys.argv[1:]; P=os.path.dirname(os.path.abspath(__file__)); f=lambda x: os.path.join(d,x)
for a,n in(((1,2,2,2),'small.cnf'),((1,2,2,1),'sat.cnf')): subprocess.run([sys.executable,P+'/sat3col.py',*map(str,a),f(n)],check=True)
subprocess.run([solver,'-q','--lrat','--no-binary',f('small.cnf'),f('small.lrat')],capture_output=True)
ok=lambda c,p: subprocess.run([chk,f(c),f(p)],capture_output=True,text=True).stdout.startswith('VERIFIED')
L=open(f('small.lrat')).read().rstrip('\n').split('\n'); print('unchanged proof, steps',len(L),'verified',ok('small.cnf','small.lrat'))
def mut(M): open(f('mut.lrat'),'w').write('\n'.join(M)+'\n'); return ok('small.cnf','mut.lrat')
tot=acc=0
for i,l in enumerate(L):
    w=l.split()
    if w[1]=='d': continue
    z=w.index('0',1)
    for j in range(z+1,len(w)-1): tot+=1; acc+=mut(L[:i]+[' '.join(w[:j]+w[j+1:])]+L[i+1:])
print('one hint removed: accepted',acc,'of',tot)
e=[i for i,l in enumerate(L) if l.split()[1]=='0']; print('empty clause removed: accepted',int(mut([l for i,l in enumerate(L) if i not in e])),'of 1')
print('satisfiable formula with this proof: accepted',int(ok('sat.cnf','small.lrat')),'of 1')
