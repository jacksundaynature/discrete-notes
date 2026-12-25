#!/usr/bin/env python3
"""Control for check_records.py: records with one verified line removed, or with one line moved to the front, must not be accepted.   usage: control_records.py DATA WORKDIR"""
import subprocess,shutil,os,sys
D,W=sys.argv[1:]; os.makedirs(W,exist_ok=True); P=os.path.dirname(os.path.abspath(__file__)); fs=['n39_plain','n39_cover','n39_16_12_11','n39_15_13_11','n39_15_12_12','last']
def run(ch,what):
    for g in fs: shutil.copy(f'{D}/{g}.txt',f'{W}/{g}.txt')
    if ch:
        f,fn=ch; L=open(f'{W}/{f}.txt').read().split('\n'); open(f'{W}/{f}.txt','w').write('\n'.join(fn(L)))
    r=subprocess.run([sys.executable,P+'/check_records.py',W],capture_output=True,text=True); assert not r.stderr,r.stderr
    print(what,'accepted' if r.returncode==0 else 'rejected'); return r.returncode==0
assert run(None,'unchanged:')
for f in fs:
    v=[i for i,l in enumerate(open(f'{D}/{f}.txt').read().split('\n')) if 'checker VERIFIED' in l]
    assert not any(run((f,lambda L,i=i: L[:i]+L[i+1:]),f'{f}: verified line {i+1} removed:') for i in v)
i=max(i for i,l in enumerate(open(f'{D}/n39_15_12_12.txt').read().split('\n')) if 'checker VERIFIED' in l)
assert not run(('n39_15_12_12',lambda L: [L[i]]+L[:i]+L[i+1:]),'n39_15_12_12: last verified line moved to the front:')
