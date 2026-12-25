#!/usr/bin/env python3
"""Runs the solver and the checker again for the verified lines of the records: makes the formula of the line (halfsat.py, then cases.py or alltypes.py with DUMP),
compares its SHA-256 with the record, runs CaDiCaL and checks the LRAT proof through a pipe while it is written.  The proofs are not kept.
usage: verify39.py DATA CHECKER OUT PART OF        lines number i of the 90 with i % OF == PART;  that these 90 formulas are enough is checked by check_records.py
environment: CAD solver, GUARD run.sh, WORK folder, as in cases.py.   Exit status 0 only if all formulas agree with the records and all proofs are verified."""
import sys,re,os,subprocess,hashlib,itertools,time
D,K,OUT=sys.argv[1:4]; part,of=int(sys.argv[4]),int(sys.argv[5]); W=os.environ['WORK']; P=os.path.dirname(os.path.abspath(__file__)); G=os.environ['GUARD']; R='16,19,20,23'
rows=[]
for name in ('n39_plain','n39_cover','n39_16_12_11','n39_15_13_11','n39_15_12_12','last'):
    for l in open(f'{D}/{name}.txt'):
        m=re.match(r'\((\d+), (\d+), (\d+)\) (case|types) (.*?) ?(?:forbidden (\[.*?\]) )?solver UNSAT checker VERIFIED',l)
        if m: rows.append((m.group(1,2,3),m[4],m[5].strip(),[int(x) for x in re.findall(r'\d+',m[6] or '')],l.split()[-1],name))
mem=lambda t: (re.findall(r'largest memory (\d+)',t) or re.findall(r'memory (\d+)',t) or ['?'])[-1]
base=None; good=cnt=0; pipe=f'{W}/verify{part}.pipe'; f=f'{W}/verify{part}.cnf'; g=f+'.x'
if not os.path.exists(pipe): os.mkfifo(pipe)
for i,(a,kind,what,forb,sha,name) in enumerate(rows):
    if i%of!=part: continue
    sizes=tuple(map(int,a)); cu=(R,'16,23','16,23') if name!='n39_plain' else ('16,20,23','16,20,23','0') if sizes in((16,16,7),(16,14,9),(15,14,10)) else ('16,20,23','16,23','16,23')
    env=dict(os.environ,RANKS=R,DUMP=g,DONE=','.join(map(str,forb)))
    if kind=='types': env['FREE']='1'
    if (sizes,cu,kind)!=base: subprocess.run([sys.executable,P+'/halfsat.py','4',*a,*cu,f],env=env,check=True,capture_output=True); base=(sizes,cu,kind)
    if kind=='types': t=tuple(int(x) for x in re.findall(r'\d+',what)); cmd=['alltypes.py','4',*a,R,f,'1','x','x','9,14',str(list(itertools.combinations_with_replacement((9,14),4)).index(t))]
    else: cmd=['cases.py','4',*a,R,f,'1','x','x',what.split()[0]]
    subprocess.run([sys.executable,P+'/'+cmd[0],*cmd[1:]],env=env,check=True); same=hashlib.sha256(open(g,'rb').read()).hexdigest()==sha; t0=time.time()
    c=subprocess.Popen(['sh',G,'1300',K,g,pipe],stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
    r=subprocess.run(['sh',G,'1200',os.environ['CAD'],'-q','--lrat','--no-binary',g,pipe],capture_output=True,text=True,stdin=subprocess.DEVNULL); o,e=c.communicate()
    ans='UNSAT' if 's UNSAT' in r.stdout else 'SAT' if 's SAT' in r.stdout else 'no answer'; ok=same and ans=='UNSAT' and o.startswith('VERIFIED'); cnt+=1; good+=ok
    line=f"{i+1} {sizes} {kind} {what} | formula as recorded {same} | solver {ans} | checker {o.strip()} | {round(time.time()-t0)} s | KB {mem(r.stderr)} {mem(e)}"
    print(line,flush=True); open(OUT,'a').write(line+'\n')
line=f'part {part} of {of}: verified {good} of {cnt}'; print(line); open(OUT,'a').write(line+'\n'); sys.exit(good!=cnt)
