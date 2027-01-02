"""Examples and a test of the sign rules. Builds det-extremal graphs from pieces, tests |det| = per, and colours them directly.
usage: examples.py pieces.txt ..."""
import sys, random
H=[(i,7+(i+d)%7) for i in range(7) for d in (0,1,3)]
def detper(black,white,edges):
    """|det| and per by a sweep over the rows; the signed and unsigned numbers of perfect matchings (exact integers)"""
    nb={b:[] for b in black}
    for b,w in edges: nb[b].append(w)
    left={w:3 for w in white}; cur={():(1,1)}; done=set(); order=[]; openw=set()
    rest=set(black)
    while rest:
        b=min(rest,key=lambda b:(sum(w not in openw for w in nb[b]),b)); rest.discard(b); order.append(b); openw|=set(nb[b])
    col={w:i for i,w in enumerate(white)}
    for b in order:
        nx={}
        for used,(d,p) in cur.items():
            for w in nb[b]:
                c=col[w]
                if c in used: continue
                inv=sum(x>c for x in used)+0
                # columns already finished (used in every state) still count in the inversions; keep them as a number per state
                t=tuple(sorted(used+(c,))); a=nx.get(t,(0,0)); nx[t]=(a[0]+(-d if inv&1 else d),a[1]+p)
        for w in nb[b]: left[w]-=1
        # a white vertex without remaining rows must be used
        need=[col[w] for w in nb[b] if left[w]==0]
        cur={t:v for t,v in nx.items() if all(c in t for c in need)}
    (d,p),=cur.values(); return abs(d),p
def colour(nv,edges,rng,tries=200):
    nb=[[] for _ in range(nv)]
    for a,b in edges: nb[a].append(b);nb[b].append(a)
    sys.setrecursionlimit(10000)
    for _ in range(tries):
        c=[None]*nv; steps=[0]
        s0=rng.randrange(nv); seq=[s0]; s={s0}; score=[0]*nv
        while len(seq)<nv:
            v=max((x for x in range(nv) if x not in s),key=lambda x:(4*sum(y in s for y in nb[x])+sum(z in s for y in nb[x] for z in nb[y])))
            seq.append(v); s.add(v)
        def sat(v):
            k=[c[w] for w in nb[v]]
            return None in k or len(set(k))==2
        def go(i):
            if i==nv: return True
            steps[0]+=1
            if steps[0]>200000: return False
            v=seq[i]
            for x in rng.sample(range(3),3):
                if any(c[w]==x for w in nb[v]): continue
                c[v]=x
                if all(sat(w) for w in nb[v]) and sat(v) and go(i+1): return True
                c[v]=None
            return False
        if go(0):
            assert all(c[a]!=c[b] for a,b in edges) and all(len({c[w] for w in nb[v]})==2 for v in range(nv))
            return c
        if steps[0]<=200000: return None   # search completed: no colouring
    return 'unknown'
class Build:
    def __init__(s): s.n=0; s.e=[]; s.black=[]; s.white=[]
    def vertex(s,black):
        (s.black if black else s.white).append(s.n); s.n+=1; return s.n-1
    def piece(s,n,edges,minus,marker,depth,rng,lib,p3):
        """puts a piece in; returns the ends (black, white) of its marker. Every minus edge is replaced by a shore of sign +, a plus edge sometimes by a shore of sign -"""
        v=[s.vertex(i<n) for i in range(2*n)]
        for i,(a,b) in enumerate(edges):
            if i==marker: continue
            if i in minus: s.shore(v[a],v[b],+1,depth-1,rng,lib,p3)
            elif rng.random()<p3 and depth>0: s.shore(v[a],v[b],-1,depth-1,rng,lib,p3)
            else: s.e.append((v[a],v[b]))
        return (v[edges[marker][0]],v[edges[marker][1]]) if marker is not None else None
    def shore(s,xo,yo,sign,depth,rng,lib,p3):
        """a shore with the given sign between the black vertex xo and the white vertex yo"""
        if sign>0:
            k=rng.random()
            if depth<=0 or k<.5: x,y=s.piece(7,H,set(),rng.randrange(21),0,rng,lib,0)
            elif k<.75:
                x=s.vertex(True);y=s.vertex(False); s.e.append((x,y)); s.shore(x,y,-1,depth-1,rng,lib,p3)
            else:
                n,E,N=rng.choice(lib); m=rng.choice([i for i in range(3*n) if i not in N]); x,y=s.piece(n,E,N,m,depth,rng,lib,p3)
        else:
            if rng.random()<.6 or depth<=0:
                x=s.vertex(True);y=s.vertex(False); s.shore(x,y,+1,depth-1,rng,lib,p3); s.shore(x,y,+1,depth-1,rng,lib,p3)
            else:
                n,E,N=rng.choice(lib); m=rng.choice(sorted(N)); x,y=s.piece(n,E,N,m,depth,rng,lib,p3)
        s.e.append((xo,y)); s.e.append((x,yo))
def main():
    rng=random.Random(5); lib=[]; 
    for path in sys.argv[1:]:
        for line in open(path):
            z=list(map(int,line.split()));n=z[0];E=[(i,n+z[1+3*i+j]) for i in range(n) for j in range(3)];w=z[-1]; N0={i for i in range(3*n) if w>>i&1}
            star=[{i for i,e in enumerate(E) if x in e} for x in range(2*n)]
            N=set(N0); ch=True
            while ch:   # reduce by vertex and edge cuts
                ch=False
                for C in star+[star[a]^star[b] for a,b in E]:
                    if len(N^C)<len(N): N^=C; ch=True
            if N: lib.append((n,E,N)); print(f"piece with {2*n} vertices, a signing with {len(N)} minus edges")
    # the smallest example with a planar piece: the cube with three edges replaced
    cube=next(t for t in lib if t[0]==4); B=Build(); B.piece(4,cube[1],cube[2],None,0,rng,lib,0)
    d,p=detper(B.black,B.white,B.e); c=colour(B.n,B.e,rng)
    print("cube example:",B.n,"vertices, |det|",d,"per",p); print(" edges"," ".join(f"{a}-{b}" for a,b in B.e)); print(" colouring","".join(map(str,c)))
    small=[t for t in lib if t[0]<=8]; cnt=0; sizes=[]
    while cnt<40:
        B=Build(); n,E,N=rng.choice(small); B.piece(n,E,N,None,2,rng,small,.08)
        if B.n>130: continue
        assert len(set(B.e))==len(B.e)==3*B.n//2
        d,p=detper(B.black,B.white,B.e); assert d==p>0
        c=colour(B.n,B.e,rng); assert c not in (None,'unknown'); cnt+=1; sizes.append(B.n)
    print("random graphs built from pieces:",cnt,"all with |det| = per and coloured; numbers of vertices",sorted(sizes))
main()
