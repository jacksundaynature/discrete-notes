"""standalone check of a certificate (plain Python integers, own definition of the grids and of the code; no import from this project).
Window: cells (x,y,c), 0<=x<w, 0<=y<h, c<q; bit number (y*w+x)*q+c.  A pattern is valid if no condition whose vertices all lie in the window is violated.
Tables: gx is indexed by the pattern on the window of width w-1, gy by the pattern on the window of height h-1, bits in the same reading order.
usage: check_cert.py FILE [control]"""
import sys,json
from fractions import Fraction
C=json.load(open(sys.argv[1]));G,w,h,D,L=C['grid'],C['w'],C['h'],C['D'],C['L'];gx={int(k):v for k,v in C['gx'].items()};gy={int(k):v for k,v in C['gy'].items()}
if len(sys.argv)>2:k=max(gx,key=lambda t:abs(gx[t]));gx[k]=-gx[k]       # control: one entry changed
q=2 if G=='HEX' else 1
def nb(x,y,c):
    if G=='HEX':return {(x,y,0),(x,y,1)}|({(x-1,y,1),(x,y-1,1)} if c==0 else {(x+1,y,0),(x,y+1,0)})
    S={'SQR':[(1,0),(0,1)],'TRI':[(1,0),(0,1),(1,-1)],'KNG':[(1,0),(0,1),(1,-1),(1,1)]}[G]
    return {(x,y,c)}|{(x+s*a,y+s*b,c) for a,b in S for s in (1,-1)}
bit=lambda v:1<<((v[1]*w+v[0])*q+v[2]);inw=lambda v:0<=v[0]<w and 0<=v[1]<h
R=[(x,y,c) for x in range(-3,w+3) for y in range(-3,h+3) for c in range(q)];conds=[]
for i,u in enumerate(R):
    N=nb(*u)
    if all(map(inw,N)):conds.append((sum(map(bit,N)),0))
    for v in R[i+1:]:
        M=nb(*v)
        if N&M and all(map(inw,N^M)):conds.append((sum(map(bit,N-M)),sum(map(bit,M-N))))
n=w*h*q;by=[[] for _ in range(n)]
for a,b in conds:by[(a|b).bit_length()-1].append((a,b))
two=lambda t:t&(t-1)!=0
cols=[(((y*w+x)*q+c),((y*(w-1)+x)*q+c) if x<w-1 else None,((y*(w-1)+x-1)*q+c) if x>0 else None) for y in range(h) for x in range(w) for c in range(q)]
low=(1<<((h-1)*w*q))-1;cnt=0;mn=None
stack=[(0,0,0,0)]
while stack:
    i,p,l,r=stack.pop()
    if i==n:
        cnt+=1;val=D*bin(p).count('1')+gx.get(l,0)-gx.get(r,0)+gy.get(p&low,0)-gy.get(p>>(w*q),0)
        if mn is None or val<mn:mn=val
        continue
    for e in (0,1):
        pp=p|e<<i
        if all(two(pp&a) or two(pp&b) for a,b in by[i]):
            ll=l|(e<<cols[i][1]) if cols[i][1] is not None else l;rr=r|(e<<cols[i][2]) if cols[i][2] is not None else r;stack.append((i+1,pp,ll,rr))
ok=mn>=L;print(G,f'{w}x{h}','conditions',len(conds),'valid patterns',cnt,'minimum',mn,'claimed',L,'bound',Fraction(L,D*n),float(Fraction(L,D*n)),'OK' if ok else 'FAILED');sys.exit(0 if ok else 1)
