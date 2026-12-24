# Every numerical comparison used in NOTE18 (hand part), as "value minus threshold", 50-digit decimals.
# Each value uses < 40 correctly rounded operations on numbers < 100, so its error is < 1e-45; all margins must exceed 1e-6.
from decimal import Decimal as D, getcontext
getcontext().prec=50
ln=lambda t:D(t).ln(); q=D; R=[]
tau=lambda s:s*(1-ln(s))
def ck(name,v): R.append((v,name))
eta=lambda M:q('.0481')/M+D(1)/(12*(M+1)); eps=q('.1002'); pi=q('3.14159265358979323846264338327950288419716939937510')
ck('eps: (ln pi-1)/2<=0.0724',q('.0724')-(ln(pi)-1)/2); ck('eps: 0.0724+1/36<=0.1002',eps-q('.0724')-D(1)/36)
th0=ln(2)/2+eta(5)+eps; th1=ln(q('1.5'))/2+eta(5)+eps
# S  (c<=3M/4)
e2=q('.875')/36; d=q('.25')/q('11.5'); g=q('.11')-D(1)/22
ck('S lead>=1/2',D(1)/2-ln(q('1.375'))/2-eta(5)-e2); ck('S lead>=xk',g-eta(5)-e2)
ck('S k=0,x>=3/4,c=1',g-d-(D(6)/11)/62-eta(5)); ck('S k=0,x>=3/4,c>=2',2*g-d-q('.875')/62-eta(5)); ck('S x<=.11, lead>=1.39',q('1.39')-ln(q('1.375'))/2-eta(5)-e2)
ck('S a=1, x=x0',q('1.5')*4/q('8.75')-D(1)/2); ck('S a=1,x=1,n=1',q('1.5')*ln(4)-1); ck('S a=1,x=1,n>=2',q('2.5')*ln(D(14)/3/q('2.5'))-1); ck('S a=M,x=1,k>=1',q('1.5')/q('1.375')-1)
for nm,a,b in (('p>=2',D(8)/7*ln(D(8)/7)+ln(7)/7,ln(q('1.25'))-q('.2')),('1<=p<=2',ln(50)/7,ln(q('1.5'))-D(1)/3),('p<=1',ln(100)/7,ln(2)-D(1)/2)): ck('S M>100 '+nm,a+D(3)/7-ln(2)-D(8)/7*b-q('.0165')-q('.11'))
ck('S M>100 O(1/M)',q('.0165')-(D(8)/7/q('100.5')+D(1)/202)); ck('S R2: 1.5 ln2<=1.04',q('1.04')-q('1.5')*ln(2)); ck('S R2: N>=a',(D(8)/7-q('1.04'))/2-D(1)/240-D(1)/72)
# i
ck('i T=u',D(2)/7-D(8)/49-eps); ck('i n>=2',q('2.5')-D(12)/7-th0); ck('i a=1,n=1',q('1.5')-3/q('8.75')-th0); ck('i a*,n=1,x<=.51',q('1.5')-q('1.02')-th0); ck('i a*,n=1,x>.51',q('1.5')-D(8)/7+q('.51')*(q('.51')*q('4.75')-q('1.5'))-th0)
# ii
ck('ii f1',D(8)/11-th0); ck('ii f2',D(1)-D(2)/5+D(1)/11-th0); ck('ii f3',4*(ln(2)-D(1)/2)+D(8)/9-1-th0)
ck('ii a=1,n=u,x=1',4*ln(D(11)/4)-1-th0); ck('ii a=1,n=1',q('1.5')-q('1.5')*ln(q('1.5'))+3*ln(2)-q('1.5')-th0)
c0=q('1.5')-ln(q('5.5')/4); g1=ln(D(11)/7)-D(1)/11
ck('ii a*,n=1,x>=1/2',c0-1+ln(D(11)/7)/2+2*g1-th0); ck('ii a*,n=1 slope',4*g1-1); ck('ii a*,n=1,x<1/2,r>0',c0-D(3)/4+ln(D(20)/7)/2-th0); ck('ii a*: ln(20/7)>=1/2',ln(D(20)/7)-D(1)/2); ck('ii a*,n=1,x<1/2,r=0',q('1.5')+ln(4/q('3.5'))-1-th0)
# iii-a
def B(M,Dd,x): return (M-1)*(ln(x*Dd/D(M-1))+D(M)/Dd-x)-x
for M,Dd in ((5,9),(6,11),(7,13),(8,15)):
    for x in ('.59','1'): ck('iiia B M=%d x=%s'%(M,x),B(M,D(Dd),q(x))-q('.002')-th1)
br=lambda x:ln(q('1.75')*x)+D(4)/7-x
for x in ('.59','1'): ck('iiia bracket x='+x,br(q(x))); ck('iiia B M>=9 x='+x,8*br(q(x))+D(16)/17-q(x)-q('.002')-th1)
ck('iiia loss<=.002 (occurs only for M>=10, u>9)',q('.002')-D(1)/64/(2*q('8.875'))); ck('iiia a=1,n=1',q('1.5')-q('1.5')*ln(q('1.5'))+3*ln(2)-1-D(4)/7-th1)
l3=ln(q('8.75')/(4+q('1.5')/q('.59'))); ck('iiia a*,n=1',c0-D(4)/7-q('.59')+(D(1)/2+4*q('.59'))*l3-th1); ck('iiia a*,n=1 slope',4*l3-1)
# iii-b
x=q('.59'); b0=lambda M:(M-1)*(1-x-x*x/2)-x
ck('iiib a=M T=u',b0(5)-th1); ck('iiib a=M M=5',b0(5)-q('.16')/11-th1); ck('iiib a=M M=6',b0(6)-q('.0162')*6-th1); ck('iiib a=M slope',1-x-x*x/2-q('.0162'))
ck('iiib a=1 w<=1/2',q('.8')/q('1.18')*(1+ln(4)-x)-x-th1); ck('iiib a=1 ln2>=.59',ln(2)-x); ck('iiib a=1 w>=1/2',4*(tau(D(1)/2)-x*x/2)-x-th1)
x5=q('.6')-D(1)/2/q('5.9'); x6=D(7)/12
ck('iiib a* w=x M=5',4*(tau(q('.8'))-x5-x5*x5/2)-x5-th1); ck('iiib a* w=x M>=6',5*(tau(q('.8'))-x6-x6*x6/2)-x6-th1)
ck('iiib a* w=1/u M>=6',5*(tau(D(5)/12)-x)-x-th1); ck('iiib a* chord',5*(tau(D(5)/12+q('.3'))-tau(D(5)/12))-x)
for Dd in (9,10): t=D(4)/Dd+q('1.5')/(x*Dd); ck('iiib a* w=1/u M=5 D=%d'%Dd,4*(tau(t)-D(1)/Dd+1/(2*(x*Dd)**2)-x)-x-th1)
# tail u>=14, M<=4
th=ln(2)/2+eta(2)+q('.0724')+D(1)/108
for M in (2,3,4): ck('tail a=M, M=%d'%M,(M-1)*(1+ln(D(14)/(M-1)))-(2*M-1)-th)
ck('tail a=1,n=1',q('1.5')-q('1.5')*ln(q('1.5'))+ln(14)/2-1-D(3)/14-th)
R.sort(); print('comparisons',len(R),'all margins > 1e-6:',all(v>D('1e-6') for v,_ in R)); print('theta0 %.6f theta1 %.6f'%(th0,th1)); [print('  %.6f  %s'%(v,n)) for v,n in R]
