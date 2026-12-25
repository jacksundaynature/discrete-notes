#!/usr/bin/env python3
"""Control for cases.py: a real configuration (three classes, 4 orders, found without cuts; solver output of symsat.py N4 A B C) must satisfy the formula of the
case of its order 1 when all classes of cases are forbidden that do not occur among its orders; and must not satisfy it when the case of
one of its other orders is forbidden too (if this is another class) or when another case is asked for.   usage: control_cases.py A B C SOLVER_OUTPUT RANKS CUTS2 CUTS3 CUTS4"""
import sys,subprocess,os,re,itertools
a,b,c=map(int,sys.argv[1:4]); so,ranks,c2,c3,c4=sys.argv[4:9]; P=os.path.dirname(os.path.abspath(__file__)); W=os.environ['WORK']; n=a+b+c; R=[int(x) for x in ranks.split(',')]; size=(a,b,c)
nv=4*n*(n-1)//2; U=[int(t) for l in open(so) if l[0]=='v' for t in l.split()[1:] if 0<abs(int(t))<=nv]; assert len(U)==nv
col=[0]*a+[1]*b+[2]*c; S=set(U); prof=[]; k=0
for i in range(4):
    bef=[0]*n
    for x in range(n):
        for y in range(x+1,n):
            k+=1
            if k in S: bef[y]+=1
            else: bef[x]+=1
    prof.append(tuple(tuple(sum(col[x]==z and bef[x]<t for x in range(n)) for z in range(3)) for t in R))
env=dict(os.environ,RANKS=ranks); f=W+'/cc.cnf'; subprocess.run([sys.executable,P+'/halfsat.py','4',str(a),str(b),str(c),c2,c3,c4,f],check=True,env=env,capture_output=True)
L=subprocess.run([sys.executable,P+'/cases.py','4',str(a),str(b),str(c),ranks,f,'1','x','x','list'],capture_output=True,text=True,check=True).stdout.strip().split('\n')
num={};cl={}
for l in L:
    m=re.match(r'(\d+) (\(\(.*\)\)) ?(?:image of (\d+))?',l); num[eval(m[2])]=int(m[1]); cl[int(m[1])]=int(m[3] or m[1])
me=[num[p] for p in prof]; mine={cl[x] for x in me}; allc=set(cl.values()); print('leaves',n,'classes of cases',len(allc),'cases of the four orders',me,'classes',sorted(mine))
def ask(case,done):
    g=W+'/cc2.cnf'; subprocess.run([sys.executable,P+'/cases.py','4',str(a),str(b),str(c),ranks,f,'1','x','x',str(case)],env=dict(env,DUMP=g,DONE=','.join(map(str,sorted(done)))),check=True)
    h,bd=open(g).read().split('\n',1); w=h.split(); open(g,'w').write(f'p cnf {w[2]} {int(w[3])+nv}\n'+bd+''.join(f'{u} 0\n' for u in U))
    o=subprocess.run(['sh',os.environ['GUARD'],'60',os.environ['CAD'],'-q',g],capture_output=True,text=True).stdout; return 'SAT' if 's SAT' in o else 'UNSAT' if 's UNSAT' in o else 'none'
r=ask(me[0],allc-mine); print(' case of order 1, all absent classes forbidden:',r); assert r=='SAT'
for x in sorted(mine-{cl[me[0]]}): r=ask(me[0],(allc-mine)|{x}); print(' class',x,'of another order forbidden too:',r); assert r=='UNSAT'
o=next((j for j in cl if j!=me[0]),None)
if o is not None: r=ask(o,set()); print(' another case for order 1:',r); assert r=='UNSAT'
