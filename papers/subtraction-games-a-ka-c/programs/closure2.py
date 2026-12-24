"""Checks the table of closure.py: number of states m(m+3)/2, and the sign rule eps'=(-1)^d (d = 2 of the right type of the input minus the old 2 of own, mod k+1). Gives the table of transitions."""
import sys
from closure import *
def table(k):
    K=k+1; tr={}; init=[]
    for P in range(K):
        G=drive(k,lambda y:pat(P,y,K),lambda y:pat(k,y,K),0,14*K); s=normalize(k,G,P,0,14*K); init.append(s)
        d=(k-P)%K; J=0 if s==('pure',) else s[2]; assert (P+J-k)%K==(1 if d%2==0 else k),('init',P)
    st=list(dict.fromkeys(init)); i=0
    while i<len(st):
        s=st[i]; i+=1
        for e in (1,-1):
            t=step(k,s,e); assert t is not None; tr[s,e]=t
            J=0 if s==('pure',) else s[2]; J2=0 if t==('pure',) else t[2]
            d=(J-e)%K; assert (e+J2-J)%K==(1 if d%2==0 else k),('sign',s,e,t)     # new type of own: e+J2, new type of the input: J
            if t not in st: st.append(t)
    return init,st,tr
if __name__=='__main__':
    for k in map(int,sys.argv[1].split(',')):
        init,st,tr=table(k); m=k//2; print('k',k,'states',len(st),'m(m+3)/2 =',m*(m+3)//2,'sign rule OK','longest garbage',max(len(s[1]) for s in st if len(s)>1))
        if '-v' in sys.argv:
            print(' first (phase 0..k of own):',[st.index(s) for s in init])
            for i,s in enumerate(st): print('  ',i,s,' +:',st.index(tr[s,1]),' -:',st.index(tr[s,-1]))
