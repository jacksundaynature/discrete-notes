"""Checks the lemmas used in the proof of Theorem 3 of the paper, in the form in which they are written."""
from itertools import product
mex=lambda *o: min(x for x in range(5) if x not in o)
def base(m,a,s):
    E='0'*a+'1'*a;T='2'*a
    return E,T,'0'*(a-s)+'2'*s+'1'*(a-s)+'3'*s,'0'*(a-s)+'3'*s+'1'*(a-s)+'2'*s,(lambda i:E*(m-i)+'2'*s+E*i+'2'*(a-s))
def lemma1(m,a,s,r,D):
    w=''.join(D(0) for _ in range(r))+''.join(D(i) for i in range(1,m+1)); w=list(map(int,w)); b=2*m*a
    return all(w[v]==mex(w[v-a],w[v-b],w[v+a]) for v in range(b,len(w)-a))
def lemma2(m,a,s,r,D):
    C=list(map(int,D(0)*r+''.join(D(i) for i in range(1,m))+'2'*s)); n=len(C); b=2*m*a
    prim=all(C[i:]+C[:i]!=C for i in range(1,n))
    return all(C[v]==mex(C[(v-a)%n],C[(v-b)%n],C[(v+a)%n]) for v in range(n)) and prim
cnt=[0]*5; bad=[0]*5
for m in range(2,10):
    for a in range(2,8):
        for s in range(1,a):
            E,T,X,Y,D=base(m,a,s); b=2*m*a;h=b+a
            for r in (1,2,3):
                cnt[0]+=1; bad[0]+=not lemma1(m,a,s,r,D); cnt[1]+=1; bad[1]+=not lemma2(m,a,s,r,D)
            for q in (m-1,m):
                c=h*q+b+s; B=E*m+T; T1=lambda t:'2'*(a-s)+'3'*s if t==1 else T
                S=[B*(q+1)+'3'*s+X*(m-1)]+[E*t+T1(t)+B*(q+1-t)+''.join(D(i) for i in range(1,t+1))+'2'*s+Y*(m-1-t) for t in range(1,m)]
                for t in range(1,m):
                    F='1'*(a-s)+'2'*a+'3'*s+X*(m-1) if t==1 else '1'*(a-s)+'2'*s+E*(t-1)+T+Y*(m-t)
                    Z='3'*s+X*(m-1) if t==1 else '2'*s+Y*(m-t)
                    L='1'*a+E*(t-1)+T+B*(q+1-t)+''.join(D(i) for i in range(1,t))+Z
                    cnt[2]+=1; bad[2]+= S[t-1][-b:]!=F or S[t-1][-c:]!=L or len(L)!=c
                # preperiod: length of the common suffix of U and C
                U=''.join(S[:m-1])+E*(m-1)+T1(m-1); C=B*(q+2-m)+''.join(D(i) for i in range(1,m))+'2'*s
                k=0
                while k<min(len(U),len(C)) and U[-1-k]==C[-1-k]: k+=1
                cnt[3]+=1; bad[3]+= k!=(0 if m==2 else b)
            # control: 2^s in D_1 replaced by 2^{s+1}, or the order of the D changed
            if s+1<a:
                D2=lambda i:E*(m-i)+'2'*(s+(i==1))+E*i+'2'*(a-s-(i==1)); cnt[4]+=1; bad[4]+= lemma1(m,a,s,2,D2)
print('Lemma 9',cnt[0],'failures',bad[0],'/ Lemma 10 (cyclic word, primitive)',cnt[1],'failures',bad[1],'/ F_t,L_t',cnt[2],'failures',bad[2],'/ common suffix',cnt[3],'failures',bad[3],'/ controls',cnt[4],'passed',bad[4])
