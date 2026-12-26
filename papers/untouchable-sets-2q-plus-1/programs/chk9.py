"""Check the q=9 example of ANS-910 Sec. 4 with own GF(9) arithmetic: a+3b <-> a+b*u, u^2=2 (= -1 in F_3).
Set = union of the orbits of the listed representatives under (X,Y,Z) -> (hX, h^-1 Y, Z), h^4 = 1."""
p=3
def mul(x,y):
    a,b=x%3,x//3;c,d=y%3,y//3
    return ((a*c+2*b*d)%3)+3*((a*d+b*c)%3)
add=lambda x,y:((x%3+y%3)%3)+3*((x//3+y//3)%3)
inv=lambda x:next(y for y in range(1,9) if mul(x,y)==1)
def norm(v):
    for t in v:
        if t:
            i=inv(t);return tuple(mul(s,i) for s in v)
H=[h for h in range(1,9) if mul(mul(h,h),mul(h,h))==1]
reps=[(1,1,1),(1,0,0),(1,1,0),(1,0,1),(1,4,1),(1,7,1)]
S={norm((mul(h,x),mul(inv(h),y),z)) for (x,y,z) in reps for h in H}
pts=[(0,0,1)]+[(0,1,a) for a in range(9)]+[(1,a,b) for a in range(9) for b in range(9)]
from collections import Counter
cnt=Counter(sum(1 for s in S if add(add(mul(s[0],l[0]),mul(s[1],l[1])),mul(s[2],l[2]))==0) for l in pts)
print("q=9: |H|=",len(H),"size",len(S),"(2q+1=19) distribution",sorted(cnt.items()),"tangent lines",cnt.get(1,0))
