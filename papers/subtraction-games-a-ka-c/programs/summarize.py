# normalizes the table for each k (on a line s=la*a+mu, s is substituted) and decides the type of the period symbolically
import json,sys
from fractions import Fraction as Fr
from famcheck_lib import parse_region
def norm(F,l1,m1,l2,m2):
    B,C,D=map(Fr,F)
    if l1==l2 and m1==m2: return (B+C*l1, Fr(0), D+C*m1)   # coefficient of a, coefficient of s, constant
    return (B,C,D)
def show(x):
    B,C,D=x; t=[]
    for co,v in ((B,'a'),(C,'s'),(D,'')):
        if co: t.append(f"{'+' if co>0 else '-'}{abs(co) if (abs(co)!=1 or not v) else ''}{v}")
    s=''.join(t) or '+0'; return s[1:] if s[0]=='+' else s
k=int(sys.argv[1]); h=k+1
types={};tot=0;rows=[]
for line in open(f'fam_k{k}.jsonl'):
    d=json.loads(line)
    if d['status']!='PROVED': continue
    for P in d['parts']:
        a0,ah,l1,m1,l2,m2=parse_region(P['region']); tot+=P['checks']
        al,G=P['l']; G=norm(G,l1,m1,l2,m2)
        if P['p'][0]=='const':
            pc=norm(P['p'][1],l1,m1,l2,m2)
            if pc[1]==0 and pc[2]==0 and (h/pc[0]).denominator==1: ty=f'const h/{h/pc[0]}'
            else: ty=f'const ?{pc}'
            ps=show(pc)
        else:
            pc=norm(P['p'][2],l1,m1,l2,m2)
            ty={(1,0,0):'c+a',(k,0,0):'c+b'}.get(tuple(pc),f'? c+{pc}')
            ps='c+'+show(pc)
        types[ty]=types.get(ty,0)+1
        reg = f"s={show((l1,0,m1))}" if (l1==l2 and m1==m2) else f"{show((l1,0,m1))}≤s≤{show((l2,0,m2))}"
        rows.append((d['j'],l1,m1,l2, f"| {d['j']} | {reg} | {a0} | {P['qmin']} | {al}c+{show(G)} | {ps} |"))
print(f"k={k}: parts {len(rows)}, checks {tot}, types {types}")
if len(sys.argv)>2:
    print("| j | range of s | a≥ | q≥ | ℓ | p |\n|---|---|---|---|---|---|")
    for r in sorted(rows): print(r[4])
