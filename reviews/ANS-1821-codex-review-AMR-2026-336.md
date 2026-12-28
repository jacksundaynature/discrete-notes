# Independent referee report on *Sharp parameter intervals for zero-holonomy lenses in Berger spheres*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-336](../papers/berger-lens-intervals/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer reproduced the saved output and independently checked the six signs, three examples, limiting coefficient and five scaled widths. The reviewer also tested the profile equations at 72 parameter triples and the amplitude criterion at 1,640 triples. The overlap reviewer independently computed four examples and the limiting coefficient. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a7995349a888f2cb2afefea4288a4e34d2b9cf93ada4be5efde77379d624e6ec`.

CORRECT

**PROVED — CORRECT.** The three open intervals, uniqueness of the energy, strict monotonicity of the upper cutoff, finite examples, and all stated asymptotics follow from the displayed formulas. Both lower endpoints are excluded, including the tangential self-contact at angular amplitude \(\pi\). The small-curvature width has coefficient \(2b^2>12\). I found no mathematical gap requiring repair.

**COMPUTED — CORRECT.** The release checks passed and reproduced the saved output exactly. Independent calculations reproduced the six signs, three examples, limiting coefficient, and five scaled widths. I also compared the source differential equations with quadrature at 72 triples and tested the amplitude crossing criterion at 1,640 triples. The numerical checks supply no premise of the classification proof.

**OPEN — Outside the classification.** The result addresses the specified zero-real-advance rotational construction. It leaves the general existence question for other embedded surfaces in the remaining metrics unresolved.

Line references below are to `paper.md` unless a different file is named.

## 1. Source, abstract, and theorem — CORRECT · PROVED

