# Exact check of Section 4.1 (Propositions 7 to 9). Written from the text of ANS-804, not from its programs.
# A ballot is a pair (set of rounds approving a, set of rounds approving b).
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, ceil, log2, factorial
from collections import Counter
def H(k): return sum((F(1,j) for j in range(1,k+1)),F(0))
def phi(us):
    return sum(c*H(u) for u,c in Counter(us).items())
def report(name,l,V,delta):
    n=len(V); u=[len(A) for A,B in V]; base=phi(u); m=min(u); psi=[];dphi=[];dmin=[]
    for r in range(l):
        w=[x-(r in A)+(r in B) for x,(A,B) in zip(u,V)]
        dphi.append(phi(w)-base); dmin.append(min(w)-m); psi.append(phi(w)-delta*min(w)-base+delta*m)
    print(name,'n',n,'l',l,'sat',sorted(Counter(u).items()))
    print('  (dPhi,dmin,dPsi): rounds',[(str(a),b,str(c),k) for (a,b,c),k in Counter(zip(dphi,dmin,psi)).items()])
    print('  max dPsi <= 0:',max(psi)<=0,' max dPhi',max(dphi))
    allb=all(len(B)>=len(A)+1 for A,B in V)
    print('  all-b strictly better for every voter (wCore violated, S=N):',allb)
    # condition (2) of [T] by thresholds
    bad=[]
    for beta in range(1,l+1):
        U=[v for v,x in zip(V,u) if x<beta]
        h=sum(max(sum(r in A for A,B in U),sum(r in B for A,B in U)) for r in range(l))
        if h>=n*beta: bad.append((beta,len(U),h))
    print('  condition (2) violated at (beta,|U|,H(U)):',bad)
    return max(psi)<=0,allb,bad,max(dphi)
def cyclic(l,kap):
    D,P,Q=0,l//2-1,l//2
    V=[({D},{P,Q})]
    dest=[P,P,Q,Q]
    for j in range(l):
        A={(j+i)%l for i in range(4)};B={(j+i)%l for i in range(4,9)}
        if D in A: A.remove(D);x=dest.pop();assert x not in A|B;A.add(x)
        V.append((A,B))
    assert not dest
    for u,k in kap.items():
        assert u>=5 and u<=l//2-(2 if k>0 else 3)
        mv={(P-u+1)%l:(P,D),(Q-u+1)%l:(Q,D)} if k>0 else {(1-u)%l:(D,P),(2-u)%l:(D,Q)}
        for j in range(l):
            A={(j+i)%l for i in range(u)};B={(j+i)%l for i in range(u,2*u+1)}
            if j in mv:
                x,y=mv[j];assert x in A and y not in A|B;A.remove(x);A.add(y)
            V+=[(A,B)]*abs(k)
    assert all(not A&B and len(B)==len(A)+1 for A,B in V)
    return V
teh=lambda l:F(1,4*l**3)
l=80;V=cyclic(l,{34:1,35:-4,36:6,37:-4,38:1})
r=report('Prop 7',l,V,teh(l)); assert len(V)==1361 and r[0] and r[1] and not r[2]
print('  ordinary threshold 1/(2l^2) also stops:',r[3]<F(1,2*l*l),' 1/l^2:',r[3]<F(1,l*l))
# example 2
l=31;V=[({g},set(range(l))-{g}) for g in range(4) for _ in range(26)]
for u,B,s,o in [(24,112,51,92),(25,560,17,516),(26,224,214,184),(27,448,0,448),(28,112,55,108)]:
    S=[set() for _ in range(B)];p=0
    for q in range(l):
        for _ in range(s if q<4 else o): S[p%B].add(q);p+=1
    assert all(len(x)==u for x in S); V+=[(x,set()) for x in S]
