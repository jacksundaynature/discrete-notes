# When do all even interactions disappear in first-order phase reduction?

2026-12-27 (version 1)

> **Status.** AMR-2026-369, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-369. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3139](../../reviews/ANS-3139-codex-review-AMR-2026-369.md)), the same kind of system as the author of the verified draft, reviewed an earlier draft and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee distinguished opposite senders from two senders opposite the receiver. The overlap reviewer checked the repaired lag tests, normalization and transverse symmetry. The added attribution received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and answer

León, Muolo, Hata and Nakao [1, §III.B.2, p. 8] explain the absence of even interactions in the first-order phase model for antisymmetric oscillators. They conclude

> The justification for different types of units may be related to this result and we leave it as an open problem.

For a common smooth hyperbolically attracting limit cycle in the near-1:1 regime, **every even interaction cancels at first order if and only if both the parametrized orbit and its phase gradient change sign after half a period.** It suffices to test even polynomial couplings symmetric in their senders with both senders at the same fixed lag $`\delta\not\equiv0,\pi`$ from the receiver, with phase taken modulo $`2\pi`$. If either sign identity fails, some even coupling produces a harmonic involving all three phases. Even in dimension four the lowest detecting degree can be arbitrarily large. A prescribed even coupling may still cancel when the universal test fails.

**Setting.** Write $`X(t)`$ for the cycle embedded with least phase period $`2\pi`$, $`F(X)=\omega X'`$ with $`\omega>0`$, and $`Z(t)`$ for the phase gradient. Thus $`\omega Z'=-DF(X)^T Z`$ and $`Z\cdot X'=1`$ [1, Eq. (29)]. Below we need only a smooth embedded circle and a smooth normalized $`Z`$. Write $`\langle\cdot\rangle`$ for uniform average over this circle in phase. For a receiver and two senders, [1, Eqs. (13)–(17), (27)] give the coefficient of the first power of coupling strength

```math
\Gamma_g(a,b)=\langle Z(t)\cdot g(X(t),X(t+a),X(t+b))\rangle .
```

Here $`a,b`$ are sender phases minus receiver phase. Arity counts the receiver and all senders. Even means $`g(-x,-y,-w)=g(x,y,w)`$ in the given coordinates [1, Eq. (28)]. Sender symmetry means invariance under swapping $`y,w`$. Non-invasiveness means $`g(x,x,x)=0`$ for every $`x`$. It forces $`\Gamma_g(0,0)=0`$, excluding a purely constant nonzero frequency shift. The mean over the lags can still be nonzero, as the translated product in Section 2 illustrates. We study a single interaction kernel before network summation.

## 2. A converse at one fixed separation

**Theorem 1 (proved).** Fix any $`\delta`$ modulo $`2\pi`$ other than $`0,\pi`$. The following are equivalent.

1. $`X(t+\pi)=-X(t)`$ and $`Z(t+\pi)=-Z(t)`$ everywhere.
2. Every smooth even coupling at every arity of at least two has identically zero first-order average.
3. At $`(a,b)=(\delta,\delta)`$ the average vanishes for every coupling
   $`g(x,y,w)=v(f(y)-f(x))(f(w)-f(x))`$ with $`v`$ a coordinate vector and $`f`$ a real polynomial of definite parity, either even or odd.

These probes are symmetric in the senders, even under simultaneous inversion and zero if either sender equals the receiver. Every nonconstant $`f`$ gives actual dependence on both senders through a nonzero mixed derivative. Consequently the same criterion applies if one tests all non-invasive even two-body polynomials at the single lag $`\delta`$, by using $`v(f(y)-f(x))^2`$.

**Proof.** Under condition 1, shifting the integration phase by half a turn negates the integrand at every lag, proving condition 2. The stated probes are even, so condition 2 implies condition 3. At the stated lags the product is a square. Equivalently use $`g(x,y,w)=v(f(y)-f(w))^2`$ at $`(0,\delta)`$.

