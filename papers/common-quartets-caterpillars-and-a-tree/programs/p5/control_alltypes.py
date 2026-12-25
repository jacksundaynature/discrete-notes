#!/usr/bin/env python3
"""Control for alltypes.py: a real configuration (three classes of sizes A B C, 4 orders; literals of symsat.py N4 A B C).  Its orders are reversed so that each has
the smaller number of the two numbers of its type, sorted by type, and the leaves are numbered again by the new order 1.  The formula of this multiset must
accept the result (SAT); another multiset, or the same orders not sorted (if this changes anything), must be rejected (UNSAT).
usage: control_alltypes.py A B C SOLVER_OUTPUT RANKS CUTS2 CUTS3 CUTS4"""
import sys,subprocess,os,re
a,b,c=map(int,sys.argv[1:4]); so,ranks,c2,c3,c4=sys.argv[4:9]; P=os.path.dirname(os.path.abspath(__file__)); W=os.environ['WORK']; n=a+b+c; R=[int(x) for x in ranks.split(',')]; size=(a,b,c)
nv=4*n*(n-1)//2; S={int(t) for l in open(so) if l[0]=='v' for t in l.split()[1:] if 0<abs(int(t))<=nv}; assert len(S)==nv
col=[0]*a+[1]*b+[2]*c; O=[];k=0
for i in range(4):
    bef=[0]*n
    for x in range(n):
        for y in range(x+1,n):
            k+=1
            if k in S: bef[y]+=1
            else: bef[x]+=1
    O.append(sorted(range(n),key=bef.__getitem__))
f=W+'/ca.cnf'; env=dict(os.environ,RANKS=ranks,FREE='1'); subprocess.run([sys.executable,P+'/halfsat.py','4',str(a),str(b),str(c),c2,c3,c4,f],check=True,env=env,capture_output=True)
out=subprocess.run([sys.executable,P+'/cases.py','4',str(a),str(b),str(c),ranks,f,'1','x','x','list'],capture_output=True,text=True,check=True,env=env).stdout
num={eval(re.match(r'\d+ (\(\(.*\)\))',l)[1]):int(l.split()[0]) for l in out.strip().split('\n')}
typ=lambda o: num[tuple(tuple(sum(col[x]==z for x in o[:t]) for z in range(3)) for t in R)]
Q=sorted((min((typ(o),o),(typ(o[::-1]),o[::-1])) for o in O),key=lambda p:p[0]); T=[p[0] for p in Q]; print('leaves',n,'types of the orders',T)
def ask(types,orders):
    off=[0,a,a+b]; lab={}
    for x in orders[0]: lab[x]=off[col[x]]; off[col[x]]+=1
    U=[];k=0
    for o in orders:
        pos={lab[x]:i for i,x in enumerate(o)}
        for x in range(n):
            for y in range(x+1,n): k+=1; U.append(k if pos[x]<pos[y] else -k)
    g=W+'/ca2.cnf'; ty=','.join(map(str,sorted(set(types)))); import itertools
    j=list(itertools.combinations_with_replacement(sorted(set(types)),4)).index(tuple(types))
    subprocess.run([sys.executable,P+'/alltypes.py','4',str(a),str(b),str(c),ranks,f,'1','x','x',ty,str(j)],env=dict(env,DUMP=g),check=True)
    h,bd=open(g).read().split('\n',1); w=h.split(); open(g,'w').write(f'p cnf {w[2]} {int(w[3])+nv}\n'+bd+''.join(f'{u} 0\n' for u in U))
    r=subprocess.run(['sh',os.environ['GUARD'],'60',os.environ['CAD'],'-q',g],capture_output=True,text=True).stdout; return 'SAT' if 's SAT' in r else 'UNSAT' if 's UNSAT' in r else 'none'
r=ask(T,[p[1] for p in Q]); print(' its own multiset:',r); assert r=='SAT'
T2=[T[0]]*3+[T[3]] if T!=[T[0]]*3+[T[3]] else [T[0]]*4
if T2!=T: r=ask(T2,[p[1] for p in Q]); print(' multiset',T2,':',r); assert r=='UNSAT'
if len(set(T))>1: r=ask(T,[p[1] for p in Q[::-1]]); print(' orders in the wrong order:',r); assert r=='UNSAT'
