# Referee report on *First integrals at resonant equilibria of the generalized Gause system*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-375](../papers/gause-resonant-integrals/paper.md), version 1, in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the resonance convention and the exceptional integral and sampled the elimination without repeating all resultants. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `99849a801e92965c7fe496343bb1efdc1a19755545c507200df4a8b805e60b0c`.

CORRECT

**PROVED — CORRECT overall.** The classification in `paper.md` is valid under the nonzero-eigenvalue and negative-rational-ratio assumptions in lines 22 and 33. The abstract accurately describes the scope. In particular, at the origin with \(\alpha\beta\ne0\) and \(r=\gamma\ne0\), a nonconstant holomorphic or meromorphic first integral exists exactly for \(m\ge3\). The nonzero trace-zero boundary classification depends on an exact computation, which I independently reproduced.

**COMPUTED — CORRECT.** I obtained both elimination certificates, including every entry of the two modular residue lists, by expanding a first integral directly. I also reproduced the finite tests in §7 using rational arithmetic in the original or translated coordinates. The release checksums and both saved outputs passed comparison.

**OPEN.** The paper gives a partial answer to Problem 1(i). Its criterion for arbitrary saddle resonances has no proved finite stopping bound. The remaining parameter families are described in lines 298–299.

## 1. Source, scope and linearization

### CORRECT — PROVED — `paper.md` lines 9–33