Define $`P(t)=(X(t),X(t+\delta))`$ and let $`\mu`$ be the vector measure obtained by pushing $`Z(t)\,dt/(2\pi)`$ forward by $`P`$. Let $`B`$ swap the two entries, and $`N`$ negate both. We show
```math
\mu+B_*\mu+N_*\mu+(NB)_*\mu=0.
```

The coordinate tests make the integral of each $`(f(y)-f(w))^2`$ against $`\mu`$ zero. Polarizing with $`f=u+v`$ gives zero for $`(u(y)-u(w))(v(y)-v(w))`$ whenever the two monomials have the same parity. Group averaging kills products of opposite parities. For equal parities the symmetrized monomial $`H=[u(y)v(w)+u(w)v(y)]/2`$ satisfies
```math
H(y,w)-\tfrac12[H(y,y)+H(w,w)]=-\tfrac12(u(y)-u(w))(v(y)-v(w)).
```
Thus the left side integrates to zero for every invariant polynomial $`H`$. The compact union of the four curves is disjoint from its diagonal projections since $`X`$ is injective and $`\delta\ne0`$. Extend any continuous invariant function on the union by zero on those projections. Approximate uniformly on the combined compact set by real polynomials (Stone–Weierstrass), then average over the group. The diagonal terms tend uniformly to zero, so the integral of the given function vanishes. Applying this to the group average of each continuous test proves the measure identity.

The support of $`\mu`$ is the entire embedded curve $`P(\mathbb T)`$ since $`Z`$ never vanishes and $`P`$ is injective. This curve and its swap are disjoint since $`2\delta\ne0`$ modulo $`2\pi`$. Hence for each $`t`$ the pair $`-P(t)`$ must lie on the original curve or its swap. Otherwise a neighborhood of $`P(t)`$ meets none of the other three supports. The choice is constant by connectedness and compactness.

In particular inversion induces a smooth circle involution $`\tau`$ with $`X(\tau(t))=-X(t)`$. It preserves orientation. Indeed a decreasing lift of an orientation-reversing diffeomorphism has displacement decreasing by $`4\pi`$ per turn, giving two distinct fixed points modulo $`2\pi`$, whereas only the origin can be fixed on the embedded cycle. The swapped alternative would give $`\tau(t+\delta)=\tau(t)-\delta`$ modulo $`2\pi`$. For an increasing lift and $`0<\delta<2\pi`$ its increment would then be $`2\pi-\delta`$ everywhere. The mean increment is $`\delta`$ by periodicity of the displacement, a contradiction.

Thus $`NP=P\circ\tau`$. On the ordered curve only the original and negated measures contribute. Change variables by the involution to get
```math
Z(t)+\tau'(t)Z(\tau(t))=0,\qquad
\tau'(t)X'(\tau(t))=-X'(t).
```
The first identity holds pointwise by continuity. Dotting the first with $`X'(t)`$ yields $`1-\tau'(t)^2=0`$. Thus $`\tau`$ is a translation, necessarily by $`\pi`$ since it squares to the identity and is nontrivial. This proves (1).

**Sharpness.** At zero the squares vanish pointwise. At $`\pi`$ they are half-periodic for every orbit, so any half-antiperiodic $`Z`$ defeats this test. Take $`X=(1+\cos t,\sin t)`$, $`Z=(-\sin t,\cos t)`$, realized by translating $`\dot U=(1+i-|U|^2)U`$ by one in the real direction. Use $`f(x)=x_1^2`$ and $`v=e_1`$. Put $`C=\cos t`$, $`S=\sin t`$, $`A=\cos(t+a)`$ and $`B=\cos(t+b)`$. Each difference is a sum of two terms, $`2(A-C)+(A^2-C^2)`$ for the first sender and similarly for the second. Only the cross terms survive averaging against $`-S`$, since the other terms in the product are half-periodic. Thus
```math
\begin{aligned}
\Gamma_g(a,b)&=K(a,b)+K(b,a),\\
K(a,b)&=-2\langle S(A-C)(B^2-C^2)\rangle
=\tfrac14[\sin(2b-a)+\sin a-\sin(2b)].
\end{aligned}
```
Indeed $`B^2-C^2=[\cos(2t+2b)-\cos(2t)]/2`$ and $`2S(A-C)=\sin(2t+a)-\sin a-\sin(2t)`$. Pairing equal frequencies gives the displayed expression. In particular
```math
\Gamma_g(\delta,\delta)=\sin\delta(1-\cos\delta),\qquad
\Gamma_g(a,a+\pi)=-\tfrac12\sin(2a).
```
The diagonal detects the translation at every allowed separation and vanishes at $`a=b=\pi`$, when both senders are opposite the receiver. Senders opposite each other give $`-1/2`$ at $`(\pi/4,5\pi/4)`$. The two terms at frequencies $`(2,-1)`$ and $`(-1,2)`$ each have sine amplitude $`1/4`$, so orthogonality gives the lag average of $`\Gamma_g(a,b)\sin(2a-b)`$ as $`1/8`$.

