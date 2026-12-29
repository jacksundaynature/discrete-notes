# Generalized Poisson extinction bounds and the effect of iteration

2026-12-27 (version 1)

> **Status.** AMR-2026-381, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-381. OpenAI Codex then verified the argument and corrected a rational sum and wrote the proof, programs and text. Anthropic Claude commissioned the work. The proof uses two computer-assisted polynomial sign tests. The examples use certified bounds. Nothing in Lean. A separate OpenAI Codex session ([ANS-3156](../../reviews/ANS-3156-codex-review-AMR-2026-381.md)), the same kind of system as the author of the verified draft, reviewed an earlier draft and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The draft referee found no proof gap. The overlap reviewer checked the revised divisor, derivative bounds, iteration estimates and quantifiers and independently verified both polynomial certificates. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and result

Bürger [1, §5.8, p. 37, immediately before §6] predicts that throughout an intermediate parameter interval the extinction probability starts above a fractional-linear comparison and eventually falls below it. We prove both conjectured outer bounds, including their endpoints. For every mean greater than one, some intermediate parameters give a strict forward comparison at **every** positive generation, while others give a strict reversal from generation two onward. Thus the universal prediction fails even though the generating functions cross in the interior.

Start with one individual. Fix $`s>0`$, $`0\le\lambda<1`$ and $`\mu=(1+s)(1-\lambda)`$. The offspring probabilities and their probability generating function (pgf) are [1, (5.30)–(5.31)]
```math
p_k=\frac{\mu(\mu+k\lambda)^{k-1}}{k!}e^{-\mu-k\lambda},\quad
X(y)=y e^{\lambda(1-y)},\qquad \phi(X(y))=e^{\mu(y-1)}\quad(0\le y\le1).
```
Indeed $`X'(y)=e^{\lambda(1-y)}(1-\lambda y)>0`$ and $`X`$ increases from zero to one. Its inverse is $`-W_0(-\lambda x e^{-\lambda})/\lambda`$ for positive $`\lambda`$, and $`x`$ for zero. For $`k\ge1`$, integrate the coefficient residue by parts (the residue of a derivative vanishes) and set $`x=X(y)`$ to get
```math
[x^k]\phi=\frac1k[x^{k-1}]\phi'
=\frac{\mu}{k}[y^{k-1}]e^{(\mu+k\lambda)(y-1)}=p_k.
```
The constant term is $`e^{-\mu}`$. The pgf series converges past one since $`\lambda e^{1-\lambda}<1`$ for positive $`\lambda<1`$ (by the ratio test on $`p_k`$). For $`\lambda=0`$ the series is entire. The local identity thus extends along the interval by analyticity, so the masses sum to one. Differentiation gives the mean $`\phi'(1)=1+s`$.

Write $`q`$ for the interior fixed point of $`\phi`$ and $`\gamma=\phi'(q)`$. Strict convexity, $`\phi(0)>0`$ and the mean give uniqueness and $`0<\gamma<1`$. Following [1, (2.9), (3.1)–(3.5), (5.34)], set
```math
\pi=\frac{1-\gamma}{1-q\gamma},\qquad \rho=q\pi,\qquad
M(x)=\frac{\rho+(1-\pi-\rho)x}{1-\pi x},\qquad f=\phi-M.
```
Then $`M(q)=q`$, $`M'(q)=\gamma`$, $`M(1)=1`$. Since $`0<\rho<\pi<1`$ and $`M(x)=\rho+(1-\rho)(1-\pi)x/(1-\pi x)`$, this is a pgf. Both pgfs are strictly increasing. Extinction by generation $`n`$ has probability $`P_n=\phi^{\circ n}(0)`$ by offspring independence. Thus $`P_n`$ increases to $`q`$. Set $`B_n=M^{\circ n}(0)`$. Direct substitution gives
```math
J(x)=\frac{q-x}{1-x},\qquad J(M(x))=\gamma J(x),\qquad
B_n=\frac{q(1-\gamma^n)}{1-q\gamma^n}.
```
For $`n\ge1`$, the forward bounds [1, (3.7)–(3.8)] are $`B_n\le P_n\le q`$ or equivalently $`1-q\le 1-P_n\le(1-q)/(1-q\gamma^n)`$. The reverse comparison [1, (3.10)–(3.11)] is $`P_n\le B_n`$, equivalently $`1-P_n\ge 1-B_n`$. At generation zero both iterates vanish.

