"""Controls for table.py: each damaged copy of the logs in out/ must give exit status 1 (and the undamaged copy 0)."""
import os,re,shutil,subprocess,sys,tempfile
o=sys.argv[1]
def edit(fn,f):
    def g(dst):
        p=os.path.join(dst,fn);L=open(p).read().split('\n');open(p,'w').write('\n'.join(f(L)))
    return g
def sub(pref,pat,rep):return lambda L:[re.sub(pat,rep,l) if l.startswith(pref) else l for l in L]
C={'none':lambda dst:None,
   'last ERR gap row deleted (d=120)':edit('gap_ERR2.txt',lambda L:[l for l in L if not l.startswith('ERR d 120 ')]),
   'DET d=110 system count set to 0':edit('gap_DET.txt',sub('DET d 110 ',r'systems \d+','systems 0')),
   'DET d=80 missing list nonempty':edit('gap_DET.txt',sub('DET d 80 ',r'missing \[\]','missing [(4400, 170, 0)]')),
   'ERR d=90 gap end changed by 1':edit('gap_ERR.txt',lambda L:[re.sub(r'up to (\d+)',lambda m:'up to %d'%(int(m[1])-1),l) if l.startswith('ERR d 90 ') else l for l in L]),
   'DET d=75 window row duplicated':edit('win_DET.txt',lambda L:L+[l for l in L if l.startswith('DET 75 ')]),
   'ERR d=65 window row deleted':edit('win_ERR.txt',lambda L:[l for l in L if not l.startswith('ERR 65 ')]),
   'ERR d=71 window period changed':edit('win_ERR.txt',sub('ERR 71 ',r'graph \((\d+),',lambda m:'graph (%d,'%(int(m[1])+2))),
}
f=0
for name,g in C.items():
    T=tempfile.mkdtemp()
    for x in os.listdir(o):
        if x.endswith('.txt'):shutil.copyfile(os.path.join(o,x),os.path.join(T,x))   # copyfile: without the permissions (read-only originals)
    g(T);r=subprocess.run([sys.executable,'table.py',T],capture_output=True).returncode
    ok=(r==0) if name=='none' else (r==1);f|=not ok
    print('table.py control:',name,'exit',r,'as expected' if ok else 'WRONG')
    shutil.rmtree(T)
sys.exit(f)