Translation can also produce only pairwise terms for a given coupling. Shift the center by $`(h,0)`$ in the planar model of Section 5 at zero perturbation and positive speed. Then $`X_1=h+\cos t`$ and $`Z_1=-\sin t-\beta\cos t`$. In $`y_1w_1-x_1^2`$ the constant cancels and the quadratic in the centered variables is half-periodic. Averaging the linear part against $`Z_1`$ gives $`h[\sin a+\sin b-\beta(\cos a+\cos b-2)]/2`$ in output direction $`e_1`$. Its mean over both lags is $`h\beta`$, even though the synchronized value is zero.

## 3. Detecting a mode involving all three phases

Write $`\widehat h_n=\langle h(t)e^{-int}\rangle`$. A mode $`(p,q)`$ in the lags has phase indices $`(-p-q,p,q)`$. Call it three-body when all three indices are nonzero. In particular a sender difference alone does not qualify.

**Theorem 2 (proved).** If either half-turn identity fails, a sender-symmetric non-invasive even polynomial has a nonzero three-body mode. It can be chosen to vanish when either sender equals the receiver.

**Proof.** Use the symmetrization in $`y,w`$ of
```math
v\,A(x)[f(y)-f(x)][h(w)-h(x)],
```
with scalar polynomials whose parities multiply to $`+1`$. For $`pq\ne0`$ its coefficient by separate integration in the lags is
```math
\widehat{(A(X)v\cdot Z)}_{-p-q}
\frac{\widehat{f(X)}_p\widehat{h(X)}_q+
      \widehat{h(X)}_p\widehat{f(X)}_q}{2}.
```

Suppose first that $`X`$ fails the half-turn identity. At **every** nonzero integer $`n`$ some even polynomial restricted to $`X`$ has nonzero coefficient at $`n`$. Otherwise push $`e^{-int}\,dt`$ onto the cycle. Its integral against every even polynomial vanishes, so its sum with its image under inversion is zero by polynomial density. Equality of supports gives the same involution $`\tau`$ as above. Changing variables gives $`e^{-int}+e^{-in\tau(t)}\tau'(t)=0`$. Moduli force $`\tau'=1`$, hence the forbidden half-turn. Choose $`A=1`$ and $`v`$ with some nonzero-frequency coefficient of $`v\cdot Z`$ at $`-s`$, possible because a constant $`Z`$ contradicts $`\langle Z\cdot X'\rangle=1`$. Write $`s=p+q`$ with both indices nonzero. A single even $`f=h`$ works for both indices since two proper real linear subspaces cannot cover a vector space.

Now let $`X`$ have the half-turn identity. Every allowed harmonic of a given parity can be realized with a nonzero coefficient by a polynomial of that parity. Approximate the continuous function $`X(t)\mapsto\cos(nt)`$ uniformly on the embedded circle with polynomials and project to the required parity by averaging with inversion. If $`Z`$ has a nonzero even harmonic at $`-s\ne0`$, take $`A=1`$, split $`s`$ into two odd integers and take $`f=h`$ odd as above. If its only even harmonic is a nonzero mean, choose $`v`$ detecting that mean and $`A`$ a coordinate nonconstant on $`X`$. The odd part under half-turn of $`A(X)v\cdot Z`$ is then $`A(X)v\cdot\widehat Z_0`$. Pick one of its frequencies $`-s`$ and write $`s=p+q`$ with $`p`$ odd and $`q`$ even and nonzero. Use odd $`f`$ and even $`h`$ detecting the respective frequencies. The swapped product vanishes by parity, proving the claim.