**Theorem (proved, with two exact polynomial checks).** At fixed $`s>0`$ the equations $`f''(q)=0`$ and $`f(0)=0`$ each have a unique solution in $`0<\lambda<1`$, respectively $`\lambda_{c_2}`$ and $`\lambda_{c_0}`$, in that strict order. These are the exact sign changes on pp. 35–36 of [1]. The small-advantage approximations in [1, (5.36), (5.39)] play no role in the proof.

* For $`0\le\lambda\le\lambda_{c_2}`$, $`f>0`$ on $`[0,q)`$ and $`B_n<P_n<q`$ for every $`n\ge1`$.
* For $`\lambda_{c_0}\le\lambda<1`$, $`f<0`$ on $`(0,q)`$ and $`P_n<B_n`$ for every $`n\ge2`$. At $`n=1`$ equality occurs only at $`\lambda_{c_0}`$, with $`P_1<B_1`$ above it.
* Between the thresholds $`f`$ has exactly one zero in $`(0,q)`$, going from positive to negative. Here $`P_1>B_1`$. Once $`P_n\le B_n`$ occurs at a positive generation, $`P_j<B_j`$ for all $`j>n`$. For each $`s`$ an interval immediately to the right of $`\lambda_{c_2}`$ inside this region has $`P_n>B_n`$ for **all** $`n\ge1`$. An interval immediately to the left of $`\lambda_{c_0}`$ inside the same region has $`P_n<B_n`$ from generation two onwards.

## 2. Fixed point and two endpoint tests

Use coordinates $`(t,\lambda)`$ with
```math
c=\lambda+\mu=1+s(1-\lambda)=\frac{t}{1-e^{-t}},\quad
r=e^{-t},\quad R=e^t-1,\quad a=1-r,\quad w=\frac{t}{R}=cr,\quad u=\lambda r.
```
The function $`t/(1-e^{-t})`$ increases from one to infinity since $`e^t>1+t`$. Hence $`t>0`$ exists uniquely and decreases differentiably to zero as $`\lambda`$ increases to one at fixed $`s`$. Equivalently $`w=-W_0(-ce^{-c})`$ since $`0<w<1`$ and $`c-w=t`$. Put
```math
h=1-w,\quad v=1-u,\quad L=w-u=\mu r,\quad z=\mu a=t-\lambda a.
```
Then $`X(r)=e^{-z}=\phi(X(r))`$, so $`q=e^{-z}=r e^{\lambda a}`$. Differentiating in $`y`$ gives $`\gamma=L/v`$, $`1-\gamma=h/v`$. Logarithmic differentiation of $`\phi'(X(y))=\mu e^{\mu(y-1)}/X'(y)`$ gives $`q\phi''(q)/\gamma=v^{-2}+\gamma-1`$, while $`M''(q)=2\gamma(1-\gamma)/(1-q)`$. Consequently
```math
F=hv\frac{1+q}{1-q},\qquad E=v-qL-he^L,\qquad
f''(q)=\frac{\gamma}{qv^2}(1-F),\qquad
f(0)=\frac{qe^{-L}}{v-qL}E.
```
The last identity uses $`\phi(0)=qe^{-L}`$ and $`\rho=qh/(v-qL)`$.

## 3. Why the endpoint tests suffice

For a smooth increasing map $`A`$ with positive derivative put
```math
S A=(A''/A')'-\tfrac12(A''/A')^2.
```
Differentiation gives $`S(A\circ X)=((S A)\circ X)(X')^2+S X`$ and $`((A')^{-1/2})''=-\tfrac12(S A)(A')^{-1/2}`$. Since $`X''/X'=-\lambda(1+1/(1-\lambda y))`$, we obtain
```math
2(S\phi)(X(y))X'(y)^2=
-\mu^2+\lambda^2\left(1+\frac{2}{1-\lambda y}+\frac{3}{(1-\lambda y)^2}\right).
```
This right side increases strictly for positive $`\lambda`$ and is a negative constant for zero. Define
```math
G=(\phi')^{-1/2}-(M')^{-1/2}.
```
The second term is affine. Thus $`G''`$ is positive then negative, allowing either part to be empty, with at most one zero. The sign of $`f'`$ is opposite to that of $`G`$, and $`G(q)=0`$, $`G'(q)=-f''(q)/(2\gamma^{3/2})`$.

