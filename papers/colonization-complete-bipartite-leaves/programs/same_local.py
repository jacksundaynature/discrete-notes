"""Exact test of the estimates in the local case (t=a-1, l,i>=1, both tops<=tau): D1>=rDK/h, i>=D1(1-v/D)-v, E1,E2,E3, final >=1."""
from fractions import Fraction as F
from math import comb
E=F(27182818,10**7); El=E; Eu=F(27182819,10**7)
n=0;bad={k:0 for k in('D1','i','E1','E3','p','fin','chain')};w=None;ctl=0
for a in (2,3):
    for b in range(max(a,2),9):
        for L2 in list(range(1,16))+[25,40]:
            D=L2+b;K=L2+a-1;c=b-a+1
            for D1 in list(range(b+1,b+41))+[b+70,b+150,b+400,b+900]:
                L1=D1-b;N=D1+K
                for rho in range(0,min(L1,8)+1):
                    for l in range(1,b):
                        v=b-l;r=rho+l
                        if F(v-1,K)+F(r,D1)>F(v,D): continue
                        for i in range(1,L1-rho+2):
                            j=r+i+L2+a-1
                            if j>N or F(r,D1)+F(L2+l,D)>F(j,N) or F(rho+b+i-1,D1)>F(j,N): continue
                            n+=1;h=v*K-(v-1)*D
                            bad['D1']+=h<=0 or D1<F(r*D*K,h); bad['i']+=i<D1*(1-F(v,D))-v; ctl+=i<D1*(1-F(v,D))+v
                            E1=F(1)
                            for q in range(1,l+1): E1*=1+F((L2+q)*D1,(rho+q)*D)
                            E2=F(1)
                            for q in range(1,v): E2*=F(r+i+q,r+q)
                            E3=F(K,D)**L2; S,p=(F(1,2),F(1,2)) if a==2 else (F(2,9),F(216,625))
                            E4=F(1) if a==2 else F(K*K,(L2+1)*(L2+2))
                            bad['E1']+=E1<(L2+2)**l; bad['E3']+=E3<1/Eu**c
                            m=r+i;tY=L2+a-1;pp=F(comb(j,m)*D1**m*K**tY,N**j);bad['p']+=pp>p
                            x=E1*E2*E3*E4*S/p;bad['fin']+=x<1
                            y=F((L2+2)**l)*(1+F(max(1,D1*(1-F(v,D))-v),r+v-1))**(v-1)/Eu**c*S/p;bad['chain']+=y<1
                            if w is None or y<w[0]: w=(y,a,b,L2,D1,rho,l,i)
print("local cases",n,"failures",bad,"min of the final estimate %.4f at a,b,L2,D1,rho,l,i="%float(w[0]),w[1:],"control (i bound with +v):",ctl)