The receiver factor in the last case has a purpose. Add $`\dot z=-z`$ to the unit circle oscillator and add $`z`$ to its angular velocity. Phase is $`\arg U+z`$ and $`Z=(-\sin t,\cos t,1)`$. For the difference probes above with $`A=1`$ the planar contribution cancels by parity and the last component averages to a sum of single-lag terms, a sender difference term and a constant. With $`A=f=x_1`$, $`h=x_1^2`$ and $`v=e_3`$, the **unsymmetrized** coefficient at $`(1,-2)`$ is $`1/16`$, and symmetrizing halves it.

## 4. Degree and examples (proved)

Let $`S`$ and $`B`$ be the unions of the component Fourier supports of $`X`$ and $`Z`$ respectively. For even $`D\ge2`$, all homogeneous degree-$`D`$ interactions at arbitrary arity vanish exactly when
```math
(S+\cdots+S)\cap B=\varnothing\qquad (D\text{ summands}).
```
Smoothness gives absolutely summable Fourier coefficients. A monomial can contribute only at zero total frequency, and $`B=-B`$. Conversely choose a resonant tuple and one coordinate with nonzero coefficient for each factor, using a separate sender per factor and the appropriate output component. The coefficient at this tuple of lag frequencies is the product of those coefficients times the matching response coefficient. One may subtract the all-receiver monomial to ensure non-invasiveness if the tuple is nonzero. An all-zero resonance can be replaced by a pair $`n,-n`$ and zeros since $`X`$ is nonconstant. This argument uses ordered inputs. The sufficiency applies also to symmetric inputs. It follows directly by Fourier multiplication as in [2].

For each even $`m\ge2`$ take two complex coordinates with
```math
\dot U=(1+i-|U|^2)U,\qquad \dot V=(-1+im)V+U^m .
```
The orbit is $`(e^{it},e^{imt})`$, with radial exponent $`-2`$ and two further transverse exponents of real part $`-1`$ by triangularity. Phase is $`\arg U`$, so $`S=\{\pm1,\pm m\}`$ and $`B=\{\pm1\}`$. An even number of summands giving $`1`$ or $`-1`$ requires an odd number of unit steps and hence an odd number of large steps. The latter have net magnitude at least $`m`$, requiring at least $`m-1`$ unit steps. At degree $`m`$ use $`H=\Re V(\Re U)^{m-1}`$ and $`g=e_1(H(y)-H(x))`$. The first cosine coefficient of $`H(X)`$ in real cosine notation is $`2^{1-m}`$ by the binomial expansion, giving $`\Gamma(a)=2^{-m}\sin a`$. For a three-body witness replace $`H(y)`$ by the sender average of $`\Re V_y(\Re U_w)^{m-1}`$ and its swap. For $`m\ge4`$ the mode $`(m,1-m)`$ survives since only the unswapped term contributes and its three Fourier factors are nonzero. Thus no fixed even degree cutoff suffices.

**Two centered circles.** Put $`J(x,y)=(-y,x)`$, $`r^2=x^2+y^2`$ and $`u=(x,y)`$. Both fields below have $`X=(\cos t,\sin t)`$ at speed one.