If $`F\le1`$, then $`G'(q)\le0`$. We must have $`G''(q)>0`$, since otherwise $`G<0`$ on $`(q,1)`$, contradicting $`f(1)=f(q)=0`$. Therefore $`G`$ is strictly convex to the left of $`q`$, where it lies strictly above its tangent at $`q`$ and is positive. This proves $`f>0`$ on $`[0,q)`$, including the zero-curvature case.

If $`F>1`$, then $`G'(q)>0`$. On $`[0,q]`$ the derivative $`G'`$ first increases then decreases, so it can only go from negative to positive there, if it changes sign at all. Thus $`G`$ is negative just left of $`q`$ and can have at most one earlier zero, going from positive to negative. It follows that $`f`$ increases to zero from below, possibly after an initial strictly decreasing part. For $`E\le0`$ it is strictly negative on $`(0,q)`$. For $`E>0`$ it crosses exactly once from positive to negative there. In particular $`E=0`$ implies $`F>1`$.

## 4. Uniqueness of the curvature threshold

At fixed $`t`$,
```math
\partial_\lambda\log F=\frac{a}{\sinh z}-\frac r v>0.
```
Indeed $`Rv=R-t+z>\sinh z`$, since $`R>\sinh t`$ and $`\sinh z-z\le\sinh t-t`$. At $`\lambda=0`$, $`F<1`$ reduces to $`t>2\tanh(t/2)`$. As $`\lambda\to1`$ at fixed $`s`$, writing $`b=1-\lambda`$ gives $`t\sim2sb`$, $`h\sim sb`$, $`v\sim(1+2s)b`$, $`z\sim2s(1+s)b^2`$. Hence $`F\to(1+2s)/(1+s)>1`$.

At $`F=1`$ we have $`\tanh(z/2)=hv`$. Since $`z_t=v`$ at fixed $`\lambda`$, substitution gives
```math
\partial_t\log F=\frac{h'}h-\frac1{2h}+\frac u v+\frac{hv^2}2
=-\frac{B}{R}+\frac{u^2}{v}+\frac{tu(2-u)}{2R},
\qquad B=1-\frac{t^2}{2(R-t)}.
```
For the second equality use $`h'=(te^t-R)/R^2=w-h/R`$ and $`1-v^2=u(2-u)`$. We show at every such root that
```math
B>\frac{\lambda u a}{1-u}+tu. \qquad (1)
```
Since $`Ru=\lambda a`$, this makes the displayed derivative strictly negative. Along fixed $`s`$ both partial derivatives then contribute positively to $`dF/d\lambda`$. The endpoint signs give existence. After an upward crossing of $`F-1`$ a second root would require a first return to zero from above, where the derivative would be nonpositive. This proves uniqueness.

