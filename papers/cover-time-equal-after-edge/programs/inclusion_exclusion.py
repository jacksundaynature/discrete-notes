# Second exact program, sharing no code with visited_sets.py.
# max-min identity: E_s(cover) = sum over nonempty A of (-1)^(|A|+1) E_s(hitting time of A).
from fractions import Fraction as F
def hit(n,nb,A):              # E_x tau_A for all x: eliminate the vertices outside A one at a time
    out=[v for v in range(n) if v not in A]
    c={v:{w:F(1) for w in nb[v]} for v in out}; t={v:F(len(nb[v])) for v in out}; d={v:F(len(nb[v])) for v in out}
    order=sorted(out,key=lambda v:len(nb[v])); done=[]
    for v in order:           # h(v) = (t[v] + sum c h)/d
        for w in [w for w in c[v] if w in c and w not in done]:
            f=c[w].pop(v)/d[v]; t[w]+=f*t[v]
            for x,k in c[v].items():
                if x==w: d[w]-=f*k
                else: c[w][x]=c[w].get(x,F(0))+f*k
        done.append(v)
    h=[F(0)]*n
    for v in reversed(order): h[v]=(t[v]+sum(k*h[x] for x,k in c[v].items()))/d[v]
    return h
def cover(n,E):
    nb=[set() for _ in range(n)]
    for a,b in E: nb[a].add(b); nb[b].add(a)
    tot=[F(0)]*n
    for m in range(1,1<<n):
        A={v for v in range(n) if m>>v&1}; h=hit(n,nb,A); s=1 if len(A)%2 else -1
        for x in range(n): tot[x]+=s*h[x]
    return tot
if __name__=='__main__':
    k13=[(0,1),(0,2),(0,3)]
    assert cover(4,k13)==[10,9,9,9] and cover(4,k13+[(1,2)])==[F(142,15),F(148,15),F(148,15),F(17,3)]
    print('values printed in the source for the star K_{1,3} and one chord: reproduced')
    P=[(i,i+1) for i in range(14)]
    a=cover(15,P); b=cover(15,P+[(6,8)]); print('P15        ',*a); print('P15+{6,8}  ',*b)
    assert a[7]==b[7]==245==max(a)==max(b)
    S=[(0,1),(0,2),(0,3),(1,4),(2,5),(3,6),(4,7),(5,8),(7,9),(8,10),(9,11)]
    a=cover(12,S); b=cover(12,S+[(0,4)]); print('spider (5,4,2)       ',*a); print('spider (5,4,2)+{0,4} ',*b)
    assert a[11]==b[11]==F(347,3); assert max(a)!=max(b)
    c=cover(13,P[:12]+[]); d=cover(13,P[:12]+[(5,7)]); assert c[6]==180 and d[6]==F(539,3); print('control P13+{5,7}: 180 against 539/3')
    print('ALL OK')