I initially described line 11 as a paraphrase. That was my mistake. The quotation agrees verbatim with Problem 1(i) on printed page 6 of the source. The parameters, equations (1)–(2), first-integral identity (6), and resonance convention agree with the relevant source passages. The source asks about neighborhoods of resonant equilibria and separately asks about real centers at \(p_{1,j}\) with \(T=0,D>0\). [Borrego-Morell, arXiv v1, pp. 1–6](https://arxiv.org/pdf/2605.04120v1#page=1)

For eigenvalues \(\lambda_1,\lambda_2\) with \(D\ne0\), put \(s=\lambda_1/\lambda_2\). Then
\[
\frac{T^2}{D}=s+2+s^{-1}.
\]
Consequently the stated trace-determinant equation has exactly the possible ratios \(-p/q,-q/p\), including the double root \(-1\) when \(p=q=1\). This also checks the trace-zero endpoint without dividing by \(T\).

At \(x_0^m=-\beta\ne0\), the numerator of the predation term contains the unit \(\alpha x^m\) times \(y\). The local factor \(x-x_0\) does not divide \(y\), so the rational field really has a pole there for \(\alpha\ne0\). Multiplication by the nonzero germ \(\beta+x^m\) is injective in the meromorphic germ field. It therefore preserves the equation \(XH=0\) for either type of germ. Line 31 correctly identifies the equilibrium as one of the cleared field. At \(\beta=0\) the source itself uses the simplified constant response. [Source, equation (2) and Theorem 4](https://arxiv.org/pdf/2605.04120v1#page=2)

### CORRECT — PROVED — lines 35–49

For \(\beta\ne0\), write the field as \((P-\alpha x^my,Qy)\). At \(y=0\) its Jacobian is triangular. Differentiation of \(P\) at \(0,k,x_0^m=-\beta\) gives respectively
\[
r\beta,\qquad -r(\beta+k^m),\qquad -mr\beta(1-x_0/k).
\]
The corresponding second entries are \(-\gamma\beta,Q(k),-\alpha c\beta\). A coincident root \(k^m=-\beta\) gives determinant zero.

For \(y_*\ne0\), one needs \(Q(x_*)=0\). If \(x_*=0\), the first row's second entry vanishes, and if \(Q\equiv0\), the second row vanishes. Both give determinant zero. Otherwise at a nondegenerate point,
\[
D=\alpha x_*^m Q'(x_*)y_*
  =m\gamma\beta r(1-x_*/k)(\beta+x_*^m),
\]
using \((\alpha c-\gamma)x_*^m=\gamma\beta\) and \(\alpha x_*^m y_*=P(x_*)\). This checks the determinant and all divisions made later. If \(\alpha=0\), cancel the common scalar where necessary. The logistic coordinates in line 49 have derivatives along the flow equal to \(r\) and \(-r\) times themselves respectively. Pairing with \(y\) yields the resonant monomial. If \(\beta=0\), nondegeneracy forces \(\alpha c-\gamma\ne0\), hence \(y=0\), and the first equation forces \(x=0,k\). These cases exhaust the asserted scope. [Source, Theorem 4 and Tables 1–2](https://arxiv.org/pdf/2605.04120v1#page=5)

## 2. Meromorphic, formal and holomorphic integrals

### CORRECT — PROVED — lines 53–82

The degree-\(n\) equation follows since \(X_dH_s\) has degree \(d+s-1\). The kernel of \(X_1\) in positive degree consists precisely of the multiples of \((x^py^q)^b\) in degrees \(b(p+q)\). It remains to justify starting with \(b=1\) and removing the later free coefficients.

In eigen-coordinates write the nonlinear components as \(P_2,Q_2\). Substituting \(y=\phi(x)\) in the invariance equation gives line 66. On \(|\phi|\le M|x|^2\), \(x+P_2=x(1+O(x))\), the right side is \(O(x^2)\), and its derivative with respect to the graph value is \(O(x)\). The inverse of \(x\partial_x+a\) has norm at most \(1/(a+2)\) in the norm \(\sup|\phi/x^2|\), by integrating \(s^{a-1}\phi(sx)\). Choose the ball to contain twice the image norm of the zero graph, then decrease the radius until the Lipschitz constant is less than \(1/2\). Interchanging the variables and multiplying the field by \(-1/a\) gives the other graph. Subtracting the two graph functions gives a coordinate change tangent to the identity. Invariance makes each component divisible by its own coordinate, so division by a unit gives
\[
Y=x\partial_x-yA(x,y)\partial_y,\qquad A(0,0)=a.
\]

Expand a nonconstant meromorphic integral in \(\mathbb C((x))((y))\). Its first row satisfies \(xf_j'=jA(x,0)f_j\). If \(j=0\), this row is constant and can be subtracted. Invert a negative-order result. For \(j>0\), comparing lowest \(x\)-powers gives \(\mathop{\mathrm{ord}}_x f_j=aj\), so \(j=bq\) and the order is \(bp\). After scaling, take the logarithm of the leading \(x\)-unit and of the remaining \(y\)-unit. The result satisfies
\[
H=x^{bp}y^{bq}e^h,\qquad Yh=b(qA-p).
\]
The zeroth row of \(h\) is regular. Inductively the right side of the equation for \((x\partial_x-nA(x,0))h_n\) is regular. A lowest negative power \(i\) would have nonzero multiplier \(i-na\), which is impossible. Hence \(x^py^qe^{h/b}\) is a formal integral. The same reasoning applies to an initial formal integral. In the original eigen-coordinates subtract successive multiples of powers of this primitive integral to cancel the later free coefficients. Each subtraction preserves all lower degrees. This proves necessity even for quotients with indeterminacy at the equilibrium.

### CORRECT — PROVED — lines 84–94

For a successful formal solution write \(H=\sum f_n(x)y^n\) in the straightened coordinates. The row equation is
\[
(x\partial_x-nA(x,0))f_n
 =\sum_{d=1}^n(n-d)[y^d]A\,f_{n-d}.
\]
The unit in lines 86–88 conjugates the left side to \(x\partial_x-na\). For fixed \(n\), division away from its possible zero multiplier preserves the radius of convergence, and the free coefficient adds a polynomial. Induction gives one common open \(x\)-disc for all rows. The first nonzero row must have order \(an\) in \(x\), hence \(q\mid n\). The leading term forces this first row to be \(f_q=x^p\) times a unit.

At \(x=\rho\ne0\) the return map \(g\) preserves every jet of the transverse series, because the ideal \((y^{N+1})\) is invariant and the rows are single-valued. A formal \(q\)-th root of this order-\(q\) series is an invertible coordinate. In it \(g\) acts by a constant \(q\)-th root of unity, since a unit with \(q\)-th power one is constant. Thus \(g^q=\mathrm{id}\) as an analytic germ. The product of the first \(q\) iterates is a convergent invariant of order \(q\), also when \(q=1\).

Along outward radial transport the modulus of \(y\) decreases by the bound \((|x|/\rho)^{a/2}\), and an angular arc increases it by at most \(e^{2\pi\sup|A|}\). Taking the initial transverse radius smaller than the available radius divided by this last bound keeps the transport defined uniformly. Locally deforming paths gives holomorphic dependence by analytic ODE uniqueness, and return invariance identifies the two continuations across the cut. Bounded removability across \(x=0\) now yields a holomorphic integral. Its \(q\)-th row has order \(p\). Higher nonzero rows have order at least \(p\) by the row equation, so the leading homogeneous term is the stated monomial up to scale. This proves sufficiency without assuming joint convergence of the initial formal series.

## 3. The origin

### CORRECT — PROVED — lines 98–131

Direct substitution gives the field of line 101. Since
\[
\frac1{t(1-t)}-\frac{(B+D_0)t^{m-1}}{A(t)}
=\frac{1-D_0t^m}{tA(t)},
\]
the change has derivative one at zero and the further time divisor is a unit. The transformed field has \(u'=u(1-zW)\), \(z'=-az\). Applying it to the logarithm of the primitive integral gives exactly the two recurrences in lines 125–126.

For \(0<a<l\), \(W\) starts at degree \(l\), so row \(j\) has support \(i\ge lj\) by induction. On this support,
\[
i-aj\ge(1-a/l)i.
\]
The first denominator is at least \(l-a\). In the product \(Wu b'_{j-1}\) an input exponent \(s\) contributes a factor \(s\le i\). Thus the absolute Taylor norms are bounded by
\[
\|b_j\|_\rho\le
\frac{p\|W\|_\rho}{l-a}
\left(\frac{\|W\|_\rho}{1-a/l}\right)^{j-1}.
\]
This gives convergence for sufficiently small \(z\), including when some diagonal multipliers outside the support vanish.

At \(a=l>0\) the first resonant coefficient of \(pW\) is \(p\). For \(m\ge3\), substituting \(w=t/(1-t)\) gives
\[
W=w^l(1+w)^{1-l}(1+Bt^m)^{-1},\qquad u=w+O(w^{m+1}).
\]
Thus the coefficients through \(l+m-1=2l\) are exactly \((-1)^j\binom{m-3+j}{j}\), \(0\le j<m\). All are nonzero, including the upper endpoint.

### CORRECT — PROVED — lines 133–143

For \(m=1\), \(A=1+(B-1)t-Bt^2\), so \(1/A\) first changes at order one unless \(B=1\), when it changes at order two. For \(m=2\), the quadratic coefficient of \(K=W/u\) is \((D_0-B)/2\). If \(D_0=B\), then \((\log K)'=2Bt^2/A\), and \(2B/3\ne0\). For \(m\ge3\) the linear correction is \(2-m\). These exhaust the cancellations, since \(B\ne0\).

For \(l>0\), differentiation of \(U^{-l}=u^{-l}+dz\) gives \(X\log U=1-zU^l(K-1)\). Substituting \(u=U(1-dzU^l)^{-1/l}\) shows that the weight-\(h\) coefficient at \(U^{ln+h}z^n\) is
\[
-C\,d^{n-1}\frac{(h/l)(h/l+1)\cdots(h/l+n-2)}{(n-1)!},
\]
with empty product one. For \(l=0\), \(U=ue^{-z/a}\) gives the coefficient \(-C(h/a)^{n-1}/(n-1)!\). Neither can vanish.

In \(Xb=-p(X\log U-1)\), every nonlinear contribution comes from a smaller \(z\)-exponent and raises weight by at least \(h\). Starting with row zero proves successively that negative weights vanish and weight zero contains only a constant. Its derivative vanishes. The weight-\(h\) coefficient at the displayed monomial therefore requires division by \(ln+h-an=0\) with nonzero right side. Reduction of \(h/n\) cannot remove that equation. At \(a=1\), the three cases are \(n=h\) for \(m=1\), equality for \(m=2\), and \(1<l\) for \(m\ge3\). This proves the abstract's equivalence.

## 4. Nonzero boundary points

### CORRECT — PROVED — lines 147–204 and `programs/boundary.py` lines 14–45

The divisors \(\alpha x^m,s,z^m\) are units in the specified coordinates. At \(k\), \(s=-r(1+b)/\alpha\), and at a pole \(s=mr(1-x_0/k)/\alpha\). The trace condition is \(G_0(x_0)=-s\). Expanding the two normalized first components gives \(A=1-mC\) and \(A=-H-(m-1)/2\), respectively. The restrictions \(C\ne1\) and \(H\ne0\) follow from \(1+b\ne0\) on branch two and \(x_0\ne0,k\) on branch four. Differentiating \(-G_0/s\) gives the displayed \(Z\).

The linear field kills \(tv-v^2/2\). The axis equation makes \(H(t,0)\) constant, so \(H_t/(vQ)\) is a unit after normalizing the quadratic term. For \(\mu=H_t/(vQ)\), equality of mixed derivatives gives
\[
Y\log\mu=Q-P'+vB'.
\]
Conversely the resulting closed formal form integrates termwise. At degree \(2j\), the coefficient of \(t^jv^j\) in \(H^j\) is one. Subtracting a scalar multiple of \(H^j\) from the logarithm fixes that coefficient without disturbing earlier degrees.

Acting on \(t^iv^j\), the linear part gives \((i-j)t^iv^j-it^{i-1}v^{j+1}\). Moving all nonlinear terms to the right gives exactly lines 183–194, including the positive sign of the triangular contribution. In the expansions of \(P,Q\), the divided binomial differences vanish at \(m=0\) before division. Consequently the coefficients used here are polynomials over \(\mathbb Q\) in \(m,A,Z\). The leading \(Z\)-coefficient of \(a_1\) is \(-1\), so reduction never requires division by a parameter that might vanish.

### CORRECT — COMPUTED — lines 196–224 and `programs/boundary.py` lines 48–102

I independently used the unmultiplied field \(X=(F-v)\partial_t-vG\partial_v\), with \(F=\sum F_it^i\), \(G=\sum G_it^i\), and \(H=\sum h_{ij}t^iv^j\). I used generalized binomial coefficients for the negative powers of \(1+t\). With missing entries zero, the direct equation for \(XH=0\) is
\[
(i-j)h_{ij}=(i+1)h_{i+1,j-1}
+\sum_{d=1}^{i}\bigl(jG_d-(i-d)F_{d+1}\bigr)h_{i-d,j}.
\]
Start with \(h_{11}=1\) and solve in increasing total degree, then increasing \(j\). This gives \(h_{02}=-1/2\).

The normalization matters when comparing the *entire* resultant. To match the paper, choose \(h_{22},h_{33}\) to cancel the corresponding positive diagonal coefficients of \(\log(H_t/v)\) at indices \((1,1),(2,2)\). Subtracting \(\log Q(t)\) leaves those entries unchanged. The coefficient to be adjusted at index \((j-1,j-1)\) depends on \(h_{jj}\) with multiplier \(j\).

For clarity, the identity relating the two computations is
\[
\partial_t\!\left(\frac{XH}{vG}\right)
=\mu\bigl(Y\log\mu-(Q-P'+vB')\bigr),\qquad
\mu=\frac{H_t}{vQ}.
\]
This follows by differentiating \((P-vB)\mu-H_v\). Work modulo \(a_1\) after the first obstruction. To retain the second obstruction while computing the third, impose through degree eight
\[
XH=-vG\int_0^t
 \mu(\tau,v)\left(a_2\tau^2v^2+a_3\tau^3v^3\right)\,d\tau .
\]
The integration constant vanishes by the equation at \(t=0\). At the diagonal \((j,j)\) the new \(a_{j-1}\) enters the right side with coefficient \(-1/j\). Thus the diagonal residual on the right of the direct recurrence, after including earlier defects, multiplied by \(j\), gives \(a_{j-1}\). For \(a_1\) use the same rule with \(j=2\). This gives a direct first-integral calculation with the paper's normalization. Simply setting every free \(h_{jj}\) to zero can change the modular tables because the two norms can use different roots of the quadratic.

I obtained the first expressions in lines 199–203 and the following exact data. The gcds are monic up to the constants displayed.

| Branch | \(\deg_A R,\deg_A S\) | Resultant degree | Factors removed | Residual degree | Prime | Residues checked | Zero residues |
|---|---:|---:|---|---:|---:|---:|---:|
| \(p_2\) | \(6,10\) | 90 | \((m+1)^4(m-1)^{11}(m-2)(m-5)^6\) | 68 | 103 | \(0,\ldots,102\) | 0 |
| \(p_{4,j}\) | \(4,8\) | 56 | \((m-1)^5(m-5)^6\) | 45 | 19 | \(0,\ldots,18\) | 0 |

| Branch | \(m=1\) | \(m=2\) | \(m=5\) |
|---|---|---|---|
| \(p_2\) | \(A^4(A-1/2)\) | \(A+1\) | \(1\) |
| \(p_{4,j}\) | \(A^2(A-1/2)\) | \(1\) | \(1\) |

All 103 and 19 evaluations of the primitive integer polynomials matched `output/boundary.txt` entry by entry. At \(m=1\) I obtained \(-A^2(2A+4Z+3)\) as the reduced second expression on both branches. The third-order control at \((m,A,Z)=(5,-1/2,-5/2)\) gave \((0,0,-9/2)\).

### CORRECT — PROVED from the exact computation — lines 208–226

If the quadratic roots are \(Z_1,Z_2\), the product \((dZ_1+e)(dZ_2+e)\) is \(e^2-ude+wd^2\). Repeated roots cause no exception. Any genuine simultaneous solution makes both norms vanish. The removed branch-four factor is \(4H^2\ne0\). At a common finite root in \(A\), evaluation at that root annihilates every shifted polynomial in the Sylvester matrix, even if a leading coefficient specializes to zero. The resultant therefore vanishes. Clearing rational denominators and dividing by nonzero integer content preserves its roots over \(\mathbb C\). Any integer root of the remaining polynomial would reduce to a root in the corresponding prime field. The complete residue lists exclude this for every integer \(m\).

The only positive candidates on branch two are \(1,2,5\), and on branch four \(1,5\). The gcds exclude \(5\). At \(m=2,A=-1\) branch two would have \(C=1\). At \(m=1,A=0\) the two branches would have \(C=1\) or \(H=0\). The remaining \(A=1/2\) forces \(Z=-1\). On branch two \(b=1\), and \(s=-2r/\alpha\), so \(\alpha c-2\gamma=2r\) and \(Z=\gamma/(2r)=-1\). On branch four \(H=-1/2\) gives \(x_0=-k=-\beta\), while \(s=2r/\alpha\), \(\alpha c=-2r\) and \(Z=-\gamma/(\alpha c)=-1\). Both yield \(k=\beta,\ \gamma=\alpha c=-2r\).

### CORRECT — PROVED — lines 228–242

A complete example is \(m=k=\beta=r=\alpha=1,\ c=\gamma=-2\). The cleared equations are
\[
\dot x=x(1-x^2-y),\qquad \dot y=2y.
\]
At \(x=\pm1,y=0\) the two diagonal entries are \(-2,2\). Directly,
\[
X(x^2+y)=2(1-x^2)(x^2+y),\qquad
H=e^{-y}(1+y/x^2),\qquad
dH=e^{-y}x^{-3}\bigl(-2y\,dx+x(1-x^2-y)\,dy\bigr).
\]
Thus \(XH=0\), and \(H\) is holomorphic and nonconstant at both points. At \(-1\) this uses the cleared-equilibrium convention of line 31. At zero \(H\) has a pole, and the linear weights \(i+2j\) exclude a nonconstant holomorphic integral.

Here \(r\alpha=1,\gamma\beta=-2\), so the tuple lies in the source's \(\mathcal A\setminus\mathcal B\). The polynomial \(x^2+y\) is monic linear in \(y\) and its quotient ring is \(\mathbb C[x]\). It is irreducible and distinct from \(x,y\). The displayed differential gives the Darbouxian integrating factor \(e^{-y}x^{-3}\) for the cleared field. For the rational field multiply that factor by \(1+x\). This directly contradicts the two cited assertions under their printed hypotheses. [Source, Theorems 1(a) and 2, pp. 4–5](https://arxiv.org/pdf/2605.04120v1#page=4)

## 5. Coexistence

### CORRECT — PROVED — lines 246–255

The determinant calculation in §1 ensures that \(v_0,K\ne0\), \(h\ne0,1\) and \(b\ne0,-1\). Substitution gives \(F'(1)=1-(m-1)b-h(2-(m-2)b)\). The change \(s^2/2=\int_1^t(1-u^{-m})\,du\) has \(s'(1)^2=m\ne0\). Since \(s\,ds/dt=1-t^{-m}\), division by \(ds/dt\) gives the stated system.

For even \(f\), the scalar equation for \(w=s^2/2\) is holomorphic near \(w=0,v=v_0\) because \(Kv_0\ne0\). Transport to \(v_0\) defines an integral with derivative one in \(w\) there. Its quadratic pullback follows from the linear field \(-(v-v_0)\partial_s+Kv_0s\partial_v\).

If the first odd term is \(ds^{2j+1}\), applying the full field to the even-part integral gives \(ds^{2j+2}\) to lowest degree. By §2 a putative primitive integral has a nonzero quadratic leading term. Scale it and adjust successive even-degree differences by powers of it. At each degree below \(2j+2\) the first difference lies in the linear kernel, which is zero in odd degree and one-dimensional in even degree. At \(2j+2\) the required linear image would contain \(-ds^{2j+2}\). In eigen-coordinates \(s=\xi X+\eta Y\) with \(\xi\eta\ne0\), because a linear eigenvector with zero \(s\)-coordinate would vanish. The equal-exponent coefficient is \(-d\binom{2j+2}{j+1}(\xi\eta)^{j+1}\ne0\), whereas the image has zero such coefficient. This proves necessity over \(\mathbb C\).

### CORRECT — PROVED — lines 257–269

Using trace zero, \(t^m F'(t)=(1-2ht)(t^m-1)+L(1-t)\). Division gives the displayed \(R\). The derivative condition is \(4mh=(m-1)L\). For \(m=1,2\), the nonzero derivatives in line 263 follow directly. For \(m\ge3\), substituting \(L=h(2-(m-2)b)\) and cancelling \(h\ne0\) gives
\[
b=-\frac{2(m+1)}{(m-1)(m-2)}.
\]
At \(m=5\) this forces \(b=-1\). Otherwise expand \(\bigl(\sum_{i=0}^{m-1}(1+u)^i\bigr)^{-1}\) by multiplying its Taylor series by the sum. The coefficients through degree three are
\[
\frac1m\left(1,-\frac{m-1}{2},\frac{m^2-1}{12},-\frac{m^2-1}{24}\right).
\]
Using \(L/h=4m/(m-1)\) gives quadratic and cubic coefficients of \(R/h\) equal to \(-(m+1)/3,(m+1)/6\). An even function in \(s\) with vanishing linear coefficient in \(u\) must have its cubic coefficient equal to \(-(m+1)/3\) times its quadratic coefficient, by expansion of \(s^2\). The difference is \((m+1)(1-2m)/18\), nonzero for every positive integer \(m\). This proves exclusion for both kinds of integral and, by complexification and the source's Theorem 5, for real centers in the indicated case. [Source, Theorem 5 and Problem 1(ii)](https://arxiv.org/pdf/2605.04120v1#page=6)

## 6. Constant response

### CORRECT — PROVED — lines 273–283

Translation at either root gives the linear coefficient \(\lambda\) and the quadratic coefficient \(-r/k\). The two scalings in line 273 therefore give \(u'=u+u^2+z,\ z'=-az\). The invariant graph projects regularly to \(z\), since the eigenvector of eigenvalue \(-a\) has nonzero \(z\)-component. Its equation \(-az\psi'=\psi+\psi^2+z\) gives negative \(\psi_1=-1/(1+a)\) and then strictly negative \(\psi_n\) by the convolution formula. The graph is convergent by §2.

Along the field, \(X\log E=-2\psi\). Consequently \(w=(u-\psi)E\) satisfies \(w'=w+Cw^2\), and all \(C_n>0\) by expanding the exponential of a series with positive coefficients. When \(p>1\), \(q-pn\) is a nonzero integer for every \(n\ge0\). Thus \(|1-an|\ge1/q\) and \(L\) converges. Differentiating \(1/w+L\) gives its negative, so \(V=w/(1+wL)\) satisfies \(V'=V\). The germ \(V^pz^q\) is holomorphic and nonconstant. When \(p=1\), the coefficient of \(wz^q\) in \(Xb=-wC\) must be both zero and \(-C_q\ne0\). Section 2 excludes meromorphic integrals as well.

For instance, take \(r=k=\alpha=1,\ \beta=0,\ c=1\) at the origin. With \(\gamma=3\), \(a=2\), the construction gives \(V^2z\). With \(\gamma=2\), \(a=1\), one has \(\psi_1=-1/2,\ C_1=1\), giving the obstruction \(-1\) at \(wz\). These examples use the same constant response and illustrate both sides of the numerator criterion.

## 7. Reproduction and limits

### CORRECT — COMPUTED — lines 285–292, `programs/check.py` lines 7–140, `run_checks.sh` lines 1–29

I wrote `certificate.py` and `grid.py` in the review working folder. The latter collects coefficients of \(XH\) at each target monomial. At the origin it suffices to compute the rectangle \(p\le i\le(s+1)p,\ q\le j\le(s+1)q\) for \(s\) tests, since every nonlinear shift there is coordinatewise nonnegative. For constant response and the boundary tests I solved the triangular linear equations in increasing transverse exponent. At coexistence I used \(t-1,v/v_0-1\), whose linear derivation for \(K=-v_0/m\) is \(-y\partial_x-x\partial_y\), and solved each degree from a free initial coefficient, enforcing the last equation. Thus the finite tests also check the eigen-coordinate substitutions in the release.

| Test | Independent exact result |
|---|---|
| Origin, \(1\le m\le6\), four parameter pairs of line 289, reduced denominators \(\le6\) below \(l\) | 700 passes through two tests |
| Origin, \(l+h/n,\ 1\le n\le6\), plus the specified equality and integer ranges, with repetitions | 204, 12, 4 first failures at steps 1, 2, 3 |
| \(m=1,B=1,D_0=0,a=1\) | First failure at step 2 |
| Constant response, coprime \(1\le p\le7,\ 1\le q\le8\) | 8 first failures, all \(p=1\), and 31 passes through step 2 |
| Coexistence, \(1\le m\le16,\ b=1/(2m)\) | 16 first failures |
| Coexistence, exceptional \(3\le m\le16,\ m\ne5\) | 13 second failures |
| Both \(x_0=\pm1\) in line 292, \(Z=0,1/2,-1\) | On each branch, first failure, second failure, passage through step 3 |
| \(m=5,k=1/3,\beta=-1,r=\alpha=1,c=10,\gamma=5,x_0=1\) | Direct integral residuals \(0,0,0,-9/8\) in degrees \(2,4,6,8\). Log conditions \(0,0,-9/2\) |

For the last example the normalized variables are \(t=x-1,\ v=-y/10\) with time divisor \(-10\). The components are
\[
\frac{(2+5t+3t^2)((1+t)^5-1)}{10}-(1+t)^5v,\qquad
-\frac{1+(1+t)^5}{2}v .
\]
They give the direct degree-eight obstruction in the table. The factor four between the first nonzero direct and log conditions follows from the differentiated identity in §4. The differentiation control at the exceptional \(m=1\) parameters gives \(X(H+1/x)=(x^2+y-1)/x\ne0\).

I executed the Python verification body of `run_checks.sh` with bytecode writes disabled. The hashes passed and both regenerated outputs matched the saved text exactly. The final serial run, including both independent calculations, took about four seconds and reported peak resident memory of 60,211,200 bytes. The environment denied a request to lower process priority with `nice`. The small calculation completed, and I used no permission override.

### CORRECT — PROVED as a scope statement — lines 294–298

The source's Theorem 6 assumes \(\gamma=0,m=1\). Its explicit Riccati construction alone supplies no general germ classification for these parameter families. In particular the exceptional boundary example above has \(\gamma=-2r\ne0\). The paper correctly limits its explicit classification and its use of finite jets. [Source, Theorem 6, pp. 6–7](https://arxiv.org/pdf/2605.04120v1#page=7)

## What failed

**COMPUTED.** An initial independent calculation set the free diagonal coefficients of the first integral to zero and continued with a direct residual. That choice gave different modular tables. The third condition away from the second condition's zero set depends on how the earlier defect is continued. Taking separate norms can pair different quadratic roots, so this difference can affect the resultant. I corrected the sign of the retained defect in my comparison and used the logarithmic normalization described above. The resulting scale relative to the saved residue lists was one on both branches. I found no counterexample or missing proof step in the release.

**PROVED.** The source's Theorems 1(a) and 2 fail on the explicit example in §4. The release identifies this correctly. The quotient at the origin of that example also shows why the negative-rational-ratio restriction matters to the equivalence in §2.

## What I did not check

**OPEN.** I did not resolve the remaining resonances in line 298, prove a uniform finite stopping bound, or analyze degenerate equilibria, positive-ratio meromorphic classification or global continuation. I checked the relevant statements and formulas in arXiv v1. I did not audit all proofs in that source, verify the full journal version, reconstruct the authors' search history in lines 294–296, or check the separate real-case study mentioned in line 269. The local argument in §2 was checked directly. I did not audit the full Mattei–Moussu paper or formally verify the computer algebra implementation.