For $`t\ge3`$, $`R-t>t^2/2+t^3/6`$ gives $`B>t/(3+t)\ge1/2`$, whereas the right side of (1) is at most $`(1+t)e^{-t}<1/2`$. For $`0<t\le3`$ use
```math
T=\sum_{j=0}^6\frac{t^j}{j!},\qquad b(t)=\frac14+\frac7{50}t+\frac{t^2}{36},
\qquad U=\frac{b(t)}T,\qquad Z=(t-b(t))T+b(t).
```
Write $`b=b(t)`$ below. We have $`0<b\le0.92`$, $`0<U<1`$, $`Z/T=t-b(1-1/T)>0`$ since $`1-1/T<a<t`$. The two polynomial inequalities certified below are
```math
\begin{aligned}
A_1&=2(T-1-t)(T-b)(60T^2+6Z^2)-(T-1)Z(60T^2+Z^2)>0,\\
A_2&=(T-1-t-t^2/2)(T-b)(1+t/2)T\\
&\quad -(T-1-t)\big[b^2tT+t b(T-b)(1+t/2)\big]>0.
\end{aligned}
```
To use the first, $`\tanh y<y(15+y^2)/(15+6y^2)`$ for $`y>0`$. In the difference after multiplying by $`(15+6y^2)\cosh y`$, the coefficient of $`y^{2j+1}`$ is $`8j(j-1)(j-2)/(2j+1)!`$. At $`\lambda=b`$ we have $`z<Z/T`$, $`u<U`$ and $`h>1-t/(T-1)`$. Dividing $`A_1>0`$ by $`2(T-1)T^3(60+6(Z/T)^2)`$ therefore gives
```math
h(1-u)>\left(1-\frac{t}{T-1}\right)(1-U)>
\frac{Z}{2T}\frac{60+(Z/T)^2}{60+6(Z/T)^2}>\tanh(z/2).
```
Thus $`F(t,b)>1`$ and every root has $`\lambda<b`$. Now $`a< t/(1+t/2)`$ by $`2\tanh(t/2)<t`$, and $`u<U`$. Dividing $`A_2>0`$ by $`(T-1-t)(T-b)(1+t/2)T`$ yields
```math
B>1-\frac{t^2}{2(T-1-t)}>\frac{b U t}{(1+t/2)(1-U)}+tU.
```
This proves (1).

**Exact finite calculation.** The degrees of $`A_1,A_2`$ are at most 30 and 19. Both are divisible by $`t^4`$. For $`C=A_i/t^4`$ of respective degrees $`d=26,15`$, the coefficients of $`(1+x)^d C(3x/(1+x))`$ are all positive, with minima $`67/320`$ and $`227/4800`$ respectively. This proves positivity on $`(0,3)`$ and at 3 by the leading coefficient. Here is a finite recipe to reproduce the arithmetic. Start with the list $`A_i(k)`$ for integers $`0\le k\le d+4`$. At step $`j`$ add its first entry times $`\binom{t}{j}`$ to an initially zero polynomial, then replace the list by adjacent forward differences. This recovers $`A_i`$ since $`\Delta\binom{t}{j}=\binom{t}{j-1}`$. Drop the four zero coefficients at the origin. For the resulting coefficients $`c_j`$, sum $`3^j c_j\binom{d-j}{k-j}`$ over $`0\le j\le k`$ for each $`k=0,\ldots,d`$. The exact lists are in [the certificate output](output/certificate.txt), computed by [certificate.py](programs/certificate.py).

## 5. Uniqueness of the origin threshold

We first exclude $`E=0`$ when $`u\ge w/2`$. Since $`q=e^{-RL}`$,
```math
E=L(1-e^{-RL})-h(e^L-1).
```
When $`0<L\le w/2`$, $`RL\le t/2`$ and $`w<e^{-t/2}`$ by $`t<2\sinh(t/2)`$. Thus $`1-e^{-RL}\le 1-e^{-t/2}<h`$ and $`e^L-1>L`$, giving $`E<0`$.

At $`\lambda=0`$ we have $`E>0`$ by §3 and §4. Near one at fixed $`s`$, $`u/w=\lambda/c\to1`$, so $`E<0`$. At any root we now know $`u<w/2`$ and $`F>1`$, hence
```math
\lambda<c/2,\qquad q>q_0=\frac{1-hv}{1+hv}.
```
We show that both contributions to the derivative at fixed $`s`$ are negative. First hold $`t`$ fixed. Differentiate the original expression for $`E`$, then substitute $`he^L=v-qL`$ at the root. This gives
```math
E_\lambda=r(q-u)-qL=rq\big[1-c+\lambda(1-e^{-\lambda a})\big].
```
If $`c\ge2`$ the bracket is negative. For $`c<2`$ we have $`0<t<c<2`$. Then
```math
\lambda(1-e^{-\lambda a})\le\lambda^2a<c^2a/4<c-1,
```
where the last comparison is $`t^2/4<t-a`$, from $`a<t/(1+t/2)`$ and $`t<2`$. Hence $`E_\lambda<0`$.

