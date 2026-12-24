"""Writes down the closed forms of the rows in Sections 3 and 4 of the paper and checks the mex rule and the change of coordinates directly. k=2m, K=k+1.
Place x of row r = position rK+x. G(r,x)=mex{left, upper right G(r-1,x+1) (G(r,0) for x=k), u(r,x)}."""
import sys
def T(p,m):
    K=2*m+1; return ''.join('2' if (x-p)%K==0 else str(((x-p)%K-1)%2) for x in range(K))
def state(X,m,n):
    """rows 0..n-1 of the input. X=('0',),('O',i),('S',i,u)"""
    R=[T(0,m)]
    if X[0]=='0': pass
    elif X[0]=='O': i=X[1]; R+=['2'+'32'*i+'01'*(m-i)]; R+=[T(2*i,m)]*n
    else:
        _,i,u=X
        if u==0 and i==1: R+=['2'+'32'*(m-1)+'30','13'+'01'*(m-1)+'0']
        elif u==0: R+=['2'+'01'*(i-1)+'23'*(m-i)+'20']
        else:
            R+=['2'+'01'*(m-1)+'20']+[T(2*(m-r)+1,m) for r in range(2,u+1)]
            R+=['10'*(i-1)+'1'+'23'*(m-u-i)+'2'+'01'*u+'0']
        R+=[T(2*i-1,m)]*n
    if X[0]=='0': R+=[T(0,m)]*n
    return R[:n]
def out(X,e,m,n):
    """rows 0..n-1 of the output (in the coordinates of the input)"""
    own=T(1,m) if e==1 else T(2*m,m)
    if X[0]=='0': return [own]*n
    if X[0]=='O':
        i=X[1]; R=[own,own]+(['1'+'23'*(i-1)+'2'+'01'*(m-i)+'0'] if e==1 else ['32'*i+'01'*(m-i)+'0']); return (R+[T(2*i-1,m)]*n)[:n]
    _,i,u=X; R=[own,'12'+'01'*(m-1)+'2' if e==1 else own]+[T(2*(m-r+1),m) for r in range(2,u+2)]
    R+=['01'*i+'23'*(m-u-i-1)+'2'+'01'*(u+1)] if u<m-i else []
    return (R+[T(2*i,m)]*n)[:n]
def nxt(X,e,m):
    if X[0]=='0': return X
    if X[0]=='O': return X if e==-1 else (('O',X[1]-1) if X[1]>1 else ('0',))
    _,i,u=X
    if e==1: return ('S',i,min(u+1,m-i))
    return ('S',i+1,min(u,m-i-1)) if i<m else ('0',)
def mexok(G,U,K,start,own=None):
    g=''.join(G); u=''.join(U)
    for y in range(start,len(g)):
        s={g[y-1],g[y-K+1],u[y]}; v=next(c for c in '0123' if c not in s)
        if v!=g[y]: return False
    return True
def init_rows(P,m,n):
    """the input starts at y=0 with T_k; the row before is T_P. Rows 0.. of the output"""
    k=2*m
    if P==0 or P==k-1: return [T(P,m)]*n
    if P%2==1: t=(P-1)//2; return (['10'*t+'1'+'23'*(m-t-1)+'20']+[T(k-1,m)]*n)[:n]
    t=P//2
    if t<m: return (['23'*(t-1)+'2'+'01'*(m-t+1)]+[T(0,m)]*n)[:n]
    return (['32'*(m-1)+'301','3'+'01'*m]+[T(0,m)]*n)[:n]
def init_state(P,m):
    if P==0 or P==2*m-1: return ('0',)
    return ('O',m-1-(P-1)//2) if P%2 else ('S',m+1-P//2,0)
def states(m): return [('0',)]+[('O',i) for i in range(1,m)]+[('S',i,u) for i in range(1,m+1) for u in range(m-i+1)]
def tailmatch(g,X,own,m,lo):
    """is the sequence g a translate of the state X, with the 2 of own at x=0? (a shift by whole rows is allowed)"""
    K=2*m+1
    s=''.join(state(X,m,m+12))
    for shift in range(-3,4):
        off=own+shift*K; ok=True; cnt=0
        for y in range(len(g)):
            z=y-off
            if 0<=z<len(s): cnt+=1; ok&=g[y]==s[z]
            elif z<0: ok&=g[y]==T(0,m)[z%K]
        if ok and cnt>=(m+6)*K: return shift
    return None
def run(m,mut=None):
    K=2*m+1; n=m+12; bad=[]
    for X in states(m):
        for e in (1,-1):
            U=state(X,m,n); G=out(X,e,m,n)
            if mut: G=mut(G)
            if not mexok(G,U,K,K): bad.append(('mex',X,e))
            if tailmatch(''.join(G),nxt(X,e,m),1 if e==1 else -1,m,0) is None: bad.append(('coordinates',X,e))
    for P in range(K):
        G=[T(P,m)]+init_rows(P,m,n-1); U=['9'*K]+[T(2*m,m)]*(n-1)
        if not mexok(G,U,K,K): bad.append(('start mex',P))
        if tailmatch(''.join(G),init_state(P,m),P,m,0) is None: bad.append(('start coordinates',P))
    return bad
if __name__=='__main__':
    M=int(sys.argv[1]); tot=0
    for m in range(2,M+1):
        b=run(m); tot+=2*len(states(m))+2*m+1
        if b: print('m',m,b[:6]); break
    print('m = 2..%d'%M,'transitions and starts',tot,'failures',len(b))
    f=lambda G: G[:2]+[G[2][:-1]+('0' if G[2][-1]!='0' else '1')]+G[3:]
    b=run(4,f); print('control (last letter of row 2 changed, m=4): failures',len({x[1:] for x in b}),'/',2*len(states(4)))
