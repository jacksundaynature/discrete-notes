#!/usr/bin/env python3
"""Checks stored LRAT proofs again with the checker of the Lean standard library.  No solver, no change of priorities, no lock, one process at a time.
For each chosen formula: makes it with the programs of the paper, compares its SHA-256 with the record of the paper, compares the SHA-256 of the stored proof
with the list, runs `lratmain FORMULA PROOF` and reads its answer.  Largest memory is the exact value of the system (wait4).
usage: recheck.py PAPER LRATMAIN PROOFLIST PROOFS WORK NAME...
  PAPER      folder of the paper (programs, programs/p5, data/lrat.txt, data/p5)          LRATMAIN   the program compiled from LratMain.lean
  PROOFLIST  file with lines `SHA-256  name.bin`        PROOFS   folder with the files name.bin        WORK   a folder for the formulas (overwritten)
  NAME       01 ... 90 for P_5(4) <= 39 (order of the verified lines in data/p5), k883, a766_ABBCC, ... for P_4(4) <= 19, or 'all'
Exit status 0 only if everything agrees and all proofs are accepted."""
import sys,re,os,subprocess,hashlib,itertools,time
Q,K,LIST,PR,W=map(os.path.abspath,sys.argv[1:6]); names=sys.argv[6:]; os.makedirs(W,exist_ok=True); P=Q+'/programs/p5'; R='16,19,20,23'; f=W+'/base.cnf'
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
assert len(r19)==52 and len(r39)==90
if names==['all']: names=sorted(want)
base=None; small=False
def run(*c,**k): subprocess.run([sys.executable,*c],check=True,capture_output=True,**k)
def formula(name):
    """makes the formula; returns its file and the SHA-256 in the record of the paper"""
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
good=0
for name in names:
    g,rec=formula(name); a=sha(g)==rec; b=sha(f'{PR}/{name}.bin')==want[name]; t=time.time(); out=W+'/out.txt'
    with open(out,'w') as o: p=subprocess.Popen([K,g,f'{PR}/{name}.bin'],stdout=o,stderr=subprocess.STDOUT); _,st,ru=os.wait4(p.pid,0)
    s=open(out).read(); ok=os.waitstatus_to_exitcode(st)==0 and 'text of the formula read is the file: true' in s and '\nUNSAT (verified)\n' in s; good+=a and b and ok
    mb=ru.ru_maxrss/(1e6 if sys.platform=='darwin' else 1e3); print(f"{name} formula as recorded {a} | proof as listed {b} | {'UNSAT (verified)' if ok else 'NOT VERIFIED: '+s.strip()[-200:]} | {time.time()-t:.1f} s, {mb:.0f} MB",flush=True)
print(f'verified {good} of {len(names)}'); sys.exit(good!=len(names))
