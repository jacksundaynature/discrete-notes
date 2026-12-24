"""Check the proposed tables using independently generated local mex outputs."""

def typed(m,phase,y):
    d=(y-phase)%(2*m+1)
    return 2 if not d else (d-1)%2

def source(m,X,y):
    K=2*m+1
    if y<0: return typed(m,0,y)
    row,col=divmod(y,K)
    if X[0]=='O':
        i=X[1]
        v=[2]+[3,2]*i+[0,1]*(m-i) if row==0 else None
        phase=2*i
    else:
        _,i,u=X
        phase=2*i-1
        v=None
        if u==0:
            if row==0:
                v=([2]+[3,2]*(m-1)+[3,0] if i==1 else
                   [2]+[0,1]*(i-1)+[2,3]*(m-i)+[2,0])
            elif row==1 and i==1: v=[1,3]+[0,1]*(m-1)+[0]
        else:
            if row==0: v=[2]+[0,1]*(m-1)+[2,0]
            elif row<u-1: return typed(m,2*(m-(row+1))+1,y)
            elif row==u: v=[1,0]*(i-1)+[1]+[2,3]*(m-u-i)+[2]+[0,1]*u+[0]
            elif row==u-1 and row>=1: return typed(m,2*(m-(row+1))+1,y)
    if v is not None:
        assert len(v)==K
        return v[col]
    return typed(m,phase,y)

def local(m,X,sign):
    k=2*m
    K=k+1
    end=(m+8)*K
    u={y:source(m,X,y) for y in range(-3*K,end)}
    g={y:typed(m,sign,y) for y in range(-3*K,0)}
    for y in range(end):
        seen={g[y-1],g[y-k],u[y]}
        g[y]=next(v for v in range(4) if v not in seen)
    result=[]
    for step,src in [(1 if X[0]=='S' else k,u),(K,g)]:
        differences=[y for y in range(0,end) if g[y]!=src[y-step]]
        assert not differences or differences[-1]<end-2*K
        result.append(differences[-1] if differences else None)
    return result

def table(m,X,sign):
    k=2*m
    K=k+1
    if X[0]=='O':
        i=X[1]
        return [K if sign==1 else None, None if i==1 and sign==1 else 2*K+2*(i-1)]
    _,i,u=X
    gap=m-i-u
    first=(1 if sign==-1 else None) if gap==0 else 2*k-1 if m==2 else (u+1)*(k-1) if gap==1 else 2*k-1+(k-1)*u
    second=(k+2 if sign==1 else None) if i==m else 2*k+1 if i==m-1 else 3*k+(k-1)*min(u,m-i-2)
    return [first,second]

if __name__=='__main__':
    count=0
    for m in range(2,13):
        states=[('O',i) for i in range(1,m)]+[('S',i,u) for i in range(1,m+1) for u in range(m-i+1)]
        for X in states:
            for sign in (-1,1):
                assert local(m,X,sign)==table(m,X,sign),(m,X,sign,local(m,X,sign),table(m,X,sign))
                count+=1
    print('Independent local mex:',count,'state/sign pairs, 2 comparisons each, 0 disagreements')
