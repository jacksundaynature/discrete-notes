"""Reads the logs in out/ and prints n0(d)=L(d) for the new degrees.  Exit status 1 unless every expected degree has exactly
one log row, and each row agrees with values recomputed here: N(d), the slack-0 period (n1,s1) and the number of admissible n
in (N, N+n1] (window rows), or the last n with F<2d+C and the number of admissible n in (N, that n] (gap rows), and 'missing []'.
The expected ranges are fixed here, not read from the logs:
DET:IC window 57..77, gap 78..110 (C=21); ERR:IC window 59..71, gap 72..120 (C=19).  (AMR-2026-094 covers d<=56 and d<=58.)"""
import re,sys
from math import gcd
from lower import N,F
from exc_count import excluded
EXP={'DET':(57,78,110,21),'ERR':(59,72,120,19)}
def L(k,d):
    n=N(k,d)+1
    while n*d%2:n+=1
    return n
def win_expect(k,d):
    p,q=(15,5*d+3) if k=='ERR' else (18,6*d+7);g=gcd(p,q);P,Q=p//g,q//g;n0=N(k,d);j=1
    while j*Q<=n0 or j*Q*d%2:j+=1
    return n0,(j*Q,j*P),sum(1 for n in range(n0+1,n0+j*Q+1) if n*d%2==0)
def gap_expect(k,d,C):
    n0=N(k,d);n=n0+1;c=0
    while F(k,d,n)[0]<2*d+C:
        c+=(n*d%2==0);n+=1
    return n0,n-1,c
def rows(path,pat):
    R={}
    try:
        for l in open(path):
            m=re.match(pat,l)
            if m:R.setdefault(int(m[1]),[]).append(m)
    except FileNotFoundError:pass
    return R
o=sys.argv[1];f=0
for k,(w0,g0,top,C) in EXP.items():
    W=rows(o+'/win_%s.txt'%k,r'%s (\d+) N (\d+) slack-0 graph \((\d+), (\d+)\) systems (\d+) missing (\[.*\])'%k)
    G={}
    for fn in ('gap_%s.txt'%k,'gap_%s2.txt'%k):
        for d,v in rows(o+'/'+fn,r'%s d (\d+) N (\d+) n with F<2d\+(\d+) up to (\d+) systems (\d+) missing (\[.*\])'%k).items():G.setdefault(d,[]).extend(v)
    bad=[]
    if set(W)!=set(range(w0,g0)):bad.append(('window degrees',sorted(set(W)^set(range(w0,g0)))))
    if set(G)!=set(range(g0,top+1)):bad.append(('gap degrees',sorted(set(G)^set(range(g0,top+1)))))
    for d,v in W.items():
        if len(v)!=1:bad.append(('duplicate window row',d));continue
        m=v[0];n0,(n1,s1),c=win_expect(k,d)
        if (int(m[2]),int(m[3]),int(m[4]),int(m[5]),m[6])!=(n0,n1,s1,c,'[]'):bad.append(('window row',d))
    for d,v in G.items():
        if len(v)!=1:bad.append(('duplicate gap row',d));continue
        m=v[0];n0,e,c=gap_expect(k,d,C)
        if (int(m[2]),int(m[3]),int(m[4]),int(m[5]),m[6])!=(n0,C,e,c,'[]'):bad.append(('gap row',d))
    # Theorem 1 of AMR-2026-094 excludes n=N(d) for all these d
    bad+=[('N(d) not excluded',d) for d in range(w0,top+1) if not excluded(k,d,*F(k,d,N(k,d)))]
    ok=not bad
    print(k,'n0(d)=L(d) for',w0,'<= d <=',top,ok,'' if ok else bad)
    print(k,[(d,L(k,d)) for d in range(w0,top+1)]);f|=not ok
sys.exit(f)
