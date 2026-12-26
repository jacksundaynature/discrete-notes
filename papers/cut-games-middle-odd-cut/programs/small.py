"""pointwise certificates for x<=X and d/x>=7/8 (the points outside the sectors 0..6)"""
import sys,json
from sweep import *
X=int(sys.argv[1]);f=open(sys.argv[2],'w');n=0;bad=[]
for x in range(4,X+1,2):
    for d in range(1,x,2):
        if 8*d<7*x: continue
        T=point(x,d)
        try:
            if not T: raise Fail('no period found')
            R=verify(T,(x,d),[(x,d,1)]);n+=1
            f.write(json.dumps(dict(kind='point',sample=(x,d),p=T[0],s=T[1],windows=T[2],rays=R.r))+'\n');f.flush()
            print((x,d),'y=',3*x-d,'p=',T[0][2],'s=',T[1],'windows',len(T[2]),flush=True)
        except Fail as e: bad.append((x,d));print('FAIL',x,d,e,flush=True)
print('points',n,'bad',bad)
