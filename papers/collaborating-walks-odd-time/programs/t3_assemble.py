"""T=3 with D_v>=-E q_v (E=6/10000): cases with L>=1/1000 directly, L<=1/1000 through Lemmas 7 and 8 (Section 7 of the paper)."""
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    src=open('constants.py').read().split('for T in (3,5):')[0]; exec(src)
E=F(6,10000); La=F(1,1000); U=8*E*F(13,10)   # q_v+q_w<=1+L<=13/10 ; one state: q<=13/20
r1=min(a*h(b,3)/U for a,b in Lcells(La,F(3,10),3000)); r2=F(3,10)*h(P0,3)/U
print('direct: min surplus/deficit',float(r1),float(r2))
e=La*F(20,7); tot=3*(1+e/2)*La; g1=2*(1+e)*La
two=L_ = La*h(La,3)/(tot*(S3(g1,Q)/g1))
one=min(La*h(La,3)/S3(F(12,5)*La,Q),La*h(La,3)/S3(6*La/27,Q))
print('small L: two states',float(two),' one state',float(one))
print('ALL OK' if min(r1,r2,two,one)>=1 else 'FAIL')
