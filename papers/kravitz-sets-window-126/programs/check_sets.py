# tests every set of sets_h21.txt from the definition, the monotonicity of the table, the averaging constants and a control
import sys
h=int(sys.argv[2]) if len(sys.argv)>2 else 21
def bad(X):
    S=set(X); return any((x+y-2*h)%2==0 and (x+y-2*h)//2 in S for x in X for y in X)
f=[0]; n=0; ctl=0
for l in open(sys.argv[1]):
    a=list(map(int,l.split())); n+=1; m,v,X=a[0],a[1],a[3:]
    assert m==n and len(X)==v==len(set(X)) and all(0<=x<n for x in X) and not bad(X); assert f[-1]<=v<=f[-1]+1; f.append(v)
    if n==22*h: ctl=sum(bad(X+[t]) for t in range(n) if t not in X); free=n-v
print("sets",n,"correct; f(%d) = %d"%(n,f[n]),"; one more cell added to the last set: a solution in",ctl,"of",free)
print("n with 11 f(n) = 3 n:",[m for m in range(1,n+1) if 11*f[m]==3*m]," n with 11 f(n) < 3 n:",[m for m in range(1,n+1) if 11*f[m]<3*m])
