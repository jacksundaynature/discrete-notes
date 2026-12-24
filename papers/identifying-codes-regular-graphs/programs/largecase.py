"""Section 4.3, case s>=12, 3s>=2D: the sizes chosen in the proof (at most 3, or at most 4 with D>=10), feasibility and Erdos-Gallai; every n for s=12..smax."""
import sys
sys.path.insert(0,'programs')
from build import least,mincounts,raise_to,EG
smax=int(sys.argv[1]);c=I=II=0;bad=[]
for D in range(3,3*smax//2+1):
    for k in('ID','LD'):
        for dense in(False,True):
            n=2*D+1+dense
            while True:
                s,m,cn,T,e=least(k,D,n,dense)
                if s>smax:break
                if n*D%2==0 and s>=12 and 3*s>=2*D:
                    c+=1;first=m+1<=(s-1)*(s-2)//2+(s-1 if k=='LD' else 0);I+=first;II+=not first
                    if first:       # x sets of size 2 become triples
                        q=dict(cn);x=T-sum(a*b for a,b in q.items());q[2]=q.get(2,0)-x;q[3]=q.get(3,0)+x;ok=set(a for a in q if q[a])<={1,2,3} and q[2]>=0 and 0<=x<=D+2
                    else:q=raise_to(cn,s,T,4);ok=q is not None and D>=10
                    if ok and e==0:
                        R=[D-a for a,b in q.items() for _ in range(b)]+([] if not dense else [D] if k=='LD' or s%2==0 else [D-1]);ok=len(R)==n-s and EG(R)
                    if not ok or e:bad.append((k,dense,D,n,s,e))
                n+=1
print('large case: cases',c,'(I',I,', II',II,') bad',len(bad),bad[:5])
