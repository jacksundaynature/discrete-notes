from fractions import Fraction as Fr
worst=0
for t in list(range(10,200))+[500,1000,10**4]:
    M=t*t+1; d=Fr(1,4*t*M); 
    c=(1+Fr(2,t))*(1+(1+Fr(1,t))*d/(1-d))+d
    assert c<=Fr(1201,1000), t
    # b>K=10M: (2+1/t)M <= 0.21 b  (since (2+1/t)/10 <= 0.21 for t>=10)
    assert (2+Fr(1,t))/10 <= Fr(21,100)
    worst=max(worst,float(c+Fr(21,100)))
    # delta*h bound: h=ceil(1/d); items per bin < 1/d
print('max (c_t + 0.21) over t =',worst,'< 1.5')
t=10;M=t*t+1;d=Fr(1,4*t*M);print('t=10: M',M,'delta',d,'K',10*M)
print('R_10 (Codex)',(1+0.1)**2*(1.5+0.1),' own bound 1.5(1+1/t)',1.5*1.1)
t=10;M=t*t+1;d=Fr(1,4*t*M)
c10=(1+Fr(2,t))*(1+(1+Fr(1,t))*d/(1-d))+d
print('c_10 =',c10,float(c10)); assert c10==Fr(97952219,81587800) and c10<Fr(1201,1000)
