"""Controls for check_fixed_b.cpp: changes one value in a copy of a certificate and records the exit status of the checker.
Exit status 0: passed. 1: rejected for invalid or incomplete input; the error may be detected during enumeration. 2: a negative value was found.
All runs use certificate_fixed_b4_9_24.txt. Usage: python3 controls_fixed_b.py (compiles the checker into a temporary folder)."""
import os,random,subprocess,tempfile
from collections import Counter
here=os.path.dirname(os.path.abspath(__file__));tmp=tempfile.TemporaryDirectory();exe=os.path.join(tmp.name,'check');fn=os.path.join(tmp.name,'certificate.txt')
subprocess.run(['c++','-O2','-std=c++17','-o',exe,os.path.join(here,'check_fixed_b.cpp')],check=True)
L=open(os.path.join(here,'..','data','certificate_fixed_b4_9_24.txt')).read().split('\n')[:-1];D=int(L[0].split()[1][2:]);rng=random.Random(5)
COL={'P':2,'Q':2,'F':5,'S':6} # position of the changed number: the value of xi0 or xi1, or the constant coefficient of F or S
def run(M,*r):
    with open(fn,'w') as f: f.write('\n'.join(M)+'\n')
    return subprocess.run([exe,fn,*map(str,r)],capture_output=True).returncode
def moved(i,q):
    t=L[i].split();c=COL[t[0]];t[c]=str(int(t[c])+q);return run(L[:i]+[' '.join(t)]+L[i+1:],4,9,24)
def show(text,got,want):
    print(text,got,flush=True);assert got==want,(got,want)
show('unchanged certificate, exit status:',run(L,4,9,24),0)
show('claimed range 9..36:',run(L,4,9,36),2);show('claimed range 8..24:',run(L,4,8,24),2);show('claimed b=5:',run(L,5,9,24),1)
i=next(i for i,l in enumerate(L) if l[0]=='F');show(f'first F line deleted ({" ".join(L[i].split()[:5])}):',run(L[:i]+L[i+1:],4,9,24),1)
M=L[:];M[0]=M[0].replace(f'D={D}',f'D={D-1}');show('D lowered by 1 in the header:',run(M,4,9,24),2)
print('Two named entries of F_0, constant coefficient, changed by -1000D, -10D, +10D, +1000D:')
for key,want in (('F 0 v>. v.^ -',[2,0,0,2]),('F 0 ^v^ .<^ 01:-1',[0,0,0,0])):
    j,=[i for i,l in enumerate(L) if ' '.join(l.split()[:5])==key];show(f'  {key}: exit status',[moved(j,q*D) for q in (-1000,-10,10,1000)],want)
print('Twelve entries of each table, chosen at random with a fixed seed; "both" means that +q and -q are both rejected:');codes=Counter()
for ty in ('P','Q','F 0','F 1','F 2','S 0','S 1','S 2'):
    J=rng.sample([i for i,l in enumerate(L) if l.startswith(ty)],12);o=[]
    for q in (1,100000*D):
        r=[(moved(i,q),moved(i,-q)) for i in J];codes.update(x for v in r for x in v);o+=[sum(any(v) for v in r),sum(all(v) for v in r)]
    print(f'  {ty}: q=1 rejected {o[0]} (both {o[1]}); q=100000D rejected {o[2]} (both {o[3]})',flush=True);assert o[2]==12
print('exit statuses of the runs with random entries:',dict(sorted(codes.items())))
tmp.cleanup()
