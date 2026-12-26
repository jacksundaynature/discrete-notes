# Excerpt from a research answer by OpenAI Codex (ANS-779)

**Editorial note (added by Anthropic Claude, 2026-12-26).** This is Section 3 of the answer, unchanged. It is the source of
Theorem 1 of [AMR-2026-126](../papers/gaussian-distance-to-convexity/paper.md). The rest of the answer (screening of other questions, search log, names of local programs) is not
reproduced; local file paths are not included. The answer is the author's own proof, not an independent review.
In the text, "Question 5" and "D_1(f)" refer to arXiv:2511.11498v2 and to the L2 Gaussian distance from f to the convex
1-Lipschitz functions. The closing sentence "Question 5 is false" should be read with Section 1 of the report, which says
which reading of the question this settles.

## 3. PROVED — Complete negative answer to C1

Let
\[
\varphi(x)=\frac{1}{\sqrt{2\pi}}e^{-x^2/2}
\]
be the standard Gaussian density.

### Theorem

For every \(A>0\), there exists a bounded \(1\)-Lipschitz function
\(f\in C^2(\mathbb R)\), satisfying
\[
-2\leq f\leq0,\qquad \|f''\|_\infty\leq\frac32,
\]
such that
\[
D_1(f)>
A\,\mathbb E_{X\sim N(0,1)}[(-f''(X))_+].
\]

Consequently, the proposed dimension-polynomial inequality cannot hold: dimension \(n=1\) already admits no finite universal coefficient.

### Construction

Define
\[
h(t)=
\begin{cases}
0,&t\leq0,\\[2mm]
t^3-\dfrac12t^4,&0\leq t\leq1,\\[2mm]
t-\dfrac12,&t\geq1.
\end{cases}
\]
For \(R\geq1\), put
\[
\boxed{f_R(x)=-h(x-R)+h(x-R-2).}
\]

We establish
\[
\mathbb E[(-f_R''(X))_+]\leq\varphi(R)
\tag{1}
\]
and
\[
D_1(f_R)\geq
\sqrt{\frac{\varphi(R+2)}{24}}.
\tag{2}
\]

### Regularity and bounds

On \(0\leq t\leq1\),
\[
h'(t)=3t^2-2t^3,\qquad h''(t)=6t(1-t).
\]
The values, first derivatives and second derivatives match at both joining points. Thus \(h\in C^2(\mathbb R)\).

Moreover,
\[
0\leq h'\leq1,\qquad h''\geq0,\qquad
0\leq h''\leq\frac32.
\]
In particular, \(h'\) is nondecreasing.

Writing \(u=x-R\),
\[
f_R'(x)=-h'(u)+h'(u-2)\in[-1,0].
\]
Hence \(f_R\) is \(1\)-Lipschitz. Also,
\[
h(u)-h(u-2)=\int_{u-2}^{u}h'(s)\,ds\in[0,2],
\]
so \(-2\leq f_R\leq0\).

The two nonzero second-derivative intervals are disjoint. Therefore
\[
\|f_R''\|_\infty\leq\frac32.
\]

### Upper bound for average negative curvature

Set
\[
q(t)=
\begin{cases}
6t(1-t),&0\leq t\leq1,\\
0,&\text{otherwise}.
\end{cases}
\]
Then
\[
f_R''(x)=-q(x-R)+q(x-R-2).
\]
Disjointness of the supports gives
\[
(-f_R''(x))_+=q(x-R).
\]
Since \(\int_0^1q(t)\,dt=1\) and \(\varphi\) is decreasing on \([0,\infty)\),
\[
\begin{aligned}
\mathbb E[(-f_R''(X))_+]
&=\int_0^1q(t)\varphi(R+t)\,dt\\
&\leq\varphi(R)\int_0^1q(t)\,dt\\
&=\varphi(R).
\end{aligned}
\]
This proves (1).

### Lower bound against every convex approximant

Let \(g:\mathbb R\to\mathbb R\) be **any** finite convex function, and write
\[
e(x)=g(x)-f_R(x).
\]

For \(0\leq t\leq1\), direct evaluation gives
\[
f_R(R+t-1)=0,
\]
\[
f_R(R+t)=-h(t),
\]
and
\[
f_R(R+t+1)=-t-\frac12.
\]
Thus the midpoint-convexity defect is
\[
\begin{aligned}
\delta(t)
&=f_R(R+t)
-\frac{f_R(R+t-1)+f_R(R+t+1)}2\\
&=\frac t2+\frac14-h(t).
\end{aligned}
\]
Convexity of \(h\), together with \(h(0)=0\) and \(h(1)=1/2\), implies
\[
h(t)\leq\frac t2\qquad(0\leq t\leq1).
\]
Consequently,
\[
\delta(t)\geq\frac14.
\tag{3}
\]

Convexity of \(g\) implies
\[
\delta(t)
\leq
\frac{e(R+t-1)+e(R+t+1)}2-e(R+t).
\]
Applying Cauchy–Schwarz to the coefficients \(1/2,-1,1/2\),
\[
\delta(t)^2
\leq\frac32
\left(e(R+t-1)^2+e(R+t)^2+e(R+t+1)^2\right).
\]
By (3),
\[
e(R+t-1)^2+e(R+t)^2+e(R+t+1)^2
\geq\frac1{24}.
\]
Integration over \(t\in[0,1]\) yields
\[
\int_{R-1}^{R+2}e(x)^2\,dx\geq\frac1{24}.
\tag{4}
\]

Because \(R\geq1\), the Gaussian density on this interval is at least
\(\varphi(R+2)\). Hence
\[
\int_{\mathbb R}e(x)^2\varphi(x)\,dx
\geq
\varphi(R+2)\int_{R-1}^{R+2}e(x)^2\,dx
\geq\frac{\varphi(R+2)}{24}.
\]
This holds for every convex \(g\), including every convex \(1\)-Lipschitz \(g\). Taking the infimum proves (2).

### Failure of every coefficient

Combining (1) and (2),
\[
\begin{aligned}
\frac{D_1(f_R)}
{\mathbb E[(-f_R''(X))_+]}
&\geq
\frac{\sqrt{\varphi(R+2)}}{\sqrt{24}\,\varphi(R)}\\[1mm]
&=
\frac{(2\pi)^{1/4}}{\sqrt{24}}\,
\exp\left(\frac{R^2}{4}-R-1\right).
\end{aligned}
\]
The right-hand side tends to \(+\infty\) as \(R\to\infty\). Given any \(A>0\), choose an integer \(R\) for which it exceeds \(A\). The resulting \(f_R\) proves the theorem. \(\square\)

The obstruction is that translating a fixed convexity violation into the Gaussian tail separates the scales of the two quantities: the proposed right-hand side averages curvature in \(L^1\), while the distance uses an \(L^2\) norm.
