"""RED:IC, d=6 and d=7, all admissible n with F(d,n)<=d: is F(d,n) attained?  usage: below.py EXACT"""
import os,subprocess,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from val import f
got=[];c=0
for d in(6,7):
    for n in range(d+1,4*d):
        if n*d%2 or f('RED',d,n)>d:continue
        o=subprocess.run([sys.argv[1],str(d),str(f('RED',d,n)),'RED',str(n)],capture_output=True,text=True,check=True).stdout;c+=1
        assert (' EXISTS ' in o)!=(' NONE ' in o)
        if ' EXISTS ' in o:got.append((d,n))
print('F(d,n)<=d:',c,'cases, attained for (d,n) in',got);sys.exit(got!=[(6,17),(6,18),(7,24)])
