"""Theorem 1 of AMR-2026-094 (counting bound)."""
def excluded(k,d,s,e):
    if k=='ERR':r=d+1-(s-1)//2;return r>0 and 4*e<(5*r-8)*s
    r=d+1-s//2;return r>0 and 4*(e-s+6*(s//2))<6*r*s