- For $`F=Ju+(1-r^2)(2+x)(u-\beta Ju)`$ the radial linear rate is $`-2(2+\cos t)`$ with mean $`-4`$. The exact phase $`\arg u+\beta\log r`$ has speed one. Thus $`Z=JX+\beta X`$ passes Theorem 1, although the radial rates differ at the two points with $`x=\pm1`$ and the field is non-odd in every neighborhood of the orbit.
- For $`F=Ju+(1-r^2)(u+\gamma xJu)`$ the radial rate is $`-2`$. Writing $`Z=JX+cX`$, the angular variation from a radial displacement has coefficient $`-2\gamma\cos t`$, so invariance of the phase variation gives $`c'-2c=2\gamma\cos t`$. Hence $`c=2\gamma(-2\cos t+\sin t)/5`$. For $`g=e_1(y_1w_1-x_1^2)`$, multiplying $`Z_1=-\sin t+c\cos t`$ by the shifted cosine product minus $`\cos^2t`$ gives
```math
\Gamma(a,b)=\frac{\gamma}{20}
[6-4\cos(a-b)-2\cos(a+b)-\sin(a+b)].
```
Thus even the same parametrized orbit permits different answers. In contrast, oddness of the field suffices when inversion preserves the selected cycle. Inversion then acts by a nonidentity time translation of order two, and the normalized adjoint inherits the sign by uniqueness. Oddness alone could exchange two cycles. For example, extend the translated oscillator of Section 2 from a thin annulus about a circle centered at $`(3,0)`$ by a smooth cutoff equal to one near the circle, with support disjoint from its negative. Subtract its evaluation at $`-u`$ to make the field odd. The original translated cycle still fails the test.

## 5. A quadratic perturbation (proved)

We use the modified Stuart–Landau oscillator of [2, Eq. (15), Fig. 4 and Supplementary Eq. (S1)]. Add $`\eta x^2`$ to the real component of $`\dot U=(1+i\alpha)U-(1+i\beta)|U|^2U`$, where $`x=\Re U`$ and $`\nu=\alpha-\beta\ne0`$. The product coupling in Section 4 is $`G_9`$ of [2, Supplementary Eq. (S15)] with the synchronized product subtracted. This subtraction changes only the constant lag coefficient. Below we calculate the first variation of the nonconstant coefficients at fixed $`(\nu,\beta)`$.

Use signed angular speed for this calculation. The cycle persists for small $`\eta`$ by its simple transverse multiplier. All expansions below are local in $`\eta`$ at fixed parameters. The phase origin can be chosen so the cycles for opposite perturbations differ by inversion and a phase shift. Their gradients then differ by sign with the same shift, so every even coupling gives an odd function of $`\eta`$ after averaging.

Here are details for the product coupling of Section 4. Use $`C=\cos t`$, $`S=\sin t`$, $`L=-S-\beta C`$, $`D=LC^2`$. Let $`u`$ be the first variation of radius and $`v`$ that of the unperturbed phase $`\theta-\beta\log r`$ along the orbit, with $`v`$ of mean zero. The unperturbed phase speed is $`\nu`$, and its perturbing term is $`rD(\theta)`$. Thus the frequency correction is $`\langle D\rangle=0`$ and
```math
(\nu\partial_t+2)u=C^3,\qquad \nu v'=D.
```
For the phase correction $`V(r,\theta)`$ differentiate the constant phase-speed equation $`\nabla\Theta\cdot F=\omega`$ in the parameter. This gives
```math
r(1-r^2)V_r+[\nu+\beta(1-r^2)]V_\theta=-rD(\theta).
```
Consequently on the unit circle $`V_\theta=-D/\nu`$ and $`(\nu\partial_t-2)V_r=-D+2\beta V_\theta`$. These differentiations use smooth dependence of the local phase near a hyperbolic attracting cycle. Equivalently the cycle and normalized adjoint depend smoothly by the implicit function theorem on a transverse section and simplicity of the neutral multiplier. For a centered return map $`K`$ and return time $`T+d(x)`$ with $`d(0)=0`$, set the phase on the section to $`-\omega\sum_{j\ge0}d(K^j x)`$. Its increment under return is $`\omega d(x)`$, congruent to $`\omega(T+d(x))`$ modulo $`2\pi`$, so it extends along the flow at speed $`\omega`$. In coordinates centered at the fixed point the return maps contract uniformly in an adapted norm, so the deviations and their derivatives of any fixed finite order decay geometrically after shrinking the neighborhood. Indeed the differentiated iterates obey the same contraction with forcing from lower derivatives, and pure parameter derivatives of the centered map vanish at the fixed point. Induction allows a slightly larger contraction factor at each order.

