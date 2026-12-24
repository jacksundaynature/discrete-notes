# Independent verifier (integers of the standard library only; shares no code with the generator).
# What is checked: T=num/den, x=1/T, p=|w|. weights q_d = x^d/(1-x^p) = den^d num^(p-d)/(num^p-den^p)  (1<=d<=p).
#  for each vertex (a,V_ai) (a nonnegative integer vector on the coordinates with w_r=a) and each letter b
#   sum_{s: w_s=a} q_{d(r,s)} V_ai[s] <= sum_j c_j V_bj[r]  (all r with w_r=b), c_j>=0, sum c_j <= 1,
#  and for each a there is a vertex with all coordinates positive. => occ(w^m,v) <= C T^{pm} for all v, m.
import sys,json
def verify(C):
    w,num,den,S,V=C['w'],C['num'],C['den'],C['scale'],C['V']; p=len(w); k=len(V)
    assert all(type(t) is int for t in (num,den,S)) and num>den>0 and S>0 and set(w)=={str(a) for a in range(k)}
    sup=[[r for r in range(p) if w[r]==str(a)] for a in range(k)]
    D=num**p-den**p; q=[None]+[den**d*num**(p-d) for d in range(1,p+1)]
    for a in range(k):
        assert all(len(z)==len(sup[a]) and all(type(t) is int and t>=0 for t in z) for z in V[a])
        assert any(all(t>0 for t in z) for z in V[a])
    need={(a,i,b) for a in range(k) for i in range(len(V[a])) for b in range(k)}
    for a,i,b,c in C['comb']:
        need.discard((a,i,b)); assert all(type(t) is int and t>=0 and 0<=j<len(V[b]) for j,t in c) and sum(t for _,t in c)<=S
        for rr,r in enumerate(sup[b]):
            lhs=0
            for ss,s in enumerate(sup[a]):
                d=(r-s)%p
                if d==0:d=p
                lhs+=q[d]*V[a][i][ss]
            assert lhs*S<=D*sum(t*V[b][j][rr] for j,t in c),(a,i,b,r)
    assert not need; return sum(map(len,V)),len(C['comb'])
if __name__=="__main__":
    for f in sys.argv[1:]:
        C=json.load(open(f)); r=verify(C); print(f,'w=%s'%C['w'],'mu <= %d/%d'%(C['num'],C['den']),'vertices %d, sets of inequalities %d OK'%r)
