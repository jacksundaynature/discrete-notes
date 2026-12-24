"""f(kind,d,n): predicted minimum = ceiling of the bound, plus 1 if the slack at the ceiling cannot be written as in the identities"""
P={'RED':lambda d:(4,2*d+1),'DET':lambda d:(18,6*d+7),'ERR':lambda d:(15,5*d+3)}
def slack(k,d,n,s):p,q=P[k](d);return q*s-p*n
def f(k,d,n):
    p,q=P[k](d);s=-(-p*n//q);t=slack(k,d,n,s)
    bad={'RED':d%2==1 and (t==1 or (d==3 and t==3)),'DET':t==1,'ERR':t in(1,3)}[k]
    return s+bad
