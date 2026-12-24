# Exact counts behind the table of Section 5.4, and the relative deficits (s*-a_r)/s*. Observation only; no proof uses this.
# For m = 60, 120, 200 and W = w^m it counts the occurrences of 0 v0^r1 v1^(R-r1) 11010 for ALL R and for r1 in {2,3,4,5,6,floor(R/2)}. Standard library only.
from decimal import Decimal as D, getcontext
w='0010110110110100'; v0,v1='1011000','1101000'; TAIL='11010'
def append(f,W,a):                     # f[n]: occurrences of a word ending at position n -> the same for the word followed by a
    out=[0]*len(f); s=0
    for n,c in enumerate(W):
        if c==a: out[n]=s
        s+=f[n]
    return out
def prepend(g,W,a):                    # g[n]: occurrences of a word in the positions > n -> the same for a followed by the word
    out=[0]*len(g); s=0
    for n in range(len(W)-1,-1,-1):
        out[n]=s
        if W[n]==a: s+=g[n]
    return out
dot=lambda f,g:sum(a*b for a,b in zip(f,g) if a and b)
def word(f,W,u):
    for a in u: f=append(f,W,a)
    return f
def before(g,W,u):
    for a in reversed(u): g=prepend(g,W,a)
    return g
def direct(W,u):                       # textbook dynamic programme, used as a check
    c=[1]+[0]*len(u)
    for a in W:
        for i in range(len(u),0,-1):
            if u[i-1]==a: c[i]+=c[i-1]
    return c[-1]
def table(m):
    W=w*m; first=[int(c=='0') for c in W]; P=[first]
    for r in range(6): P.append(word(P[-1],W,v0))
    g=before([1]*len(W),W,TAIL); best=[]; half=first; k=0     # g belongs to v1^k TAIL; half to 0 v0^h with h=floor(k/2), h+1/2...
    G=[g]; h=0
    while any(g):
        for r in range(2,7): best.append((dot(P[r],g),r+k,r))
        g=before(g,W,v1); k+=1; G.append(g)                   # r1=floor(R/2)=h needs v1^h and v1^(h+1)
        best.append((dot(half,G[0]),2*h,h)); best.append((dot(half,G[1]),2*h+1,h)); G.pop(0); half=word(half,W,v0); h+=1
    best.sort(reverse=True); return W,best
def deficits(n,dig=60):
    getcontext().prec=dig; p=16
    def mats(x):
        q=1-x**p; return [[[x**((r-s)%p or p)/q if w[r]==a else D(0) for s in range(p)] for r in range(p)] for a in '01']
    def act(M,u,z):
        for a in u: z=[sum(c*t for c,t in zip(row,z)) for row in M[int(a)]]
        return z
    def lact(M,u,l):
        for a in reversed(u): l=[sum(l[r]*M[int(a)][r][s] for r in range(p)) for s in range(p)]
        return l
    def growth(x):
        M=mats(x); z=[D(1)]*p
        for _ in range(30): z=act(M,v0,z); t=sum(z); z=[c/t for c in z]
        return t
    lo,hi=D('0.64'),D('0.66')
    for _ in range(190):
        mid=(lo+hi)/2; lo,hi=(mid,hi) if growth(mid)<1 else (lo,mid)
    M=mats(lo); l=[D(1)]*p
    for _ in range(40): l=lact(M,v1,l); t=sum(l); l=[c/t for c in l]
    z=act(M,'0',[D(0)]*(p-1)+[D(1)]); a=[]
    for r in range(40): a.append(sum(c*t for c,t in zip(l,z))); z=act(M,v0,z)
    return 1/lo,[(a[-1]-a[r])/a[-1] for r in range(n)]
if __name__=='__main__':
    for m in (60,120,200):
        W,b=table(m); n,R,r=b[0]; assert n==direct(W,'0'+v0*r+v1*(R-r)+TAIL)
        print('m=%d: best R=%d, r1=%d; next (R,r1,relative loss):'%(m,R,r),', '.join('(%d,%d,%.1e)'%(y,z,(n-x)/n) for x,y,z in sorted(set(b),reverse=True)[1:4]),'; words compared:',len(set((y,z) for _,y,z in b)),flush=True)
    T,d=deficits(4); print('1/x0 = %.13f'%T); print('(s*-a_r)/s* for r=0,1,2,3:',', '.join('%.3e'%t for t in d))