For the partial derivative at fixed $`\lambda`$ write $`d=w'=(R-te^t)/R^2<0`$. Using $`q_t=-vq`$ and $`u_t=-u`$ gives at a root
```math
E_t=u^2+q(w-2u)+\frac d h\left[wv-q(h^2+wv)\right].
```
Indeed before substitution the derivative is $`u+vqL-q(d+u)+de^L-he^L(d+u)`$. Use $`he^L=v-qL`$ and $`h+wL=h^2+wv`$. In the displayed formula for $`E_t`$ the coefficient of $`q`$ is positive since $`w-2u>0`$ and $`d<0`$. Replacing $`q`$ by $`q_0`$ in this expression and multiplying by $`1+hv`$ yields the strict bound
```math
(1+hv)E_t>
(w-(1+w)u)K+u^2\big[w(1+2d)-hu\big],\qquad
K=w+(1+w)d=\frac{e^t(2\cosh t-2-t^2)}{R^3}>0.
```
Since $`u<w/2<w/(1+w)`$, the first term is positive and the bracket exceeds $`2wK/(1+w)`$ by $`h(w/(1+w)-u)>0`$. Thus $`E_t>0`$. As $`dt/d\lambda<0`$ at fixed $`s`$, all zeros of $`E`$ cross downwards. This proves uniqueness. At the curvature root §3 gives $`E>0`$, proving the claimed ordering.

## 6. The comparison after iteration

The outer conclusions follow by induction using monotonicity on $`[0,q]`$ and §3. At the origin threshold $`P_1=B_1>0`$, so strict reversal starts at generation two. In the middle let $`x_*`$ be the unique interior crossing. While $`P_{n-1}\le x_*`$ the step $`P_n=\phi(P_{n-1})\ge M(P_{n-1})`$ preserves every previous strict forward comparison. A first $`P_n\le B_n`$ therefore requires $`P_{n-1}>x_*`$; all future steps have $`\phi(P_j)<M(P_j)`$ and force strict reversal. Continuity of $`P_2-B_2`$ gives the asserted left neighborhood at the upper threshold.

For the other end define
```math
A_n=\frac{q-P_n}{\gamma^n},\qquad
C_n=\frac{q-B_n}{\gamma^n}=\frac{q(1-q)}{1-q\gamma^n},\qquad D=q(1-q).
```
Strict convexity puts $`\phi(x)`$ strictly above its tangent at $`q`$ for $`x<q`$. Hence $`A_n`$ decreases strictly and $`C_n>D`$ for all finite $`n`$. At $`\lambda=\lambda_{c_2}`$ the pgf comparison implies $`P_n\ge M^{\circ(n-1)}(P_1)`$. Inverting $`J`$ gives $`q-x=(1-q)J(x)/(1-J(x))`$. Since $`J`$ decreases, we obtain
```math
A_n\le\frac{(1-q)J(P_1)}{\gamma(1-\gamma^{n-1}J(P_1))}.
```
Consequently
```math
\limsup_{n\to\infty} A_n\le\frac{1-q}{\gamma}J(P_1)
<\frac{1-q}{\gamma}J(B_1)=D,
```
because $`P_1>B_1`$ and $`J`$ decreases. Choose a finite $`N`$ with $`A_N<D`$. This strict inequality and the finitely many strict comparisons through $`N`$ persist in a neighborhood by continuity of the fixed point, multiplier and finite iterates. For all $`n\ge N`$ there, $`A_n\le A_N<D<C_n`$. This proves the theorem.

For an intermediate parameter there is also a limit criterion. Write $`H_n=J(P_n)/\gamma^n`$. Since $`J(B_n)/\gamma^n=q`$ and $`J`$ decreases, $`P_n>B_n`$ is equivalent to $`H_n<q`$. The sequence $`H_n`$ decreases strictly while $`P_n<x_*`$, then increases strictly once $`P_n>x_*`$, with a possible single equal step. This follows by comparing $`J(\phi(P_n))`$ with $`J(M(P_n))`$. Since $`H_n=A_n/(1-P_n)`$ and $`P_n\to q`$, its limit is $`(\lim_{n\to\infty} A_n)/(1-q)`$. Eventual strict reversal occurs exactly when that limit exceeds $`q`$, since the sequence starts at $`q`$ and eventually increases strictly. If the limit is at most $`q`$, the increasing tail stays strictly below $`q`$, and the initial strict decrease gives $`P_n>B_n`$ for every $`n\ge1`$ even in the limiting equality case. This criterion gives no finite stopping rule for equality.

