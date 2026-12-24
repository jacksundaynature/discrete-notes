import sys,random
sys.path.insert(0,'programs')
from build import *
from pred import pred
mode=sys.argv[1]
if mode=='formula':          # one-sided form of the theorem = two-sided necessary condition, all d>=3
    c=b=0
    for n in range(4,int(sys.argv[2])+1):
        for d in range(3,n-1):
            if n*d%2:continue
            dense=2*d>n-1;D=n-1-d if dense else d
            for k in('ID','LD'):
                c+=1
                if least(k,D,n,dense)[0]!=pred(k,d,n):b+=1;print('DIFF',k,d,n,least(k,D,n,dense)[0],pred(k,d,n))
    print('formula: cases',c,'different',b)
if mode=='finite':           # Section 4.2, s<=11: n<=105 by the bound in the text; all n up to 130 are tried
    c=top=cap=0;bad=[]
    for D in range(3,17):
        for k in('ID','LD'):
            for dense in(False,True):
                for n in range(2*D+1+dense,131):
                    if n*D%2:continue
                    s,m,cn,T,e=least(k,D,n,dense)
                    if s>11 or 3*s<2*D:continue
                    c+=1;top=max(top,n);q=raise_to(cn,s,T-2*e,s-1 if dense else s)
                    cap+=q!=raise_to(cn,s,T-2*e,s-1 if dense and k=='LD' else s)
                    R=None if q is None else [D-z for z,v in q.items() for _ in range(v)]+([] if not dense else [D] if k=='LD' or s%2==0 else [D-1])
                    if R is None or len(R)!=n-s or not EG(R):bad.append((k,'dense' if dense else 'sparse',D,n,s))
    print('finite: cases',c,'largest n',top,'level cap matters',cap,'not covered',len(bad),bad)
if mode=='graphs':
    rng=random.Random(5);c=b=ctl=0
    for n in range(int(sys.argv[2]),int(sys.argv[3])+1,int(sys.argv[4])):
        for d in range(3,n-3):
            if n*d%2:continue
            for k in('ID','LD'):
                s,E=build(k,d,n,rng);c+=1
                if E is None or not valid(k,d,n,s,E):b+=1;print('BAD',k,d,n,s,E is None)
                elif valid(k,d,n,s-1,E):ctl+=1
    print('graphs: cases',c,'bad',b,'still a code with one detector less',ctl)
