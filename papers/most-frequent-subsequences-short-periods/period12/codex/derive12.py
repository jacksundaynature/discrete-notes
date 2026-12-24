"""Independently derive polynomial spectral data from the transfer definition."""
import sympy as S
import json
from pathlib import Path
T=S.Symbol('t')
w='000100111011'
p=len(w)
H=[S.Matrix([[T**int(r<=s) if w[r]==a else 0 for s in range(p)] for r in range(p)]) for a in '01']
runs=[[3],[6,7,8],[10,11]]
D=S.zeros(p,3)
for j,run in enumerate(runs):
 for r in run:D[r,j]=1
out=[]
characteristics=[]
for word in ['00011','00111']:
 P=S.eye(p)
 for a in word:P=H[int(a)]*P
 P=P.applyfunc(S.expand)
 trailing=len(word)-len(word.rstrip('1'))
 prefix=S.eye(p)
 for a in word[:len(word)-trailing+1]:prefix=H[int(a)]*prefix
 Pr=prefix.extract([g[0] for g in runs],range(p))
 B=H[1]**(trailing-1)*D
 assert P == (B*Pr).applyfunc(S.expand)
 Q=(Pr*B).applyfunc(S.expand)
 K=(1-T)**5*S.eye(3)-Q
 spectral=S.Poly(S.expand(((1-T)**5*S.Symbol('z')*S.eye(3)-Q).det()),S.Symbol('z'))
 characteristics.append(spectral)
 f=S.Poly(S.expand(K.det()),T)
 print(word,'det=',S.factor(f.as_expr()),flush=True)
 adj=K.adjugate().applyfunc(S.expand)
 z=adj[:,0]
 h=adj[0,:]
 # P=D*Pr; h K=0 implies full left eigenvector h*Pr/(1-t)^5.
 y=B*z
 l=h*Pr
 def coeff(x):return [int(c) for c in reversed(S.Poly(S.expand(x),T).all_coeffs())]
 out.append({'word':word,'det':coeff(f.as_expr()),'right':[coeff(x) for x in y], 'left':[coeff(x) for x in l]})
assert characteristics[0]==characteristics[1]
print('Both complete reduced characteristic polynomials agree exactly.',flush=True)
Path('spectral_polynomials.json').write_text(json.dumps(out))
