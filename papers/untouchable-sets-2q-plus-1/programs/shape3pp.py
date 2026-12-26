"""shape3 for prime powers q = p^k (q = 1 mod 4): criterion (A)-(D) of Theorem 1 over GF(q) built from an irreducible polynomial,
plus a direct count of tangent lines for every parameter set that passes (and for all sets if 'brute').
usage: shape3pp.py q [brute]"""
import sys,itertools
q=int(sys.argv[1]);brute=len(sys.argv)>2
p=next(r for r in range(2,q+1) if q%r==0);k=1
while p**k<q:k+=1
assert p**k==q
# elements: integers 0..q-1 = coefficient vectors base p; find irreducible monic polynomial of degree k
def polymulmod(a,b,mod):
    r=[0]*(2*k-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):r[i+j]=(r[i+j]+x*y)%p
    for d in range(2*k-2,k-1,-1):
        c=r[d]
        if c:
            for i in range(k+1):r[d-k+i]=(r[d-k+i]-c*mod[i])%p
    return r[:k]
dig=lambda n:[(n//p**i)%p for i in range(k)]
num=lambda v:sum(x*p**i for i,x in enumerate(v))
def pmod(a,b):   # remainder of a by monic b (coefficient lists, low degree first)
    a=a[:]
    while len(a)>=len(b):
        c=a[-1]
        if c:
            for i in range(len(b)):a[len(a)-len(b)+i]=(a[len(a)-len(b)+i]-c*b[i])%p
        a.pop()
    return a
def irreducible(f):  # trial division by all monic polynomials of degree 1..k//2
    for d in range(1,k//2+1):
        for cs in itertools.product(range(p),repeat=d):
            if not any(pmod(f,list(cs)+[1])):return False
    return True
mod=next(list(cs)+[1] for cs in itertools.product(range(p),repeat=k) if cs[0] and irreducible(list(cs)+[1])) if k>1 else None
if k==1:
    ADD=[[(a+b)%q for b in range(q)] for a in range(q)];MUL=[[(a*b)%q for b in range(q)] for a in range(q)]
else:
    ADD=[[num([(x+y)%p for x,y in zip(dig(a),dig(b))]) for b in range(q)] for a in range(q)]
    MUL=[[num(polymulmod(dig(a),dig(b),mod)) for b in range(q)] for a in range(q)]
NEG=[next(b for b in range(q) if ADD[a][b]==0) for a in range(q)]
INV=[0]+[next(b for b in range(q) if MUL[a][b]==1) for a in range(1,q)]
sub=lambda a,b:ADD[a][NEG[b]]
Q={MUL[x][x] for x in range(1,q)};NS=set(range(1,q))-Q
assert NEG[1] in Q
chi=lambda x:0 if x==0 else (1 if x in Q else -1)
sqrt={MUL[x][x]:x for x in range(1,q)}
chi4=lambda w:chi(sqrt[w])
def crit(c,e):
    if len(set(e))<2:return False
    for z in Q:
        if not any(chi4(MUL[z][INV[ci]])==ei for ci,ei in zip(c,e)):return False
    for u in NS:
        if all(chi(ADD[u][ci])==1 for ci in c):return False
    for i in range(3):
        ok=False
        for j in range(3):
            if j==i:continue
            d=MUL[c[i]][sub(c[i],c[j])]
            if chi(d)!=1:continue
            if chi(MUL[ADD[c[i]][sqrt[d]]][INV[c[j]]])==e[i]*e[j]:ok=True
        if not ok:return False
    return True
one=1
P=[(0,0,one)]+[(0,one,a) for a in range(q)]+[(one,a,b) for a in range(q) for b in range(q)]
def onl(pt,l):return ADD[ADD[MUL[pt[0]][l[0]]][MUL[pt[1]][l[1]]]][MUL[pt[2]][l[2]]]==0
def build(c,e):
    S={(0,one,0),(one,0,0),(0,0,one)}|{(one,0,t) for t in NS}
    for ci,ei in zip(c,e):S|={(one,y,MUL[ci][MUL[y][y]]) for y in range(1,q) if chi(y)==ei}
    return S
good=[];dis=0;tested=0
for c in itertools.combinations(sorted(Q),3):
    for e in itertools.product((1,-1),repeat=3):
        ok=crit(c,e)
        if ok or brute:
            S=build(c,e);assert len(S)==2*q+1
            t=sum(1 for l in P if sum(1 for x in S if onl(x,l))==1);tested+=1
            dis+=(t==0)!=ok
            if t==0:good.append((c,e))
print(f"q={q} (p={p},k={k},modulus coeffs {mod}): parameter sets that work: {len(good)}; direct tests {tested}; disagreements {dis}; first {good[:1]}",flush=True)
