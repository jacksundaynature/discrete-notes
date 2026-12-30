# Referee report on *From small balls to Fourier decay for sums of independent polynomial images*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-391](../papers/small-ball-fourier/paper.md), version 1 in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the comparison argument and independently tested selected estimates. No further proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `96d73de8efd23cc8dff1cda3cc7c644df0cdfe71c0463869de31835ff7362d23`.

CORRECT

**PROVED — CORRECT.** Theorems A and B hold with the stated dependence on the parameters. The one-variable constant \(80d^6\), the Gaussian constant \(200\) at radius \(3/|t|\), the symmetric-factor bound, and both the upper bound and the sharpness example for convex functions survive review. I found no mathematical gap requiring a change to the release.

**COMPUTED — CORRECT.** All seven recorded SHA-256 digests matched. Both released programs reproduced their saved outputs byte for byte. Independent calculations covered all 84 one-variable parameter choices, all 256 large Gaussian windows, the three symmetric mixtures, the reported cubic pair, the polygonal examples and the adverse controls.

**OPEN.** The report establishes special cases of Conjecture 1.7. It leaves the implication for arbitrary polynomials under general log-concave laws unresolved. The convex examples establish the loss in order as \(\alpha\uparrow1\) for general convex functions. They do not establish such a loss for fixed-degree polynomials.

Line numbers below refer to `paper.md` unless a program is named.

## 1. Source, statements and scope

