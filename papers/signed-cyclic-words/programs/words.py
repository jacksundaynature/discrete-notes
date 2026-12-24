"""common functions: signs, the rule (1), distributions."""
def sg(x): return (x>0)-(x<0)
def run(u):
    "applies the rule until all entries are +-1. returns the final signs of the tokens 0..l-1 and the time"
    l=len(u); t=0
    while max(map(abs,u))>1: u=[u[n]+sg(u[(n+1)%l])-sg(u[n]) for n in range(l)]; t+=1
    return tuple(u[(n-t)%l] for n in range(l)),t
def comps(J,k):
    if k==0:
        if J==0: yield ()
        return
    for x in range(J+1):
        for y in comps(J-x,k-1): yield (x,)+y