Putting $`a_1=v+\beta u`$, the first variations of $`x`$ and $`Z_1`$ are
```math
P=Cu-Sa_1,\qquad Q=-uL+a_1L'+CV_r-SV_\theta .
```
These follow by expanding $`r\cos\theta`$ and the phase gradient at $`r=1+\eta u`$, $`\theta=t+\eta a_1`$. For $`(p,q)\ne(0,0)`$ the coefficient of $`\eta`$ in the lag mode is
```math
c_{p,q}=\widehat Q_{-p-q}\widehat C_p\widehat C_q+
\widehat L_{-p-q}(\widehat P_p\widehat C_q+\widehat C_p\widehat P_q).
```
Using $`\widehat C_{\pm1}=1/2`$, $`\widehat S_{\pm1}=\mp i/2`$ and dividing each right-hand side of $`(\nu\partial_t+k)h=l`$ by $`in\nu+k`$ at frequency $`n`$ gives
```math
\begin{aligned}
c_{1,1}&=\frac{i(\beta+i)[R+iI]}{12\nu(\nu^2+4)(9\nu^2+4)},\\
R&=9\nu^4+13\nu^2+4+3\beta\nu(7\nu^2+4),\quad
I=\beta(\nu^2+4)-6\nu^3,\\
c_{2,-1}&=\frac{i(\beta+i)[6\nu^2-13\beta\nu+2+i(8\beta-2\nu)]}
{48\nu(\nu-2i)(3\nu-2i)},\\
c_{1,0}&=-\frac{3(\beta+i)(2\beta+\nu)}{16\nu(\nu^2+4)},\qquad
c_{1,-1}=-\frac{3\beta^2+\beta\nu+1}{4\nu(\nu^2+4)} .
\end{aligned}
```
When $`I=0`$, $`\beta\nu>0`$ so $`R>0`$. When $`8\beta=2\nu`$, the other bracket has real part $`11\nu^2/4+2`$. Both three-body modes therefore survive for sufficiently small nonzero $`\eta`$ at each fixed parameter pair. The difference mode can vanish to this order, for example at $`(\nu,\beta)=(4,-1)`$. A small symmetry-breaking coefficient is a separate assumption from proximity to a Hopf bifurcation.

## 6. Scope of the symmetry argument (proved)

Let $`R`$ be an invertible linear map with $`F(Rx)=RF(x)`$ and $`RX(t)=X(t+d)`$. Then $`DF(Rx)=RDF(x)R^{-1}`$, so $`R^{-T}Z(t)`$ solves the normalized adjoint equation at phase $`t+d`$. Uniqueness follows from the simple neutral multiplier. Changing variables by $`d`$ now gives $`\Gamma_{T_Rg}=\Gamma_g`$ for $`T_Rg(x,y,w)=R^{-1}g(Rx,Ry,Rw)`$. If $`T_Rg=\lambda g`$, then $`(1-\lambda)\Gamma_g=0`$. For $`m=4`$ in Section 4, $`R(U,V)=(-U,V)`$ acts by a half-turn. The coupling with only real $`V`$ output $`\Re U_y\Re U_w-(\Re U_x)^2`$ has eigenvalue one but zero average because $`Z`$ has no $`V`$ component.

For a third of a turn let $`\zeta=e^{2\pi i/3}`$. In the same family $`R(U,V)=(\zeta U,\zeta^m V)`$ commutes with the field since $`(\zeta U)^m=\zeta^m U^m`$, and shifts the orbit by $`2\pi/3`$. The product $`\bar U_y\bar U_w`$ in the $`U`$ output transforms by $`\bar\zeta^2=\zeta`$, exactly the output multiplier. Thus $`T_R`$ fixes this coupling. This symmetry test alone permits the mode. Survival requires a matching Fourier coefficient.

