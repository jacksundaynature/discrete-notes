from math import comb
def W(s,m,up=True):
    t=0
    for k in (range(1,s+1) if up else range(s,0,-1)):
        c=min(m,comb(s,k));t+=k*c;m-=c
        if not m:return t
    return None
def pred(kind,d,n):
    for s in range(1,n+1):
        if kind=='ID':
            a=W(s,n)
            if a is not None and a<=(d+1)*s<=W(s,n,False):return s
        else:
            m=n-s
            if m==0:return s
            a=W(s,m)
            if a is not None and any(a<=d*s-2*e<=W(s,m,False) for e in range(comb(s,2)+1)):return s