**PROVED — CORRECT, lines 9–31 and 205.** I checked the definitions on page 2 and the explicit quantifiers on page 7 of [Glazer and Mikulincer, arXiv:2603.22664v1, Conjecture 1.7](https://arxiv.org/pdf/2603.22664v1#page=7). The source uses an absolutely continuous log-concave probability law, a degree-\(d\) real polynomial, a supremum over all real centers, closed intervals of radius \(\varepsilon\), every \(\varepsilon>0\), \(1/d<\alpha<1\), and every \(t\ne0\). The conclusion allows dependence only on \(C,d\). The paper reproduces these requirements correctly. The explicit quantifiers in the conjecture govern even though the introductory discussion also mentions asymptotic estimates.

For \(t\ne0\), \(Q_{tY}(s)=Q_Y(s/|t|)\) and \(H(tY)=|\phi_Y(t)|\). The two comparisons therefore give \(K_dC|t|^{-\alpha}\) and \(200\cdot3^\alpha C|t|^{-\alpha}\le600C|t|^{-\alpha}\) for \(0<\alpha\le1\). The product input in A has a log-concave joint density. In B a singular Gaussian can first be represented on its effective independent normal coordinates. Degree drops and constant outputs cause no problem for the comparisons. A constant output cannot meet the positive-exponent hypothesis. For \(d=1\) the source exponent range is empty, but the comparison still has content. The status paragraph, opening summary and closing scope agree.

**PROVED — CORRECT, line 33 and lines 196–199.** For independent uniforms, \(X_i^d\) has density \(y^{1/d-1}/d\) on \((0,1)\). The probability that both powers lie in \([0,r]\) is \(r^{2/d}\), and their sum then lies in \([0,2r]\). Extending the convolution integral to \(0<x<y\) bounds its density by
\[
d^{-2}B(1/d,1/d)y^{2/d-1}.
\]
For \(d\ge2\) this majorant decreases weakly, so any interval of length \(2r\) has mass \(O_d(r^{2/d})\), including \(d=2\).

The cited variance implication has exponent \(1/d\) for degree \(d\ge2\). The individual-degree parameter can equal \(d\) here. The stationary set estimate allows dependence on dimension and complexity. The Gaussian reference gives concentration upper bounds and includes a lower-bound example for a difference of two squares. These descriptions agree with the relevant statements in [Glazer–Mikulincer, Proposition 1.1](https://arxiv.org/pdf/2603.22664v1#page=2), [Kosov, Theorem 1.7 and (1.9)](https://arxiv.org/pdf/2511.02679#page=7), [Basu–Guo–Zhang–Zorin-Kranich, Theorem 1.1](https://arxiv.org/pdf/2103.08844#page=1), and [Choudhary–Kuchibhotla, §S.3.2](https://arxiv.org/pdf/2606.25441#page=28).

**PROVED — CORRECT, lines 35–41.** Independence factors the characteristic function. Intersecting two independent interval events adds their centers and radii, and taking near-maximizers gives the concentration product inequality. An interval of radius \(R>0\) needs at most \(\lceil R/r\rceil\) intervals of radius \(r>0\). Chebyshev gives mass at least \(1/2\) within \(\sqrt2\,\sigma\) of the mean for \(\sigma>0\). Thus
\[
Q_Y(r)\ge\frac1{2(1+\sqrt2\,\sigma/r)}.
\]
For \(\sigma=0\), \(Q_Y(r)=1\).

## 2. One-variable comparison

**PROVED — CORRECT, lines 45–49.** On any interval of length \(l\), the modulus of the integral of \(e^{iy}\) is at most \(\min(l,2)\). Layer integration gives the claimed bound for monotone densities. For a unimodal density each layer contains the mode in its closure and intersects the radius-two interval about it in length at least \(\min(l,2)\). Integrating gives \(H\le Q(2)\le2Q(1)\). This also handles a mode at a support endpoint.

For degree \(d\ge2\) there are at most \(1+(d-1)+(d-2)\) cut points, hence at most \(2d\) branches. A phase sign change fixes the curvature, and a reflection of the input then fixes the derivative sign. Translations of the phase preserve the relevant bounds. On each compact branch the substitution is regular. If the input density decreases, the quotient by the increasing positive derivative decreases. The first unit costs at most \(Q\), and the rest contributes at most \(2\rho(1)\le2Q\) when present. A branch of length at most two in output space costs at most \(Q\). The compact exhaustion avoids assumptions about derivatives at critical points or support endpoints.

**PROVED — CORRECT, lines 49–61.** On an increasing-density branch \(F=\log g\circ p^{-1}\) is concave by monotonicity and concavity of the outer function and concavity of the inverse. Compactness inside the support and \(p'>0\) give Lipschitz regularity. With \(L=x-a\), Markov's inequality on an interval of length \(L\) gives
\[
 y\le Lp'(x),\qquad
 p'(x)\le d^2y/L,\qquad
 p''(x)\le 2(d-1)^2p'(x)/L .
\]
The first derivative estimate uses the centered polynomial \(p-y/2\). Hence \(0\le q\le2d^2/y\). For \(y\ge1\), the length to \(x(y+1)\) is at least the length to \(x(y)\), so
\[
p'(x(y+1))\le d^2(y+1)/L\le2d^2p'(x(y)).
\]
Throughout \([y,y+1]\) the numerator of \(\rho\) is at least its initial value and the denominator at most this last bound. Thus \(\rho(y)\le2d^2Q\) on \([1,B-1]\).

Differentiation in \(y\) gives
\[
q'(y)=\frac{p'''p'-2(p'')^2}{(p')^4}.
\]
Unless identically zero, the numerator has at most \(2d-4\) distinct roots. On at most \(2d-3\) monotone pieces the range of \(q\) lies in \([0,2d^2]\). Its variation is at most \(4d^3\). The zero numerator gives variation zero.

**PROVED — CORRECT, line 63.** For an ordered partition, each positive increment of \(s=\arctan(F'_+-q)\) is at most the absolute increment of \(q\), since \(F'_+\) is nonincreasing and arctangent is increasing and 1-Lipschitz. Total negative variation is at most total positive variation plus \(\pi\). Thus \({\rm Var}(s)\le\pi+8d^3\). The reciprocal \(a(s)=1/(i+\tan s)\) has modulus at most one and derivative of modulus one. Put \(u=e^{iy}\rho\). It is absolutely continuous and \(a(s)u'=u\) almost everywhere. Integration by parts against the bounded-variation function \(a(s)\) bounds \(|\int u|\) by
\[
\|u\|_\infty(2+{\rm Var}(a(s)))\le 2d^2Q(2+\pi+8d^3).
\]
This includes jumps of the right derivative. The two caps cost at most \(2Q\). Summing gives at most
\[
2d[2+2d^2(2+\pi+8d^3)]Q\le80d^6Q
\]
for \(d\ge2\). The decreasing case fits the same budget. Integrability justifies passage to the full branches. Constants have \(H=Q=1\).

## 3. Uniformity in the number of terms

**PROVED — CORRECT, lines 67–79.** For a nondegenerate log-concave density one can take the upper semicontinuous representative, translate a maximizer to zero and rescale the input so the peak is one. An integrable one-dimensional log-concave density has a finite positive maximum in this representative, since its positive superlevel intervals are bounded and log-concavity bounds its tails. If a core side ends at distance \(a>0\) and the support continues, the secant slope of \(\log g\) there gives \(g(x)\le e^{-|x|/a}\) farther out on that side. A support cutoff only improves the bound. Integrating yields
\[
e^{-1}|I|\le1\le(1+e^{-1})|I|.
\]
In particular \(I\subset[-e,e]\), and the tails give uniform moments of every fixed order.

A near-maximizing output interval has preimage with at most \(d\) monotonicity pieces. One contains a closed interval \(J\) of length \(l>0\) and mass \(m\ge Q_Y(1)/(2d)\), choosing the center with strict slack. If the mode is at distance at least \(Rl/2\) outside \(J\), the adjacent segment toward it has mass at least \(Rm/2\). Otherwise the enlargement contains the centered interval of radius \(Rl/2\), whose intersection with the core has length at least \(\min(Rl/2,|I|)\). Use \(m\le l\). Both arguments give the asserted lower bound by a constant times \(\min(1,Rm)\), even for a one-sided support.

Interpolation gives \(D_d=(d+1)(2d)^d\) as an admissible constant for the enlarged phase bound. Taking \(R=(W/D_d)^{1/d}\) proves growth for \(W\ge D_d\). Below \(D_d\) use \(W^{1/d}\le D_d^{1/d}\) and monotonicity.

**PROVED — CORRECT, lines 81–95.** For any polynomial \(P\) of degree at most \(d\), interpolation on the core gives \(|P(x)|\lesssim_d(1+|x|)^d\sup_I|P|\). Markov's derivative bound on \(I\) keeps the modulus at least half the maximum for length at least \(|I|/(4d^2)\) on one side of a maximizer. The lower density on \(I\) and the uniform moments give the stated \(L^2,L^4\) comparisons. Shifting by \(p(x_0)\), \(x_0\in I\), yields \(\sigma\lesssim_d{\rm osc}_I p\).

If \(Q_Y(W)>1/2\), a witnessing event has mass \(>1/4\) inside the fixed box of mass at least \(3/4\). Since \(g\le1\), one of at most \(d\) pieces has length \(>1/(4d)\). Interpolating the centered phase there bounds its supremum on the core by \(O_d(W)\). This proves \(Q_Y(b_d\sigma)\le1/2\) for sufficiently small fixed \(b_d>0\) when \(\sigma>0\).

The return to the enlargement argument in line 93 matters because the implicit constant in the growth bound alone might be too small. The enlargement maps into radius \(b_d\sigma\), so its mass is at most \(1/2\). In the far case \(Rm/2\le1/2\). In the near case \(Rl/2<B\), since otherwise the box of mass \(3/4\) would lie in the enlargement. Thus \(Q_Y(1)\lesssim_d R^{-1}\lesssim_d\sigma^{-1/d}\) in both cases. Section 2 gives the stated large-\(\sigma\) damping after increasing \(M\).

For small \(\sigma\), the centered fourth moment is \(O_d(\sigma^4)\). Applying \(\cos x\le1-x^2/2+x^4/24\) to the independent difference gives \(H^2\le1-\sigma^2+O_d(\sigma^4)\), hence \(H\le e^{-\sigma^2/4}\) for sufficiently small \(\sigma\). On \([\eta_d,M]\), the oscillation lower bound and the centered derivative upper bound give an image segment of length \(h>0\), \(h\le\pi\), and a uniform Lipschitz bound \(L_d\). At most one forbidden neighborhood of radius \(h/4\) meets its interior. A surviving interval of length at least \(h/4\) has preimage of length at least \(h/(4L_d)\) by the Lipschitz bound. Consequently
\[
1-H=\min_\theta\mathbb E[1-\cos(p(X)-\theta)]
\ge e^{-1}\frac{h}{4L_d}(1-\cos(h/4))>0.
\]
Reducing \(c\) gives the claimed exponential bound throughout this range. Zero variance is immediate.

**PROVED — CORRECT, lines 97–105.** For \(k\le d\), the covering lower bound for \(S\) dominates a fixed multiple of \(e^{-cv}\) because \((1+\sqrt{2v})e^{-cv}\) is bounded. Multiply the \(k\) individual comparisons and use \(k+1\le d+1\). This includes \(k=0\) and an empty remainder.

For \(k>d\), \(W=\sigma_{d+1}>M\ge1\). For each of the first \(d\),
\[
W^{1/d}H(Y_j)\le\min\{80d^6 W^{1/d}Q_{Y_j}(1),A_d\}.
\]
Growth therefore bounds \(Q_{Y_j}(W)\) below by a degree-dependent multiple of \(W^{1/d}H(Y_j)\), including the saturated case. For \(l=k-d\), the remainder has variance at most \(v+lW^2\). The covering bound and boundedness of \((1+\sqrt{2v}+\sqrt{2l})e^{-cv}2^{-l}\) give \(Q_U(W)\gtrsim_d H(U)\). Multiplication at radius \((d+1)W\) gains \(W\), and \(\lceil(d+1)W\rceil\le(d+2)W\) cancels it. This proves A, including ties and degree \(d=1\).

## 4. Gaussian quadratics

**PROVED — CORRECT, lines 109–121.** Represent the Gaussian vector as \(\mu+LZ\) and diagonalize the resulting real symmetric quadratic matrix. Orthogonal invariance preserves independence of the standard coordinates. Writing one term as \(\lambda Z^2+bZ\) gives \(\sigma^2=2\lambda^2+b^2\) by the normal moments. For an independent copy, the standardized difference and sum are independent normals \(D,S\), and the phase difference is \(D(2\lambda S+\sqrt2 b)\). Integrating first in \(D\), then in \(S\), gives \(H^2=A^{-1}e^{-b^2/A^2}\), \(A^2=1+4\lambda^2\).

With \(u=b/A\),
\[
-\log H=\tfrac14\log A^2+\tfrac12u^2
\ge\frac{\sigma^2}{2A^2}.
\]
This is at least \(\sigma^2/18\) for \(\sigma\le2\). Also \(\sigma^2/A^2\le u^2+1/2\), and \((x+1/2)^{1/4}e^{-x/2}\) is nonincreasing for \(x\ge0\). Thus \(\sqrt{\sigma}H\le2^{-1/4}\), implying \(H<3/5\) for \(\sigma>2\).

**PROVED — CORRECT, lines 123–132.** If \(1\le r\le\sigma\) and \(|\lambda|\le r\), then \(A^2\le5r^2\). Therefore
\[
\frac{\sigma H}{\sqrt r}\le 5^{1/4}\sqrt{u^2+1/2}\,e^{-u^2/2}
\le 5^{1/4}e^{-1/4}<6/5.
\]
The maximum occurs at \(u^2=1/2\). If \(|\lambda|>r\) and \(x=u^2>4\lambda^2\), replace \(5^{1/4}\) by \((1+x)^{1/4}\). The logarithmic derivative is \(1/[4(1+x)]+1/[2(x+1/2)]-1/2<0\) for \(x\ge4\), and the value at four is below one. Chebyshev and covering give \(Q(r)\ge2r/[3(1+\sqrt3)\sigma]\). Since \(2/[3(1+\sqrt3)]>6/25\), this suffices.

In the remaining case, completing the square fits \(|Z+z|\le h\) into a length-\(r\) interval for either sign of \(\lambda\). The paired density is \(2e^{-(s^2+z^2)/2}\cosh(sz)/\sqrt{2\pi}\) for \(0\le s\le h\). Integrating, using \(h<1\), \((z^2-u^2)/2\le1/2\), and \(A\ge2|\lambda|\), gives \(2\sqrt r\,H/(e\sqrt\pi)>\sqrt r\,H/5\). Equality \(u^2=4\lambda^2\) is included. Linear and constant terms require no division by \(\lambda\).

**PROVED — CORRECT, lines 134–141.** When \(k>2\), \(r=\lfloor\sigma_3\rfloor\ge2\) and \(\sigma_3<r+1\le3r/2\). For \(k\le2\), no large terms remain. Write \(D=1+\sqrt{2v}+\tfrac32\sqrt{2m}\). Then
\[
D H(U)\le(4+\tfrac32\sqrt{2m})(3/5)^m\le4.
\]
Indeed \(\sqrt{2v}e^{-v/18}\) peaks at \(v=9\) below three, and for \(m\ge1\) the ratio of successive bounds is at most \((3/5)\sqrt2<1\), with the first below four. Thus \(Q_U(r)\ge H(U)/8\). Two set-aside terms supply \(r/25\) times their joint modulus. With fewer terms \(r=1\) and the factor is at least \(1/25\). Increasing the combined radius to \(3r\) gives \(Q_Y(3r)\ge rH(Y)/200\). The integer \(r\) permits exactly \(r\) radius-three intervals. This proves B in every rank.

## 5. Symmetric factor

**PROVED — CORRECT, line 145.** Under the usual real-line definition of unimodality, the law has a unimodal density off the mode and may have an atom there. Conditional on a nonzero scale, every density layer is centered at zero and the atom contributes its full mass to the centered interval. A zero scale gives a point mass. Consequently
\[
|\mathbb E e^{iY}|\le\mathbb E|\mathbb E(e^{iY}\mid X')|
\le\Pr(|Y|\le2)\le2Q_Y(1).
\]
The common center justifies averaging before the covering step. For clarity, the paper could specify the real-line convention explicitly. A discrete unimodal probability mass function on a lattice would give a different claim.

## 6. Convex functions

**PROVED — CORRECT, lines 149–169.** With \(Y=f(X)\) and the log-concave input from Section 1, the epigraph is convex, so Prékopa's theorem gives log-concavity of \(G\). The small-ball bound excludes atoms. Concavity of \(\log G\) gives local absolute continuity and the stated monotone right derivative on \(0<G<1\). The supporting line at \(y\) gives \(G(y-1/h)\le G(y)/e\) for \(h>0\). The interval between these arguments has mass at least \(G(y)/2\) and radius \(1/(2h)\). This gives line 152, also trivially for \(h=0\).

At frequency one and \(C<1\), choose \(G(a)=C\). Write \(p=Gh\). The integration-by-parts bound is
\[
p(a)+p(b)+\int_a^b h\,dG-\int_{(a,b]}G\,dh
=2p(a)+2\int_a^b h\,dG,
\]
using the continuous \(G\) and right-continuous derivative. This accounts for downward jumps. Substituting line 152 and evaluating the integral gives
\[
(2C)^{1/\alpha}
\left[C^{1-1/\alpha}+\frac{\alpha}{1-\alpha}
(C^{1-1/\alpha}-1)\right]\le
\frac{2^{1/\alpha}C}{1-\alpha}.
\]
Restore the discarded mass \(C\) and pass to the upper endpoint by continuity. Apply the estimate to \(|t|f\) with constant \(C|t|^{-\alpha}\), using the trivial bound when this constant reaches one. Reflection treats concave functions. For \(\alpha\le1/2\), \(2(1-\alpha)\ge1\). Otherwise \(1-2^{1-1/\alpha}\le(\log2)(1-\alpha)/\alpha\le2(1-\alpha)\). The alternative coefficient follows.

**PROVED — CORRECT, lines 171–186.** The left tangent has slope \(1/N\), followed by increasing secant slopes \(1/(N l_j)\), with the final slope continued. This gives a finite convex function. On a chord \(x=\log(j/N)+s l_j\), so the input mass element is \(j l_j e^{s l_j}ds/N\) and the output before scaling is \((j+s)/N\). The density maximum on the chord is \((j+1)\log(1+1/j)\), decreasing because \(\log(1+1/j)<1/j\). On the left tail \(f_N(X)=(1-E)/N\) conditionally with \(E\) unit exponential, and the unconditional density there is \(e^{Ny-1}\) for \(y\le1/N\). Scaling by \(7/5\) gives the claimed density and small-ball bounds.

At \(t=10\pi N/7\), the chord integral is
\[
\frac{j l_j}{N}\int_0^1 e^{(l_j+2\pi i)s}\,ds
=\frac{l_j}{N(l_j+2\pi i)}.
\]
The tail gives \(1/[N(1+2\pi i)]\). All imaginary parts are negative, \(l_j\le1\), and \(\sum l_j=\log N\). This proves the lower bound in lines 176–177, including unbounded logarithmic growth at \(\alpha=1\).

For \(0<\beta=1-\alpha\le2/5\), rounding \(e^{1/\beta}\) upward costs at most the stated \((1+e^{-5/2})^{2/5}\) factor. Also \(1+\log N\ge(1+\beta)/\beta\), and the logarithmic derivative of \((10\pi/7)^{1-\beta}(1+\beta)\) is negative. The decimal comparison in line 180 can be made rational. Put \(p=314/100\), \(P=22/7\). Using \(p<\pi<P\) and \(e^{5/2}>12\) from the exponential series, the fifth power of the claimed coefficient divided by \(0.51^5\) exceeds
\[
\left(\frac{2p(7/5)}{(4P^2+1)(51/100)}\right)^5
(10p/7)^3(12/13)^2>1
\]
by integer multiplication. This proves the requested \(1/(2e\beta)\) lower bound.

For \(N=16\) the chord upper bound follows from the two adjacent endpoint values, and \(e^X\) is uniform on \([0,1]\). The conditional tail second moment is \(1/N^2\) with tail probability \(1/N\). Thus the stated bound \(1/3+1/N+1/N^2+1/N^3<0.41\) holds. The real-part bound at one exceeds \(1/2\), which dominates \(1/(2e\beta)\) for \(\beta>2/5\). This completes the example for the full range. The order comparison concerns \(\alpha\uparrow1\), with \(N\) allowed to depend on \(\alpha\).

## 7. Programs, examples and controls

**COMPUTED — CORRECT, lines 188–192, `programs/direct.py` lines 36–86 and `programs/analytic.py` lines 35–134.** I verified the seven hashes and ran the two Python files sequentially with bytecode writing disabled, comparing captured bytes against the two saved files. Both matched. I wrote and ran `referee.py` independently in the assigned working folder.

| Check | Independent method and range | Result |
|---|---|---|
| One variable | Equal-probability midpoint quantiles, \(32768\) points, \(d=1,\ldots,7\), tilts \(-6,0,6\), scales \(1,10,100,400\), binary search for each window end | Maximum sampled \(H/Q=0.999176626\) over 84 grids |
| Cubic pair | Product of separately normalized complex sums at \(512,8192,65536\) points per input | \(0.0678202465,\ 0.0678048465,\ 0.0678047873\) |
| Uniform scale mixture | Continuous averages of \(\sin(j)/j\) and \(1/j\) for \(j=1,\ldots,k\), \(k=1,8,64\) | Moduli \(0.841471,0.141641,0.016752\), centered masses \(1,0.339732,0.074123\) |
| Gaussian windows | Complex Gaussian integral and the proof's Chebyshev cover or shifted normal event on the released grid | 178 small-\(|\lambda|\), 7 large-shift and 71 vertex cases. Minimum proof lower bound divided by \(\sqrt r H\) was \(0.297440\) among nonzero floating-point moduli |
| Gaussian sums | Direct complex product for \(n=1,2,3,10,100,1000\) | All six moduli and variance lower bounds agreed to displayed precision |
| Polygon | Chord-coordinate quadrature with 80 panels, tail integration to 40 with step \(1/1024\), and a separate sum of imaginary parts | At \(N=65536\), \(8.606105\) and \(8.610177\) |

The Gaussian grid used \(\lambda\in\{0,0.125,0.9,1,1.01,2,8,64,1024,-4\}\), \(b\in\{0,0.25,1,2,4,10,50,500\}\). For each \(\sigma>2\) the four radii were \(1,\sqrt{\sigma},\lfloor\sigma\rfloor,\sigma\). This counts parameter-radius entries, including any repeated radii. My proof-based mass lower bounds use different windows from the released sampled maximum \(1.079076\) in ratio units. Some moduli underflow to zero, so the floating-point inequality in those cases is vacuous. The analytic proof covers them.

The released cubic output convolution gives \(0.0677687\). The sum of input bin indices \(i+j\) localizes the true sum to an interval of length \(2/n\), and \(2n-1\) consecutive such indices span length two. This justifies the inner-window construction in `analytic.py` lines 112–116 in exact arithmetic. The phase at the bin midpoint is a quadrature approximation. The paper correctly reports the two different approximations. Its direct polygon value is \(8.604493\) with 48 panels in the uniform variable. My chord-coordinate calculation used a different discretization.

**PROVED — CORRECT, lines 192 and 171–186, adverse examples.**

- **Convex endpoint.** For \(N=65536=2^{16}\), line 177 at \(\alpha=1\) gives at least \(2\pi(10\pi/7)(1+16\log2)/(4\pi^2+1)>6\), already using \(\log2>0.69\). The small-ball constant is \(2\), so multiplier three fails.
- **Variance-only estimate.** For \(Y=10^6Z^2\), \(\sigma=\sqrt2\,10^6\) and \(H=(1+4\cdot10^{12})^{-1/4}\). The fourth power of \(\sigma H/200\) is \(4\cdot10^{24}/[200^4(1+4\cdot10^{12})]>1\). The ratio is approximately five.
- **Unrestricted density.** Take density \(k^{-1}\sum_{j=0}^{k-1}{\bf1}_{[2\pi j,2\pi j+1]}\). Then \(Q(r)\le\min(1,2r/k)\le(2r/k)^{0.7}\), and \(|\phi(1)|=|\int_0^1e^{ix}dx|=2\sin(1/2)\). For \(k=64,1024\), the ratios to \(6(2/k)^{0.7}\) are approximately \(1.80803,12.59183\). Even \(2\sin(1/2)\ge1-1/24\) suffices for both rejections. The ratios diverge as \(k\) grows. These disconnected supports fall outside the source's log-concavity assumption.

## What failed

**COMPUTED.** My first Gaussian check mistakenly imposed \(\sqrt{\sigma}H<0.6\) for \(\sigma>2\). It failed. For \(b=0\), \(|\lambda|\to\infty\), the product tends to \(2^{-1/4}\). The paper correctly applies \(3/5\) to \(H\) alone. I corrected the independent test to check both displayed bounds separately and reran it successfully.

The environment denied the requested priority adjustment with `setpriority: Operation not permitted`. The short Python calculation continued. I made no further attempt to change process priority.

## What I did not check

I did not run `run_checks.sh` in the read-only release because it creates a temporary directory there. I verified the hashes and program outputs separately. I did not certify floating-point errors, independently reproduce every sampled maximizing center or every inverse-branch bin, test other platforms, or formally verify the proofs. I checked the cited statements and relevant source passages, without auditing all proofs in the references or the historical search account on line 201. I found no resolution here of the unrestricted conjecture.