**Lines 9, 13–46, 300–302 and `README.md` lines 13–15.** I compared the statement with Jihao Liu and Xiang Ma, [*Embedded constant mean curvature tori in hemispheres of Berger spheres*, v1](https://arxiv.org/html/2609.23484v1), especially [Scope and Question 1.3](https://arxiv.org/html/2609.23484v1#S1), [Section 2](https://arxiv.org/html/2609.23484v1#S2), [Proposition 3.1](https://arxiv.org/html/2609.23484v1#S3), [Proposition 4.1](https://arxiv.org/html/2609.23484v1#S4), and [Proposition 5.1](https://arxiv.org/html/2609.23484v1#S5).

Scope asks for the exact triples giving zero-holonomy embedded lenses, explicitly mentioning the less squashed and stretched ranges and small mean curvature. Question 1.3 allows any compact embedded CMC surface other than a canonical rotational CMC sphere in an open hemisphere of each nonround Berger sphere. The distinction in lines 19 and 46 is accurate. The source defines hemispheres by the ambient Euclidean inner product and uses the same rotation action. Its energy, angular advance, and amplitude correspond to \(e=-ha\), \(D/\tau\), and \(B_-\). At zero advance \(B_-=B_+\). The source’s large-curvature limit is uniform on compact subintervals of \(0<a<1\), so it alone would leave the energy endpoint untreated.

The abstract’s decreasing parameter is \(a\) at fixed \(h,\tau\). For the source energy \(e=-ha\) the derivative has the opposite sign. The theorem specifies uniqueness of the energy, and its proof gives that exact conclusion. The interval statements and width in the abstract agree with the theorem and proof below.

## 2. CMC reduction and exact geometric thresholds — CORRECT · PROVED

**Lines 48–72.** The angular determinant is \(Tt(1-t)\), and \(d\rho/dt=1/(2\sqrt{t(1-t)})\). These give volume density \(\tau/2\) and squared profile area density
\[
\mathcal L^2=\frac{J}{4(1-t)}\dot t^2+Tf\dot\alpha^2 .
\]
Scaling the metric by \(\kappa/4\) scales mean curvature by \(2/\sqrt\kappa\). With the stated left normal, the signed normal displacement times area density for an angular variation is \((\tau/2)\dot t\,\delta\alpha\). The first variation therefore gives
\[
\frac{d}{du}\frac{Tf\dot\alpha}{\mathcal L}=\tau h\dot t,
\qquad
\frac{\tau f\dot\alpha}{\mathcal L}=e+ht .
\]
On a monotone branch every scalar normal variation can be tested this way. For a rotational immersion the mean curvature is constant around each orbit, so these tests give the pointwise equation. Continuity covers the isolated turns.

A regular closed interior profile with zero real advance must have both signs of angular velocity. Otherwise the angular velocity vanishes identically, and a periodic real radial coordinate has an extremum where the full velocity vanishes. This excludes \(h=0\), and for \(h>0\) forces \(e=-ha\) with \(0<a<1\). In particular no other interior energy band was lost by adopting the source’s construction regime.

The polynomial \(P\) is negative at \(0,1\) and positive at \(a\). Its two roots are simple and interior. Solving the first integral gives line 69 with the stated sign on the increasing branch. Since
\[
P=(1+h^2)(t-t_1)(t_2-t),
\]
the parametrization in line 72 removes the square-root singularities. At both turns \(t-a\ne0\), so \(\alpha'\ne0\). This verifies regularity, including the return to the starting point at zero advance.

**Line 74.** Let \(\phi(t)\) be the outgoing angle starting from zero. At zero advance it decreases to \(-B_+\) and then increases to zero. The returning graph has angle \(-\phi(t)\). Interior coincidences require \(\phi(t)\in\pi\mathbb Z\), and \(\phi<0\) there. The first possible coincidence is \(-\pi\). At \(B_+=\pi\) the two graphs have equal tangents but separate on both sides of \(a\), giving two distinct local arcs through the same point. For \(B_+>\pi\) there is already a crossing where \(\phi=-\pi\) away from the minimum. Below \(\pi\) the two graphs join only at the turns, and the free rotation coordinate gives a smooth embedded torus.

For a pole \((v_1,v_2)\), averaging the strict hemisphere inequality over \(\beta\) gives \(\mathop{\mathrm{Re}}\nolimits(z\overline{v_1})>0\). Thus \(v_1\ne0\), and all arguments must fit in one open semicircle. The lifted interval is \([-B_+,B_+]\). At \(B_+=\pi/2\) its endpoint directions are opposite, making strict containment impossible. Below that value \((1,0)\) works. This proves both necessity and sufficiency for arbitrary poles.

**Lines 76–89.** Writing \(s=\sqrt{t/(1-t)}\) gives \(Y=h(ds-a/s)\) and \(dY/d\log s=h(ds+a/s)>0\). Its square is \(Y^2+4h^2ad\). Substitution of \(Y=\pm\sin x\) into the radial quadrature gives \(B_\pm=\tau^{-1}\int z_0F(t_\pm)\,dx\) and the two positive radical expressions of line 88. In particular the signs, factor of two in the full advance, and assignment of the source amplitude all agree.

## 3. Period derivative and zero set — CORRECT · PROVED

**Lines 91–113.** For \(w=(1-t)/t\), substitution \(v=s^2\) and partial fractions in the difference of resolvents give \(\sqrt{T+w}-\sqrt T\) with the factor \(1/\pi\) in line 100. Dividing by \(1-t\) yields line 103. The change \(t=m-\ell\cos u\) gives \(D/\pi=cE[(t-a)R]\). The sum and product of the roots give
\[
(1+(x-1)t_1)(1+(x-1)t_2)
=\frac{x+h^2(1-a+ax)^2}{1+h^2}.
\]
The same computation for \(1-t\) gives endpoint product \(h^2(1-a)^2/(1+h^2)\). Integrating the reciprocal affine functions by \(\tan(u/2)\) now gives both averages in lines 109–110.

Set \(j=1-a+ax\), \(Q^2=x+h^2j^2\). Since \(\partial_j(j/Q)=x/Q^3\) and \(j_a=x-1\), the apparent singularity at \(x=1\) cancels. Thus
\[
D_a=-h\int_T^\infty\frac{\sqrt{x-T}}{(x+h^2j^2)^{3/2}}\,dx<0 .
\]
For interior compact \(a\)-ranges the original averaged integrand is absolutely integrable by the bounds on \(t_1,t_2\). For \(a\ge a_0>0\), \(j\ge a_0x\), giving a derivative tail \(O(x^{-5/2})\) uniformly through \(a=1\). At finite \(x\ge T>0\) the denominator stays positive. This justifies differentiation and integration to the limiting energy.

**Lines 115–128.** Factoring the difference of the two squared \(F\)'s gives line 119 since \(t_++t_-=(2ah^2+y^2)/(h^2+y^2)\). For \(T\ge1/2\) the sign is positive for \(y>0\). For \(0<T<1/2\) the affine expression in \(y^2\) must take both signs for cancellation. Equality at just one endpoint cannot suffice. This gives both strict bounds in line 125.

For \(T_2>T_1\ge0\), the squared ratio of the two \(R\)'s is
\[
1+\frac{(T_2-T_1)t}{1-t+T_1t},
\]
strictly increasing in \(t\). Subtracting the ratio at \(a\) inside the old signed average leaves a strictly positive contribution, since the difference has the sign of \(t-a\). At \(T=0\) the continued \(D\) is negative for \(a>1/2\), and at \(T=1/2\) it is positive. This proves existence and uniqueness of \(\sigma_h(a)\). Strict decrease in \(a\) and the positive crossing in \(T\) imply strict increase of \(\sigma_h\). Bracketing each crossing by two fixed metric parameters proves continuity.

## 4. Upper endpoint and its dependence on \(h\) — CORRECT · PROVED

**Lines 131–147.** At \(a\uparrow1\) the integrands are bounded by \(\max(1,\tau)/\tau\) for each fixed positive metric parameter. For \(y>0\), \(z_0\to1\), \(t_+\to1\), and \(t_-\to h^2/(h^2+y^2)\). This yields \(B_+(1,\tau)=\pi/2\) and \(\tau B_-(1,\tau)=hI_h(\tau)\). In the integral for \(B_-(1,\tau)\), the factor \(\sqrt{h^2+y^2/\tau^2}\) decreases strictly and diverges as \(\tau\downarrow0\) for \(y>0\). Pairing at \(T=1/2\) gives \(B_-<\pi/2\). Thus there is a unique \(U\) solving \(\pi U=2hI_h(U)\).

Strict decrease of \(D\) makes \(D(1,\tau)<0\) necessary, and \(D(1/2,\tau)>0\) makes it sufficient. Equality at \(U\) gives only the boundary \(t_2=1\), outside the interior family. These signs also prove the image and endpoint limits of \(\sigma_h\).

**Lines 149–163.** At \(a=1\), set \(v=P_0u\) with \(P_0=(1+h^2)^{-1}\). The endpoint integral gives
\[
\frac{2B_-}{\pi}-1
=cP_0 E_\mu\!\left[\frac{u}{1-P_0u}g(P_0u)\right],
\]
using \(E_\mu(1-P_0u)^{-1}=1/c\). The square root of \(1+(K-1)v-Kv^2\) is strictly concave for \(K>1\), so its secant slope \(g\) decreases strictly. For \(P_2>P_1\) the density ratio is proportional to \((1-P_1u)/(1-P_2u)\), increasing in \(u\). The covariance argument therefore decreases the mean in addition to the strict pointwise decrease. As \(P_0\downarrow0\) the mean tends to \((K-1)/2>0\). As \(P_0\uparrow1\) the normalizing integral diverges, its part away from one stays bounded, and the bounded continuous extension gives limit \(g(1)=-1\). These facts give exactly one crossing in \(h\) for every \(0<\tau<1/\sqrt2\). Together with continuity from the endpoint equation they establish the claimed strict monotonicity and limits of \(U\).

## 5. Lower cutoffs and direct test — CORRECT · PROVED

**Lines 165–195.** Write \(z=z_0\) and \(w=(1-z)/(1+z)\). Then \(v^2=q^2w\). Dropping the denominator in \(G\), applying \(\sqrt{1+\lambda w}\le1+\lambda w/2\), and using \(z/(1+z)\le k/(1+k)\) proves line 178. Since \(\int(1-z)\,dx>0\), reaching \(\pi/2\) requires \(\lambda\ge2(1+k)/k\).

Differentiation gives \(2ad\,z_a=s_0z(1-z^2)\) and \(2ad\,v_a=-v(1+s_0z)\). In differentiating \(G\), the contribution from the denominator simplifies using
\[
\frac{2v^2(1+s_0z)}{1+v^2}=2d(1-z).
\]
Combining terms gives exactly line 184. Also
\[
dx=\frac{p\,dz}{(1-z^2)\sqrt{1-z^2/k^2}},
\]
which yields the weight in lines 190–192. For \(\lambda>1\) the product \((1-z)(1+z+\lambda(1-z))\) decreases strictly. The full weight is increasing and has only an integrable square-root singularity at \(k<1\). Pairing about \(k/2\) gives weighted mean \(>k/2\). The necessary bound implies \((\lambda-1)k/2\ge1+k/2>1\). This proves strict negativity even at equality in the amplitude test.

**Lines 197–199.** For fixed \(a<1\) the positive excursion strictly decreases in \(\tau\). At an equality along the increasing \(\sigma_h\), local decrease in \(a\) at the crossing metric and strict decrease in \(\tau\) put the value above the threshold immediately to the left and below immediately to the right. Two such crossings would require an intervening return to equality from below, impossible by continuity and this local sign property. At the left endpoint \(\tau B_+\) tends to a positive value while \(\tau\to0\). At the right endpoint \(\lambda\to0\), excluding even equality at \(\pi/2\). This proves both ordered lower cutoffs and all strict inequalities in the table.

The same argument for fixed \(\tau\) verifies the direct test, including \(B_+(1/2,\tau)=C\). At a zero,
\[
\lambda=\frac{1/a-1}{T}<\frac{1-2T}{T}.
\]
For \(T\ge1/6\) the right side is at most four, whereas reaching \(\pi/2\) requires at least four. This covers the boundary \(T=1/6\).

The conclusions in lines 21–33 follow since \(T=4\tau_0^2/\kappa\), \(U\to0\) at small \(h\), and the lower cutoffs tend to zero at large \(h\) as proved below.

## 6. Finite ranges and examples — CORRECT · PROVED

**Lines 201–218.** The sign of \(g(v)\) for \(v>0\) is the sign of \(A-Kv\). If \(P_0\le A/K\), strict positivity holds almost everywhere even at equality. The tangent bound gives \(g(v)\le(A-Kv)/2\). Dividing \(E_\mu[v^2/(1-v)]\) by \(E_\mu[v/(1-v)]\) gives \(1-c(1+c)/2\), proving the exclusion criterion, including equality.

At \(\tau=13/20\), \(h\le4/3\) gives \(c\le4/5\) and \(36/25<338/231\). At \(h=3/2\), \(c=3/\sqrt{13}>4/5\), \(P_0=4/13\), and \(KP_0<2A\). Rationalizing the square root gives the correction in line 214. Since \(2(1+\sqrt{1+w})^2>4\) and \((2+c)/(2(1+c))<7/9\), the lower margin is
\[
\frac{62/169-(231/169)(4/13)(7/9)}2
-\frac{4}{13}\frac{(62/169)^2}{4}
=\frac{10607}{1113879}>0 .
\]
Throughout the stated band \(T\ge(16/25)^2>1/6\), and \(\tau\le13/20<U(3/2)\le U(h)\).

**Lines 220–226.** For \(h=1,\ T\le9/400\), the upper bound on \(a\) is at most \(409/782<11/20\). Thus \(p^2>99/100\). The minimum \(t_-\) bound follows by taking \(a=1/2,y=1\); the maximum is bounded by \(a\). Concavity of \(f\) on the resulting interval gives \(f\ge1/8\). From \(F\ge\sqrt f\), \(z_0\ge y/\sqrt2\), and \(\int_0^{\pi/2}\sin x\,dx=1\), the common excursion is at least \(1/(4\tau)\). This exceeds \(\pi\) at \(1/20\) and \(\pi/2\) at \(3/20\). In the latter case
\[
\arctan(1/p)<\pi/4+\arctan(1/99)<27\pi/100,
\qquad 2\tau\sqrt{1-T}>27/100 .
\]
The quadratic maximum of \(F^2\) and the integral of \(z_0\) give \(B_+<\pi\). The three examples therefore have the claimed classifications by analytic inequalities.

## 7. Endpoint asymptotics — CORRECT · PROVED

**Lines 229–233.** At \(\tau=j/h\) the two energy bounds squeeze \(a\) to \(1/2\), and \(p/h\to1\). Uniformly in \(x\), \(hz_0\to y\), \(t_+\to1/2\), and \(F(t_+)\to1/2\). Integration gives \(B_+\to1/(2j)\), so fixed \(j\) bracketing gives \(hL_C\to1/(2C)\).

At small \(h\), the numerator replacement in \(I_h(U)\) costs at most \(\pi U/(2\sqrt{1+h^2})\). The remaining integral is \(\mathop{\mathrm{arsinh}}\nolimits(1/h)/\sqrt{1+h^2}\). The endpoint equation thus gives \(U\sim2hM/\pi\), \(M=\log(1/h)\). The differentiated numerator is at most \(h\), giving the stated \(I'_h\) bound.

**Lines 235–259.** For \(\tau/U\) in a compact positive interval, \(T\asymp h^2M^2\). On \(TM\le x\le h^{-2}/M\),
\[
T/x\le 1/M,\qquad
h^2(1-a+ax)^2/x\le2h^2(x+x^{-1})=o(1)
\]
uniformly up to \(a=1\). The lower logarithmic length is \(4M-O(\log M)\). The upper integral through \(h^{-2}\) is bounded by \(\log(1/(Th^2))\), and the tail contributes \(O(1)\) since \(1-a+ax\ge x/2\). Hence \(-D_a\sim4hM\) uniformly, including on the shrinking energy interval needed later.

Integrating in \(a\) and using \(D_\tau(1,\tau)=\pi+O(h)\) gives the limit \(j-1+2(1-a)=j-(2a-1)\) after division by \(\pi U\). Strict crossing yields \(\sigma_h(a)/U\to2a-1\). For fixed interior \(a>1/2\), the error in replacing \(\sqrt{\tau^2+v^2}\) by \(\tau+v\) is bounded after integration by \(O(h[1+\log(\tau/h)])=o(hM)\). Removing the denominator from the \(\tau\) term costs \(O(\tau h)\). The \(v\) term on \(y\ge h\) has integral \(hdM+O(h)\) by integrating the error \(O(h^3/y^3)\), and the complementary arc costs \(O(h)\). Consequently \(B_+\to\pi a/[2(2a-1)]\). Bracketing by fixed \(a\)'s gives \(a_\pi\to2/3\), \(L_\pi/U\to1/3\), and \(a_{\pi/2}\to1\). For the moving hemisphere threshold, every fixed \(a<1\) sufficiently near one supplies \(\liminf L_{\pi/2}/U\ge2a-1\), proving the ratio tends to one.

**Lines 261–284.** At the hemisphere crossing \(q,p\to0\), \(\lambda\ge4\). The bracket in line 265 is nonnegative once \(\lambda\ge2q^2+q^4\). On \(p\le y\le2p\), \(z_0\ge1/\sqrt2\), \(w\ge(\sqrt5+2)^{-2}\), and the arc length is at least \(p\). Since \(\arctan p\le p\), this bounds \(\lambda\) above. Thus no unbounded subsequence escapes the limiting argument.

For a subsequential limit \(b^2\), substitution \(y=p\sinh u\) gives \(z_0=\tanh u\) and \(w=e^{-2u}\). After division by \(p\), the part \(y\le1/2\) is dominated by a constant times \(\sinh u\,e^{-2u}\), and the part \(y>1/2\) is \(O(p)\). Hence
\[
1=\frac12\int_0^1(s^{-2}-1)(\sqrt{1+b^2s^2}-1)\,ds .
\]
The right side is strictly increasing, continuous by domination on bounded \(b\)-intervals, and unbounded by restriction to \([1/4,1/2]\). It is strictly below \(b^2/6\). Integration by parts for the \(s^{-2}\) term and direct integration for the other term give
\[
(2b^2-1)\mathop{\mathrm{arsinh}}\nolimitsb=3b\sqrt{1+b^2}.
\]
Thus all subsequences give the same \(b^2>6\), and \(d=a\lambda\tau^2\sim b^2U^2\). Finally,
\[
(\pi+O(h))(U-L_{\pi/2})\sim4hMd
\]
by the two uniform derivative estimates. This proves the claimed \(2b^2U^3\) width without subtracting two leading-order equivalents.

## 8. Programs and independent checks — CORRECT · COMPUTED

**Lines 286–296, `programs/check.py` lines 15–165, `output/check.txt` lines 1–15.** I ran the supplied `run_checks.sh` through `sh`. All five manifest entries matched, the output matched byte for byte, and all 13 negative controls were rejected. Lines 69–87 of the program compare six signed advances, five pairs of branch integrals and five centered derivatives with their stated tests. Lines 89–91 verify the rational margins. Lines 97–161 compute the limiting integral and five finite widths. The 13 controls count six sign reversals, five derivative reversals, one trial limiting coefficient, and one interval for the last width.

I also checked the rationalization in lines 290–294. The averaged difference contains \(h(x/Q_1-j/Q)/(x-1)\). Multiplication by \(xQ+jQ_1\) uses
\[
x^2Q^2-j^2Q_1^2=x(x-j)(x+j),\qquad x-j=d(x-1),
\]
giving precisely the displayed kernel after including the spectral weight. The code’s substitution \(x=T+\exp w\) contributes \(\exp(3w/2)\). The finite integration windows match `README.md` line 11.

**Independent examples.** My `audit.py` integrated the source’s increasing radial branch with \(t=t_1\cos^2 x+t_2\sin^2 x\), evaluating \(1-t\) from the complementary roots to avoid cancellation. The two signed columns are \(10^4(B_+-B_-)\) at the indicated endpoints. The last two columns give the numerical zero and common excursion.

| \(h\) | \(\tau\) | \(a\) bracket | Left | Right | Zero \(a\) | Excursion |
|---:|---:|---:|---:|---:|---:|---:|
| 1.5 | 0.65 | 0.97, 0.99 | 28.04741547 | −27.16385693 | 0.9801497802 | 1.1749404780 |
| 1 | 0.15 | 0.51, 0.53 | 422.53592749 | −481.21058717 | 0.5193482695 | 2.1307114756 |
| 1 | 0.05 | 0.501, 0.51 | 157.00059713 | −1117.60626499 | 0.5021086257 | 6.2495210520 |

At \((h,\tau,a)=(1.5,.65,.98),(1,.05,.51),(.1,.2,.74),(2,1,.6),(3,2,.75)\), a five-point derivative with step \(10^{-5}\) differed from the integral for \(D_a\) by at most \(1.33\times10^{-10}\) in absolute value.

**Independent width calculation.** I used the derivative of the negative excursion to avoid the release’s period-difference kernel. Put \(V=(r+y)/(2ha)\), \(z=y/r\). The negative integrand is \(z\sqrt{1+V^2/T}/(1+V^2)\). Direct differentiation using \(2ad(\log V)_a=-(1-s_0z)\) gives
\[
(B_-)_a=\int_0^{\pi/2}
\frac{z}{2\sqrt{1+V^2/T}}
\left(\frac{4ah^2}{r^2}+\frac{z(1+z)}{aT}\right)dx .
\]
At the same five triples its absolute discrepancy from radial finite differences was below \(5.8\times10^{-11}\). At the hemisphere crossing I solved \(B_+=\pi/2\) and used
\[
\left(\frac\pi2-h\frac{I_h(U)-I_h(\tau)}{U-\tau}\right)(U-\tau)
=\tau\int_a^1(B_-)_s(s,\tau)\,ds .
\]
This follows by subtracting \(B_-(a,\tau)=\pi/2\) from \(B_-(1,\tau)\). I rationalized the divided difference of \(I_h\), integrated in \(1-s=d\,v^2\) with 48 Gauss–Legendre nodes, and solved directly for the scaled width. The limiting integral gave \(2b^2=14.5448595400083\) and value \(0.84375875135\) at \(b^2=6\).

| \(h\) | Independently computed \(U\) | \((U-L_{\pi/2})/U^3\) |
|---:|---:|---:|
| \(10^{-2}\) | \(0.03374522225\) | 9.89359 |
| \(10^{-3}\) | \(0.004838931161\) | 11.11656 |
| \(10^{-4}\) | \(0.0006304757045\) | 11.72396 |
| \(10^{-12}\) | \(1.8031725573\times10^{-11}\) | 13.28877 |
| \(10^{-40}\) | \(5.9076119111\times10^{-39}\) | 14.06846 |

**Independent profile and crossing tests.** My `stress.py` integrated the source’s system (3.2) from \((\arcsin\sqrt{t_1},0,-\pi/2)\) to \(\theta=\pi/2\), recording the intermediate angle at \(\theta=0\). Over the Cartesian product
\[
h\in\{.1,1,8\},\quad \tau\in\{.03,.4,1,2\},\quad
a\in\{.08,.4,.5,.67,.93,.99\},
\]
the maximum absolute discrepancy in \(B_-\) or the signed half-advance against branch integration was \(3.36\times10^{-11}\) rounded up. The sampled advances decreased strictly in \(a\) for every fixed pair.

I tested \(B_+\) at \(h\in\{.01,.1,1,10,100\}\), \(\tau\in\{.0003,.003,.03,.15,.4,.7,1,2.5\}\), \(a=1-\tfrac12\,10^{-i/8}\) for \(0\le i\le40\). Of 1,640 points, 414 reached \(\pi/2\). Each such point with a preceding sample had smaller \(B_+\) than its predecessor. These finite tests support the analytic one-crossing argument. They give no interval enclosures.

## What failed

**COMPUTED.** My first width implementation used an absolute root tolerance on \(U\) itself and returned zero at \(h=10^{-40}\), causing division by zero. Solving for \(U/h\) corrected the scaling and reproduced all five values. An initial direct signed-angle quadrature also raised a roundoff warning. I changed variables to \(\sin x=p\sinh u\) on the small-angle arc and evaluated the two tangent branches by opposite exponentials. The complete rerun finished without that warning.

**OPEN.** The web reader returned an internal error for the versioned source PDF. I used the versioned HTML for the source comparison. The environment denied the requested `nice` priority adjustment on the first short calculation. The independent runs each finished in under a second. I found no failed mathematical claim or release check.

## What I did not check

**OPEN.** I did not verify the PDF pagination of the Scope paragraph, independently audit the source’s large-curvature proof or its full rational certificate, or check every cited reference. I did not verify the search history, authorship, or human-review statements. I did not produce a formal proof or rigorous quadrature enclosures. The review covers the stated interior rotation family with zero real advance and leaves other rotation actions, nonzero periods, and general nonrotational competitors unclassified.
