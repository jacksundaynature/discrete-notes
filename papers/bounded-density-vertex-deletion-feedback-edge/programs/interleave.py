"""Check: for a chain with m = least number of cuts (end pieces may be up to c, as when the hubs are
deleted), any two feasible m-cut vectors C <= C' (componentwise, sorted) interleave: C'_t < C_{t+1}.
Also: feasible m-cut vectors are closed under componentwise min and max."""
import itertools, random, sys
def pieces(w, cuts):
    out=[];cur=0;cs=set(cuts)
    for i,x in enumerate(w):
        if i in cs: out.append(cur);cur=0
        else: cur+=x
    out.append(cur);return out
rnd=random.Random(int(sys.argv[1])); bad_i=bad_l=0; pairs=0
for _ in range(int(sys.argv[2])):
    c=rnd.randint(2,8); n=rnd.randint(2,11); w=[rnd.randint(1,rnd.choice([1,2,c])) for _ in range(n)]
    for m in range(n+1):
        F=[C for C in itertools.combinations(range(n),m) if all(p<=c for p in pieces(w,C))]
        if F: break
    if m<1: continue
    Fs=set(F)
    for C in F:
        for D in F:
            lo=tuple(min(a,b) for a,b in zip(C,D)); hi=tuple(max(a,b) for a,b in zip(C,D))
            if lo not in Fs or hi not in Fs: bad_l+=1
            if all(a<=b for a,b in zip(C,D)) and C!=D:
                pairs+=1
                if any(D[t]>=C[t+1] for t in range(m-1)): bad_i+=1
print('comparable pairs',pairs,'interleaving failures',bad_i,'lattice failures',bad_l)
