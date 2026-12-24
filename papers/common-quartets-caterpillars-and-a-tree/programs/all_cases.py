#!/usr/bin/env python3
"""All cases for the classes 7,6,6 and 8,6,5, without using symmetry between the cases, and two CNFs that say "no case applies".
usage: all_cases.py k3_7_6_6.cnf k3_8_6_5.cnf DIR      writes DIR/a766_*.cnf, a865_*.cnf, cover766.cnf, cover865.cnf and prints the names.
A case is a conjunction of literals of order 1.  cover = the CNF and, for each case, the clause that negates it; if it is unsatisfiable,
every solution of the CNF belongs to one of the cases."""
import itertools,sys,os
f766,f865,d=sys.argv[1:]; n=19; var={}
for i in range(3):
    for x in range(n):
        for y in range(x+1,n): var[i,x,y]=len(var)+1
lt=lambda x,y: var[0,x,y] if x<y else -var[0,y,x]
chain=lambda s:[lt(x,y) for x,y in itertools.combinations(s,2)]
c766={}
for w in sorted(set(itertools.permutations('ABBCC'))):
    lab={'A':iter([3]),'B':iter([9,10]),'C':iter([15,16])}; c766[''.join(w)]=chain([next(lab[c]) for c in w])
c865={}; O=[(4,4),(4,3),(3,4)]
for f in O:
    for b in O:
        u=[]
        for w,w2,lo,m in((f[0],b[0],8,6),(f[1],b[1],14,5)):
            u.append(lt(lo+w-1,4)); u+=[lt(4,lo+w)] if w<m else []
            u.append(lt(3,lo+m-w2)); u+=[lt(lo+m-w2-1,3)] if w2<m else []
        nm='%d%d_%d%d'%(f+b)
        if nm!='43_43': c865[nm]=u; continue
        for w,s in(('BBC',(10,11,16)),('BCB',(10,16,11)),('CBB',(16,10,11))):
            for c,z in(('A',0),('B',8),('C',14)): c865[nm+'_'+w+'_'+c]=u+chain(s)+[lt(z,g) for g in(0,8,14) if g!=z]
for f,cs,t in((f766,c766,'766'),(f865,c865,'865')):
    h,body=open(f).read().split('\n',1); nv,m=h.split()[2:]
    def out(name,extra):
        with open(os.path.join(d,name+'.cnf'),'w') as g: g.write(f'p cnf {nv} {int(m)+len(extra)}\n'+body+''.join(' '.join(map(str,c))+' 0\n' for c in extra))
        print(name)
    out('cover'+t,[[-x for x in u] for u in cs.values()])
    for k,u in cs.items(): out('a'+t+'_'+k,[[x] for x in u])