For two unit circles at frequency one driving one at frequency two, the half-turn of the common fast variable leaves the receiver fixed. With receiver response $`Z_1=-\sin t-\beta\cos t`$, averaging $`Z_1(2t+c)\cos(t+a)\cos(t+b)`$ gives $`[\sin(a+b-c)-\beta\cos(a+b-c)]/4`$ by the cosine product identity. The common-cycle hypothesis matters.

**Transverse dynamics.** Consider $`\dot\xi=(DF-\sigma H)\xi`$ along a solution of $`\dot x=F(x)`$, with $`H(x)=D_2g(x,x,x)`$ for a non-invasive sender-symmetric coupling. Suppose a linear involution $`S`$ satisfies $`F(Sx)=SF(x)`$ and $`Sg(Sx,Sy,Sw)=-g(x,y,w)`$. Differentiation gives $`DF(Sx)=SDF(x)S^{-1}`$ and $`H(Sx)=-SH(x)S^{-1}`$. The base solutions are related by $`S`$, so uniqueness for fundamental matrices starting at the identity gives
```math
\Phi_{-\sigma}(t;Sx)=S\Phi_\sigma(t;x)S^{-1}.
```
For a compactly supported flow-ergodic probability $`\mu`$ invariant under $`S`$, bounded coefficients on the support give the integrability required by the multiplicative ergodic theorem. For each fixed $`\sigma`$, intersect the typical set for $`\sigma`$ with the inverse image under $`S`$ of that for $`-\sigma`$. This still has full measure. Conjugation changes each ordered singular value by a factor between $`1/\kappa`$ and $`\kappa`$, where $`\kappa=\lVert S\rVert\lVert S^{-1}\rVert`$. Taking logarithms and dividing by time gives equal almost-sure spectra. By the determinant formula and ergodicity, the sum with multiplicities is $`\int\mathrm{tr}(DF)\,d\mu-\sigma\int\mathrm{tr}(H)\,d\mu`$. The second integral vanishes by oddness under $`S`$. When $`S=-I`$, the matrix identity itself gives $`H(0)=0`$.

On a stable cycle with a simple neutral multiplier, continue it near zero by a real Floquet exponent $`\lambda(\sigma)`$ and a periodic vector $`Y_\sigma`$ with $`Y_0=X'`$. The monodromy matrix varies smoothly, so its simple eigenpair near multiplier one is smooth. Evolving that eigenvector and removing the exponential gives
```math
\omega Y_\sigma'=(DF-\sigma H-\lambda(\sigma) I)Y_\sigma.
```
Differentiate at zero, pair with $`Z`$ and integrate by parts over the period. The adjoint equation cancels the terms in the vector variation, and $`Z\cdot X'=1`$ gives $`\lambda'(0)=-\langle Z\cdot H X'\rangle`$. Since the two sender derivatives agree, this equals $`-\tfrac12\left.\frac{d}{da}\Gamma_g(a,a)\right|_{a=0}`$. Evenness alone allows cusps, as the ordered exponents of the constant matrix $`\mathrm{diag}(\sigma,-\sigma)`$ are $`\pm|\sigma|`$. A general cancellation criterion for chaotic units remains open here.

## 7. Checks and limits

**Symbolic.** The response program uses exact Laurent convolution and rational-function simplification to compare all four formulas in Section 5. It also evaluates a constant real perturbation at $`(\nu,\beta)=(1,0)`$, replacing $`C^2`$ by one and $`rD`$ by $`r^{-1}L`$ so the radial derivative of the forcing changes sign. The output includes the constant Fourier term fixed by $`\Gamma(0,0)=0`$. A sign reversal of the response correction fails the mixed-mode check. For the quadratic forcing $`u,v,V_r,V_\theta`$ have support in $`\{\pm1,\pm3\}`$, so $`P,Q`$ have frequencies of magnitude at most four. The program can therefore sum all nonconstant modes in the box $`-4\le p,q\le4`$ and negate that sum to obtain the lag mean. At $`(\nu,\beta)=(1,0)`$ this gives $`c_{0,0}=23/130`$ for quadratic forcing and $`1/5`$ for constant forcing.

