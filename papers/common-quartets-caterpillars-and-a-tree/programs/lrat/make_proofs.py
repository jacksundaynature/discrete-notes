#!/usr/bin/env python3
"""Makes the shortened LRAT proofs of the 142 formulas again: makes the formula with the programs of the paper, compares its SHA-256 with the record, runs CaDiCaL
with an LRAT proof in a file, and shortens the proof with trim2.  The result need not be trusted; it is checked by lratmain (see recheck.py).
usage: make_proofs.py PAPER SOLVER TRIM2 PROOFLIST PROOFS WORK NAME...
  NAME as in recheck.py: 01 ... 90, k883, a766_ABBCC, ... or 'all'.  Writes PROOFS/NAME.bin and says if it is the file of PROOFLIST; with another version of the
  solver it can be another proof.  WORK/proof.lrat is overwritten for each formula; the largest one has 5.8 GB.   Exit status 0 only if all proofs were made."""
import sys,re,os,subprocess,hashlib,itertools,time
Q,CAD,TRIM,LIST,PR,W=map(os.path.abspath,sys.argv[1:7]); names=sys.argv[7:]; P=Q+'/programs/p5'; R='16,19,20,23'; f=W+'/base.cnf'
for d in (PR,W): os.makedirs(d,exist_ok=True)
def sha(p):
    h=hashlib.sha256()
    with open(p,'rb') as g:
        while (x:=g.read(1<<20)): h.update(x)
    return h.hexdigest()
want={l.split()[1][:-4]:l.split()[0] for l in open(LIST)}
r19={l.split()[0]:l.split()[1] for l in open(Q+'/data/lrat.txt') if 'checker: VERIFIED' in l}; r39=[]
for name in ('n39_plain','n39_cover','n39_16_12_11','n39_15_13_11','n39_15_12_12','last'):
    for l in open(f'{Q}/data/p5/{name}.txt'):
        m=re.match(r'\((\d+), (\d+), (\d+)\) (case|types) (.*?) ?(?:forbidden (\[.*?\]) )?solver UNSAT checker VERIFIED',l)
        if m: r39.append((m.group(1,2,3),m[4],m[5].strip(),re.findall(r'\d+',m[6] or ''),l.split()[-1],name))
if names==['all']: names=sorted(want)
base=None; small=False
def run(*c,**k): subprocess.run([sys.executable,*c],check=True,capture_output=True,**k)
def formula(name):                                                          # the same as in recheck.py
    global base,small
    if name in r19:
        if not small:
            for a in ('883','874','775','766','865'): run(Q+'/programs/sat3col_skel.py','3',*a,f'{W}/k{a}.cnf')
            run(Q+'/programs/all_cases.py',W+'/k766.cnf',W+'/k865.cnf',W); small=True
        return f'{W}/{name}.cnf',r19[name]
    a,kind,what,forb,rec,src=r39[int(name)-1]; z=tuple(map(int,a)); g=W+'/formula.cnf'
    cu=(R,'16,23','16,23') if src!='n39_plain' else ('16,20,23','16,20,23','0') if z in((16,16,7),(16,14,9),(15,14,10)) else ('16,20,23','16,23','16,23')
    env=dict(os.environ,RANKS=R,DUMP=g,DONE=','.join(forb),WORK=W)
    if kind=='types': env['FREE']='1'
    if (z,cu,kind)!=base: run(P+'/halfsat.py','4',*a,*cu,f,env=env); base=(z,cu,kind)
    if kind=='types': t=tuple(map(int,re.findall(r'\d+',what))); c=['alltypes.py','4',*a,R,f,'1','x','x','9,14',str(list(itertools.combinations_with_replacement((9,14),4)).index(t))]
    else: c=['cases.py','4',*a,R,f,'1','x','x',what.split()[0]]
    run(P+'/'+c[0],*c[1:],env=env); return g,rec
made=0
for name in names:
    g,rec=formula(name); a=sha(g)==rec; m=open(g).readline().split()[3]; o=f'{PR}/{name}.bin'; t=time.time()
    s=subprocess.run([CAD,'-q','--lrat','--no-binary',g,W+'/proof.lrat'],capture_output=True,text=True,stdin=subprocess.DEVNULL); t1=time.time()
    q=subprocess.run([TRIM,m,W+'/proof.lrat',o],capture_output=True,text=True) if 's UNSAT' in s.stdout else None; ok=a and q is not None and q.returncode==0; made+=ok
    print(f"{name} formula as recorded {a} | solver {'UNSAT' if 's UNSAT' in s.stdout else 'no answer'} {t1-t:.0f} s | {q.stdout.strip() if ok else 'no proof'} | proof as listed {ok and sha(o)==want[name]}",flush=True)
print(f'made {made} of {len(names)}'); sys.exit(made!=len(names))
