"""Second, separately written checker. It reads a table (affine windows on a cone given by extreme rays) and tests, with no
region changes at all, the hypotheses of the clean-break theorem on every ray. A form f is >=0 on the cone iff it is >=0 on the rays.
Lower bounds for sums use a different device from prove.py: a layered closure in which a sum of at most m window minima is kept,
stopped when a layer adds nothing.  Usage: check2.py file.jsonl ; exit code 0 iff every record passes."""
import sys,json,itertools
from collections import defaultdict
class Bad(Exception): pass
def check(rec,dy=0,dx=0):
    rays=[tuple(r) for r in rec['rays']]
    ev=lambda f:tuple(f[0]*r[0]+f[1]*r[1]+f[2]*r[2] for r in rays)     # values on rays; order = coordinatewise
    one=ev((0,0,1)); le=lambda a,b,c=0:all(u+c*o<=v for u,v,o in zip(a,b,one))
    plus=lambda a,b,c=0:tuple(u+v+c*o for u,v,o in zip(a,b,one))
    x=ev((1,0,dx)); y=ev((3,-1,dy)); s=rec['s']; p=rec['p']; parity=lambda f:(f[1]+f[2])%2
    if s&(s-1) or s<2: raise Bad('s')
    if not le(ev((0,0,4)),ev((1,0,0))): raise Bad('x<4')
    if not le(plus(ev((1,0,0)),ev((1,0,0)),1),ev((3,-1,0))): raise Bad('y<2x+1')
    win=[(v,q,tuple(l),tuple(h)) for (v,q),l,h in rec['windows']]
    # partition: chain of windows of each parity from q to the end of [0,p)
    for q in (0,1):
        nxt=(0,0,q); rest={w[2]:w for w in win if w[1]==q}
        while nxt in rest:
            w=rest.pop(nxt)
            if parity(w[2])!=q or parity(w[3])!=q or not le(ev(w[2]),ev(w[3])) or not 0<=w[0]<s: raise Bad('window')
            nxt=(w[3][0],w[3][1],w[3][2]+2)
        off=0 if parity(p)==q else 1
        if rest or nxt!=(p[0],p[1],p[2]+off): raise Bad('partition')
    wv=[(v,q,ev(l),ev(h)) for v,q,l,h in win]
    # sums: minimal elements of layers
    atoms=[]
    for v,q,l,h in sorted(wv,key=lambda w:sum(w[2])):
        if (v,q)!=(0,0) and not any(a[0]==v and a[1]==q and le(a[2],l) for a in atoms): atoms.append((v,q,l))
    zero=tuple(0 for _ in rays); best=defaultdict(list); best[0,0]=[(zero,0)]; layer=[(0,0,zero)]; m=0
    while layer:
        m+=1; new=[]
        if m>12: raise Bad('closure')
        for u,a,f in layer:
            for v,b,l in atoms:
                g=plus(f,l);k=(u^v,a^b)
                if any(le(t,g) for t,_ in best[k]): continue
                best[k]=[(t,c) for t,c in best[k] if not le(g,t)]+[(g,m)]; new.append((k[0],k[1],g))
        layer=[n for n in new if any(t==n[2] for t,_ in best[n[0],n[1]])]
    # by-parity 1-cut intervals
    one_cut=defaultdict(list)
    for (v,q,l,h),(w,r,l2,h2) in itertools.combinations_with_replacement(wv,2): one_cut[v^w,(q+r+1)%2].append((plus(l,l2,1),plus(h,h2,1)))
    for v,q,l,h in wv:
        for a,b in one_cut[v,q]:
            if not (le(b,l,1) or le(h,a,1)): raise Bad(f'1-cut hits {v}')
        for f,_ in best[v,q]:
            if not le(h,plus(f,x),1): raise Bad(f'even cut hits {v}')
        for f,_ in best[v,1-q]:
            if not le(h,plus(f,y),1): raise Bad(f'odd cut hits {v}')
    def dead_from(v,q):      # forms t such that every e>=t of parity q has an option (cut x or y, equal pair allowed) of value v
        r=[plus(f,x) for f,c in best[v,q] if le(ev((0,0,c+1)),x)]
        return r+[plus(f,y) for f,c in best[v,1-q] if le(ev((0,0,c+1)),y)]
    def covered(v,q,l,h):
        cur=l; D=dead_from(v,q)
        for _ in range(4*len(win)):
            if any(le(t,cur) for t in D) or (h is not None and le(h,cur,1)): return True
            c=[b for a,b in one_cut[v,q] if le(a,cur) and le(cur,b)]
            if h is not None and any(le(h,b) for b in c): return True
            if not c: return False
            top=max(c,key=lambda b:tuple(b)); top=next((b for b in c if all(le(z,b) for z in c)),top)
            cur=plus(top,ev((0,0,2)))
        return False
    for w,q,l,h in wv:
        for v in range(w):
            if not covered(v,q,l,h): raise Bad(f'value {v} missing below {w}')
    for q in (0,1):
        for v in range(s):
            if not covered(v,q,ev((p[0],p[1],p[2]+(0 if parity(p)==q else 1))),None): raise Bad(f'{v} alive after p')
if __name__=='__main__':
    n=bad=0
    for line in open(sys.argv[1]):
        r=json.loads(line);n+=1
        try: check(r)
        except Bad as e: bad+=1;print('REJECT',r.get('sector'),r['kind'],r['sample'],e)
    print('records',n,'rejected',bad);sys.exit(bad>0)
