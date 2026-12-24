"""Recheck new Lemmas 5/6 from local mex, using independent REQ-522 state definitions."""
import json
from local_mex_base import local,typed
pairs=periods=starts=0
for m in range(2,25):
    k=2*m;K=k+1
    states=[('O',i) for i in range(1,m)]+[('S',i,u) for i in range(1,m+1) for u in range(m-i+1)]
    for X in states:
        for eps in (-1,1):
            a,b=local(m,X,eps)
            if X[0]=='O':
                want=K if eps==1 else None
                period=2*K+2*(X[1]-1) if not (X[1]==1 and eps==1) else None
                check=X[1]==1 or X[1]==2 and eps==1
            else:
                _,i,u=X;gamma=m-i-u
                want=(1 if eps==-1 else None) if gamma==0 else ((k+3 if m==2 and X==('S',1,0) else (u+1)*(k-1)) if gamma==1 else 2*k-1+u*(k-1))
                period=(k+2 if eps==1 else None) if i==m else 2*k+1
                check=i==m or i==m-1 and eps==-1
            assert a==want,(m,X,eps,a,want)
            pairs+=1
            if check:
                assert b==period,(m,X,eps,b,period)
                periods+=1
    for P,want in ((k-3,2*k-1),(2,2)):
        H=5*K;out={y:typed(m,P,y) for y in range(-2*K,0)}
        for y in range(H):
            seen={out[y-1],out[y-k],typed(m,k,y)}
            out[y]=next(z for z in range(4) if z not in seen)
        got=max((y for y in range(H) if out[y]!=out[y-K]),default=None)
        assert got==want,(m,P,got,want)
        starts+=1
print(json.dumps(dict(m_min=2,m_max=24,lemma5_12_pairs=pairs,lemma5_3_pairs=periods,lemma6_pairs=starts,disagreements=0),indent=2))
