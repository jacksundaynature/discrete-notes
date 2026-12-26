"""n_0(d) for ERR:IC as the least admissible n > N(d), N(d) = largest admissible n with F(d,n) <= 2d; compared with the closed form
of the corollary for 24 <= d < 5000.  Prints some values."""
def F(d,n):
    q=5*d+3;s=-(-15*n//q);return s+1 if q*s-15*n in (1,3) else s
def least(d):                       # F is nondecreasing: go down from a number with F > 2d
    n=2*d*(5*d+3)//15+5
    while n*d%2 or F(d,n)>2*d:n-=1
    n+=1
    while n*d%2:n+=1
    return n
def closed(d):
    k,r=divmod(2*d*(5*d+3),15)
    if d%2==0:return k if r in (1,3) else k+1
    return k+1 if k%2 else k+2
bad=[d for d in range(24,5000) if least(d)!=closed(d)]
print('closed form agrees for 24 <= d < 5000:',not bad)
print('values',' '.join(f'{d}:{closed(d)}' for d in (24,59,120,121,126,200,1000)))
raise SystemExit(1 if bad else 0)
