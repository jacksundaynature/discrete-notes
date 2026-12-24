# controls: damages one place of each proved template U,V (letter +1 / length +-1 / one more block) and checks that the proof fails
import sys,json,copy,random
from fractions import Fraction as Fr
from param import *
from famcheck_lib import parse_region
import provefam
k=int(sys.argv[1]); random.seed(int(sys.argv[2]) if len(sys.argv)>2 else 1)
def tup(T): return [tuple([sg[0],[(l,tuple(F)) for l,F in sg[1]]]+([tuple(sg[2])] if sg[0]=='P' else [])) for sg in T]
tot=rej=0;passed=[]
for line in open(f'fam_k{k}.jsonl'):
    d=json.loads(line)
    if d['status']!='PROVED': continue
    U=tup(d['U']);V=tup(d['V']);j=d['j']
    for P in d['parts']:
        a0,ah,l1,m1,l2,m2=parse_region(P['region']); R=Region(a0,ah,l1,m1,l2,m2)
        muts=[]
        for which in (0,1):
            T=[U,V][which]
            for si,sg in enumerate(T):
                for ri in range(len(sg[1])):
                    for mut in ('letter','len+1','len-1'): muts.append((which,si,ri,mut))
                if sg[0]=='P': muts.append((which,si,None,'count+1'))
        for which,si,ri,mut in random.sample(muts,min(12,len(muts))):
            T2=copy.deepcopy([U,V][which]); sg=T2[si]; runs=list(sg[1])
            if mut=='letter': l,F=runs[ri]; runs[ri]=((l+1)%(k+1),F)
            elif mut=='len+1': l,F=runs[ri]; runs[ri]=(l,fadd(F,(0,0,1)))
            elif mut=='len-1': l,F=runs[ri]; runs[ri]=(l,fsub(F,(0,0,1)))
            if mut=='count+1': T2[si]=(sg[0],runs,(sg[2][0],sg[2][1]+1))
            else: T2[si]=(sg[0],runs)+tuple(sg[2:])
            UU,VV=(T2,V) if which==0 else (U,T2)
            tot+=1
            try:
                Q0,_=provefam.prove_region(k,j,UU,VV,R,P['qmin'])
                provefam.minimality2(k,j,UU,VV,R,P['qmin'],Q0,d['const'])
                passed.append((j,P['region'],which,si,ri,mut,d['const']))
            except (Fail,Split,AssertionError,ValueError,IndexError): rej+=1
print('k',k,'controls',tot,'rejected',rej)
bad=[x for x in passed if not (x[2]==1 and x[5]=='count+1' and x[6])]
print('  passed, except those that only add a block to V with a constant period:',len(bad),bad[:5])
