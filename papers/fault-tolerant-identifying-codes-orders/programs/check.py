"""independent check.  data/graphs.json: detectors are 0..s-1.  For each (kind,d): every graph is simple, d-regular, connected, a code, and s is the value of the formula;
the values n form a full run; a block graph (equality in the bound) can be glued to each of them (Lemma 5), which is also carried out and checked."""
import json,sys
pc=lambda x:bin(x).count('1');P={'RED':lambda d:(4,2*d+1),'DET':lambda d:(18,6*d+7),'ERR':lambda d:(15,5*d+3)}
def formula(k,d,n):
    p,q=P[k](d);s=(p*n+q-1)//q;t=q*s-p*n
    return s+(1 if (k=='RED' and d%2 and (t==1 or d==t==3)) or (k=='DET' and t==1) or (k=='ERR' and t in(1,3)) else 0)
def nb(n,E):
    N=[1<<v for v in range(n)]
    for u,v in E:
        assert u!=v and not N[u]>>v&1;N[u]|=1<<v;N[v]|=1<<u
    return N
def code(N,S,k):
    lo=3 if k=='ERR' else 2;M=[x&S for x in N]
    if any(pc(x)<lo for x in M):return False
    for i,a in enumerate(M):
        for b in M[:i]:
            if (max(pc(a&~b),pc(b&~a))<2) if k=='DET' else pc(a^b)<lo:return False
    return True
def conn(N):
    c,o=1,0
    while c!=o:
        o=c
        for v,x in enumerate(N):
            if o>>v&1:c|=x
    return c==(1<<len(N))-1
def full(k,d,n,s,E,S=None):
    N=nb(n,E);S=(1<<s)-1 if S is None else S
    return all(pc(x)==d+1 for x in N) and conn(N) and pc(S)==s and code(N,S,k)
def port(g,cyc):
    """an edge (x non-detector, y detector), |N_S[x]|>=3 if DET; not a bridge if cyc"""
    N=nb(g['n'],g['edges']);S=(1<<g['s'])-1
    for u,v in g['edges']:
        y,x=min(u,v),max(u,v)
        if y<g['s']<=x and (g['kind']!='DET' or pc(N[x]&S)>=3):
            if not cyc or conn(nb(g['n'],[e for e in g['edges'] if e!=[u,v]])):return x,y
    return None
def glue(g,b):
    x,y=port(g,False);z,w=port(b,True);m=g['n'];E=[tuple(e) for e in g['edges'] if e!=sorted((x,y))]+[(u+m,v+m) for u,v in b['edges'] if [u,v]!=sorted((z,w))]+[(x,w+m),(z+m,y)]
    return m+b['n'],g['s']+b['s'],E,((1<<g['s'])-1)|((1<<b['s'])-1)<<m
def main():
    D={}
    for g in json.load(open('data/graphs.json')):D.setdefault((g['kind'],g['d']),{})[g['n']]=g
    BLOCK={('RED',3):14,('DET',3):50,('ERR',3):12,('RED',4):18,('DET',4):31,('ERR',4):23,('RED',5):22,('DET',5):74,('ERR',5):28}
    bad=0
    for (k,d),T in sorted(D.items(),key=lambda t:(t[0][1],t[0][0])):
        ok=all(full(k,d,n,g['s'],g['edges']) and g['s']==formula(k,d,n) for n,g in T.items())
        ctl=any(code(nb(n,g['edges']),((1<<g['s'])-1)&~1,k) and g['s']-1<formula(k,d,n)-0 for n,g in T.items())
        B=BLOCK[k,d];st=1 if d%2==0 else 2;p,q=P[k](d);b=T.get(B)
        if not b:print(k,d,'block missing');bad+=1;continue
        eq=b['s']*q==p*B and port(b,True) is not None
        n0=max(T)
        while n0-st in T:n0-=st
        run=[n for n in range(n0,n0+B,st)];cov=all(n in T for n in run)
        base=[];direct=[]          # base: start of each residue class from which gluing works; smaller members of the class must be in the data themselves
        for n in run:
            m=n
            while m in T and not port(T[m],False):direct.append(m);m+=B
            base.append(m)
        gl=cov and all(m in T for m in base) and all((lambda r:full(k,d,r[0],r[1],r[2],r[3]) and r[1]==formula(k,d,r[0]))(glue(T[m],b)) for m in base)
        r=ok and eq and cov and gl and not ctl;bad+=not r
        print(k,'d',d,'graphs',len(T),'valid with s = formula',ok,'| block',B,'equality',eq,'| all n from',n0,'to',n0+B-st,cov,'glued and checked',gl,'(no suitable edge, so the next graph of the class is used:',direct,')','| extra n',sorted(n for n in T if n<n0),'| control: a set with one detector less is a code',ctl)
    print('problems',bad);sys.exit(bad>0)
if __name__=='__main__':main()