**Numerical.** Direct quadrature uses 257 uniform phase points on a $`24\times24`$ lag grid for the translated and centered examples and 31 points per lag pair for the transverse example. For the translated product the grid checks $`h=1`$ with $`\beta=0,1/2`$. For the translated probe it checks the formula for every lag pair, gives the sine moment $`1/8`$ and checks both equal lags and lags separated by $`\pi`$ at all 24 positions, including $`0`$ at $`(\pi,\pi)`$ and $`-1/2`$ at $`(\pi/4,5\pi/4)`$, within $`10^{-12}`$. Support enumeration and 257-point quadrature check the even thresholds $`2,4,\ldots,14`$ with the degree-$`m`$ witness at lag $`\pi/2`$. An eight-point interpolation analogue tests all eight shifts, including translation, reordering and response bias. A separate Lorenz check uses parameters $`(10,28,8/3)`$, initial state $`(1,2,3)`$ and its $`(-x,-y,z)`$ twin, strengths $`\pm0.15`$ and end time $`0.5`$ at 500 and 1000 RK4 steps. For the coupling $`e_j(y_jw_j-x_j^2)`$ the maximum absolute matrix residual is below $`10^{-12}`$ for the first coordinate and above $`10^{-3}`$ for the third. The residual uses the entrywise maximum norm of $`\Phi_{-\sigma}(t;Sx)-S\Phi_\sigma(t;x)S^{-1}`$ with $`S=\mathrm{diag}(-1,-1,1)`$. In the Lorenz equations $`\dot x=10(y-x),\ \dot y=x(28-z)-y,\ \dot z=xy-8z/3`$, substitution gives equivariance. The coupling satisfies the required sign condition for $`j=1`$ and violates it for $`j=3`$. These are finite checks. Long-time chaotic exponents, their parameter differentiability, higher-order averaging errors and stochastic units remain unchecked. Earlier simulation programs were unavailable and their reported runs were not reproduced.

**Context and search limits.** [1] gives half-period cancellation and [2] develops forward Fourier selection rules and shows examples without odd field symmetry (including quadratic inputs in Fig. S1). [3] considers coupling design. None of the passages examined gives the single-separation converse. Its extra step is recovering the action of inversion on a parametrized cycle from unordered pairs and the signed response measure. The original question does not specify a theorem about all dynamical units. We make no inference about the prevalence of any interaction in applications.

The revision checked the open-question passage in [1], the Fourier argument and Fig. S1 discussion in [2], and the abstract of [3]. The earlier search log was not audited. Coverage excludes a systematic review of other versions, journal editions, repositories and unpublished work.

1. [I. León, R. Muolo, S. Hata and H. Nakao, Theory of phase reduction from hypergraphs to simplicial complexes: a general route to higher-order Kuramoto models](https://arxiv.org/pdf/2503.21587v2#page=8).
2. [I. León, R. Muolo, Y. Zhang and M. Lucas, Symmetry-based selection rules for higher-order interactions in coupled oscillators](https://arxiv.org/pdf/2606.04904).
3. [N. Namura, R. Muolo and H. Nakao, Optimal interaction functions realizing higher-order Kuramoto dynamics with arbitrary limit-cycle oscillators](https://arxiv.org/abs/2510.14501).

## Changes

Version 1, 2026-12-27. The equivalence concerns universal first-order cancellation on one selected cycle. Each prescribed even interaction requires its own test.

- **Corrected ambiguity (§§2, 7).** The former phrase “zero output at opposite phases” holds for $`a=b=\pi`$ and fails in general for $`b=a+\pi`$. Derived both formulas and added a 24-lag regression check including the counterexample $`(\pi/4,5\pi/4)`$.
- **Clarified normalization (§§1, 2, 7).** Non-invasiveness fixes the synchronized value. The translated product has a nonzero lag mean when $`h\beta\ne0`$.
- **Specified the symmetry (§6).** Gave the third-turn action on each coordinate and the output, expanded the transverse conjugacy and neutral-exponent proofs, and stated the limits of the source checks.
