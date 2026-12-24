"""Finite certificates by Lemmas 6 and 7 of the paper.
A position is a pair (coefficient of q, constant). The cuts of the intervals are the segment endpoints shifted by 0, a, b, c=(h,r)."""
from bisect import bisect_right
class Bad(Exception): pass
def mex(s):
    v=0
    while v in s: v+=1
    return v
def direct(S,N):
    g=[]
    for n in range(N):
        g.append(mex({g[n-d] for d in S if d<=n}))
    return g
def expand(parts,q): return ''.join(w*(x*q+y) for w,x,y in parts)
def cert(a,b,r,qmin,U,V,symonly=False,extra_direct=4):
    h=a+b
    seg=[];s=k=0
    for w,x,y in U+V+V:
        if x==0:
            if y<0: raise Bad('neg literal')
            for ch in w*y: seg.append(((s,k),(s,k+1),ch)); k+=1
        else:
            if h%len(w) or (len(w)*x)%h: raise Bad('len/slope')
            lo=(s,k); s+=len(w)*x; k+=len(w)*y
            if x*qmin+y<0: raise Bad('neg')
            seg.append((lo,(s,k),w))
    tot=(s,k)
    ends=set()
    for lo,hi,w in seg: ends.add(lo); ends.add(hi)
    pts=set()
    for e in ends:
        for d in ((0,0),(0,a),(0,b),(h,r)): pts.add((e[0]+d[0],e[1]+d[1]))
    # Q: the least q at which points with different slopes are at least h apart (uses the largest and least constant for each slope)
    grp={}
    for A,K in pts:
        lo_,hi_=grp.get(A,(K,K)); grp[A]=(min(lo_,K),max(hi_,K))
    sl=sorted(grp); Q=qmin
    for i,A in enumerate(sl):
        for C in sl[i+1:]:
            need=grp[A][1]-grp[C][0]+h   # (C-A)q >= maxK_A - minK_C + h
            Q=max(Q,-((-need)//(C-A)))
    order=sorted(p for p in pts if (0,0)<=p<=tot)
    starts=[lo for lo,hi,w in seg]
    def letter(pos):
        i=bisect_right(starts,pos)-1
        if i<0: raise Bad('before start')
        lo,hi,w=seg[i]
        if not (lo<=pos<hi): raise Bad('gap')
        return int(w[((pos[1]-lo[1])+(pos[0]-lo[0])*Q)%len(w)])
    tests=0
    for lo,hi in zip(order,order[1:]):
        wid=h if lo[0]<hi[0] else min(h,hi[1]-lo[1])
        for off in range(wid):
            t=(lo[0],lo[1]+off); vals=set()
            for d in ((0,a),(0,b),(h,r)):
                u=(t[0]-d[0],t[1]-d[1])
                if u>=(0,0): vals.add(letter(u))
            if mex(vals)!=letter(t): raise Bad(f'mex at {t}')
            tests+=1
    if symonly: return Q,len(order)-1,tests
    if sum(len(w)*x for w,x,y in V)<h: raise Bad('P slope')
    for q in range(qmin,Q+extra_direct):
        c=h*q+r; w=expand(U+V+V,q); lv=len(expand(V,q))
        if lv<c or c<=b: raise Bad('P<c')
        if ''.join(map(str,direct((a,b,c),len(w))))!=w: raise Bad(f'direct q={q}')
    return Q,len(order)-1,tests
