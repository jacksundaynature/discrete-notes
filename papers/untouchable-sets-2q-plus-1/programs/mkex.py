# write explicit examples (one per q) to examples.txt: q=13 (monomial example), q=17,29,41 (Proposition 3 family)
import sys
sys.argv=['x','17'];out=[]
def fam(q,c,e):
    Q={x*x%q for x in range(1,q)};chi=lambda x:1 if x%q in Q else -1
    S=[(0,1,0),(1,0,0),(0,0,1)]+[(1,0,t) for t in range(1,q) if t not in Q]
    for ci,ei in zip(c,e):S+=[(1,y,ci*y*y%q) for y in range(1,q) if chi(y)==ei]
    return S
def mono13():
    q=13;Q={x*x%q for x in range(1,q)};H={1,3,9}
    S=[]
    for y in sorted(Q):
        for z in sorted(Q):
            # x=1 is in H; exclude the 9 points with y and z both in H (all three coordinates in the same coset of H)
            if not (y in H and z in H):S.append((1,y,z))
    return S
ex={13:mono13(),17:fam(17,(1,2,15),(1,-1,1)),29:fam(29,(1,7,16),(1,-1,-1)),41:fam(41,(1,5,9),(1,-1,1))}
with open('examples.txt','w') as f:
    for q,S in ex.items():f.write(f"{q} "+" ".join(",".join(map(str,p)) for p in S)+"\n")
print({q:len(S) for q,S in ex.items()})