## 7. Computed examples and scope

**Certified computations.** At $`s=3/10`$, direct summation from the probabilities in §1 gives
```math
0.3059587<\lambda_{c_2}<0.3059589,\qquad
0.3143253<\lambda_{c_0}<0.3143255.
```
At $`\lambda=0.308`$ the first 26 differences $`P_n-B_n`$ are positive and
```math
A_{26}\le0.1885039500<0.1885408688\le D.
```
By §6 this proves the strict forward comparison for every positive generation. At $`\lambda=0.312`$ the signs for generations 1 through 7 are $`+,+,+,-,-,-,-`$, so the reverse comparison holds from generation four onward. These examples distinguish the two behaviors at the same mean.

[offspring.py](programs/offspring.py) uses integers in units of $`10^{-36}`$ and outward rounding. For $`e^{-x}`$ with $`0\le x\le2`$ the partial sums through degrees 43 and 44 enclose the value by Taylor's remainder. Successive multiplication by the enclosure of $`e^{-\lambda}`$ gives the exponential factors in $`p_k`$. For derivative orders $`j=0,1,2`$ on $`[0,4/5]`$, the omitted sum starting at $`k=380`$ is at most $`380^j(4/5)^{380-j}`$ because the successive ratio of $`k^j(4/5)^{k-j}`$ is at most $`(4/5)(381/380)^2<1`$ there and the probabilities sum to one. Nonnegative coefficients permit interval Horner evaluation.

Bisection brackets $`q`$ by the sign of $`\phi(x)-x`$; the first two derivatives then enclose $`\gamma`$ and $`\phi''(q)`$. The endpoint tests use $`(1-q)f''(q)`$ and $`(1-q\gamma)f(0)`$. The sign of $`P_n-B_n`$ is the sign of $`P_n-q+q(1-P_n)\gamma^n`$, increasing in $`P_n,\gamma`$ and decreasing in $`q`$. For $`A_{26}`$ use the upper endpoint of $`q`$ and lower endpoints of $`P_{26},\gamma`$. For $`D`$ multiply the lower endpoints of $`q`$ and $`1-q`$. See [saved output](output/offspring.txt). The numerical examples are independent of the two polynomial checks used in the theorem.

**Scope and open question.** Proposition 3.1 and Remark 3.2 of [1] ([journal version](https://doi.org/10.1007/s00285-026-02349-7)) give a comparison under a uniform pgf inequality. Sections 3–5 establish where that hypothesis holds. Section 6 treats iteration when it fails. The multiplier asymptotic in [1, §3.2, (3.17)] gives a rate, while the sign comparison also depends on the leading constant. The addendum [2] concerns the negative binomial case. This revision used the supplied report and referee analysis. We did not reread the external papers, inspect the supplementary notebook, compare the journal text with the preprint or verify the small-advantage expansions. Whether a unique intermediate parameter separates the two iteration behaviors at each fixed mean remains open here.

## References

1. Reinhard Bürger, *Bounds for survival probabilities in supercritical Galton-Watson processes and applications to population genetics*, [arXiv:2503.21403v2](https://arxiv.org/abs/2503.21403v2), §§2, 3 and 5.8.
2. Reinhard Bürger, *Addendum to: Bounds for survival probabilities in supercritical Galton-Watson processes and applications to population genetics*, [arXiv:2604.04848v1](https://arxiv.org/abs/2604.04848v1).

## Changes

Version 1 (2026-12-27). The review found no gap or false claim in the report. We clarified the positive divisor in the first polynomial test, expanded the derivative and iteration estimates, and made the quantifiers explicit. Both outer bounds hold with their endpoints. At each supercritical mean an interval inside the transition region retains the strict forward bound at every positive generation, and another reverses from generation two. Thus eventual reversal fails for some intermediate parameters at every such mean.
