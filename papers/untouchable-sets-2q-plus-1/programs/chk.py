"""Independent check of explicit point sets (file: one line per set, 'q x,y,z x,y,z ...', q prime).
Reports: size, distinctness, the number of lines meeting the set in exactly one point (must be 0), the intersection
distribution, and a control: for every point P of S, S minus P has a tangent line (through P)."""
import sys
from collections import Counter
for line in open(sys.argv[1]):
    w=line.split();q=int(w[0]);S=[tuple(int(t)%q for t in x.split(',')) for x in w[1:]]
    def nm(p):
        for a in p:
            if a:i=pow(a,q-2,q);return tuple(b*i%q for b in p)
    S=[nm(p) for p in S];Sset=set(S)
    lines=[(0,0,1)]+[(0,1,a) for a in range(q)]+[(1,a,b) for a in range(q) for b in range(q)]
    meet={l:[p for p in S if (p[0]*l[0]+p[1]*l[1]+p[2]*l[2])%q==0] for l in lines}
    dist=Counter(len(v) for v in meet.values())
    ctrl=all(any(len(v)==2 and P in v for v in meet.values()) for P in S)
    print(f"q={q} size={len(S)} (2q+1={2*q+1}) distinct={len(Sset)==len(S)} tangent_lines={dist.get(1,0)} distribution={sorted(dist.items())} control_every_point_removal_creates_tangent={ctrl}")