r=report('Prop 9(a)',l,V,teh(l)); assert len(V)==1560 and r[0] and r[2]
# Core for EX2: coalition lies in U; by symmetry only group sizes and numbers of special/ordinary rounds in T matter
n=1560;viol=0;cnt=0
for t4 in range(5):
  for t in range(max(1,t4),t4+28):
    for sz in range(1,105):
        k=t*sz//n; cnt+=1
        if k<=1: continue             # at most k approvals, need 2
        assert k==2
        # need S to approve both chosen candidates on EVERY 2-set R; a special round splits S unless S is in one group or avoids one
        if t4==0 or sz<=78: viol+=1
print('Prop 9(a) Core: cases',cnt,'possible blocking cases',viol); assert viol==0
# Proposition 9(b)
l=6;n=4;a=[{1,3,4}]+[{2,3,4}]*2+[{3,4}]*3;b=[{2}]+[{1,2}]*5
sat=lambda R,x,i:sum(i in (a[r] if c==0 else b[r]) for r,c in zip(R,x))
full=range(6);u={i:sat(full,(0,)*6,i) for i in range(1,5)}
def core(u):
    for s in range(1,5):
        for S in combinations(range(1,5),s):
            for t in range(1,7):
                for T in combinations(range(6),t):
                    k=t*s//n
                    if all(any(all(sat(R,x,i)>u[i] for i in S) for x in product((0,1),repeat=k)) for R in combinations(T,k)): return S,T
c2=all(max(u[i] for i in S)>=sum(max(len(set(S)&a[r]),len(set(S)&b[r])) for r in range(6))//n for s in range(1,5) for S in combinations(range(1,5),s))
po=not any(all(sat(full,x,i)>=u[i] for i in u) and any(sat(full,x,i)>u[i] for i in u) for x in product((0,1),repeat=6))
print('Prop 9(b) u',u,'(2):',c2,'Pareto:',po,'Core violation:',core(u)); assert c2 and po and core(u)
# families of Proposition 8: closed forms, then two full instances
for A in range(1,40):
    for h in range(12):
        p=1
        for i in range(h+1):p*=A+i
        assert sum(F((-1)**j*comb(h,j),A+j) for j in range(h+1))==F(factorial(h),p)
l=64;h=ceil(log2(l));A=l//3;V=cyclic(l,{A+j:(-1)**j*comb(h,j) for j in range(h+1)})
r=report('Prop 8(a) l=64',l,V,F(0)); assert r[1]; print('  exponent -log(max dPhi)/log(l) =',-log2(r[3])/log2(l))
l,p=64,2;A=l//3;z0=sum(F((-1)**j*comb(p,j),A+j) for j in range(p+1));d=F(1,l**p);c=int(d/(2*z0))+1;assert d/2<c*z0<d
r=report(f'Prop 8(b) l={l} p={p} multiplier {c}',l,cyclic(l,{A+j:c*(-1)**j*comb(p,j) for j in range(p+1)}),d); assert r[0] and r[1]
# the Lemma on random coefficients, including the ends u=5 and u=l/2-2 (there only positive)
import random
rng=random.Random(99); cases=0
for l in (24,26,30,36):
    for _ in range(12):
        top=l//2-2; kap={u:rng.choice([-2,-1,1,2]) for u in rng.sample(range(5,top),2)}; kap[top]=rng.randint(0,2); kap[5]=rng.choice([-1,1])
        kap={u:k for u,k in kap.items() if k}
        V=cyclic(l,kap); z=sum(F(k,u) for u,k in kap.items()); u0=[len(A) for A,B in V]
        assert len(V)==1+l*(1+sum(map(abs,kap.values())))
        for r in range(l):
            w=[x-(r in A)+(r in B) for x,(A,B) in zip(u0,V)]
            want=(-2*z,-1) if r==0 else (z,1) if r in (l//2-1,l//2) else (0,0)
            assert (phi(w)-phi(u0),min(w)-min(u0))==want
        cases+=1
print('Lemma: all changes as stated in',cases,'random elections')
print('ALL OK')
