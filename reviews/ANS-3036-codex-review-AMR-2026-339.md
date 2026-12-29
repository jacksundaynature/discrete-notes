# Independent referee report — Which radial transforms give hyperbolically convex level sets?, earlier draft

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-339](../papers/radial-transform-rigidity/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently reproduced both finite grids. A second separate OpenAI Codex session checked the proofs against the earlier solution and reproduced the exact counts. No proof repair was required. The revised comparison, new title and other publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `204d76cc0f3948ce1b169c40494f63e19a1f815166936b6ea8c4a30d9d292c59`.

CORRECT

**PROVED — CORRECT.** The fixed-level scalar criterion, the reduction to disk automorphisms, the sign rule, the all-level classification and both differential criteria hold as stated. The strict inequality is preserved at jumps. The negative-level proof covers a geodesic through either origin, including the case \(g'(0)=0\).

**COMPUTED — CORRECT.** I reproduced both finite grids independently, verified the seven listed SHA-256 digests and obtained byte-for-byte matches with both saved outputs. The floating-point check has a small rounding effect at \(T=0\), detailed below. It does not affect the reported tests.

Line references below refer to `paper.md`, version 1, unless a program is named.

## 1. Source, quantifiers and summary

**PROVED — CORRECT, lines 9–17 and 143–144.** I read Problem 5.4 in both versions of the source. It fixes a real \(\mu\), takes strictly increasing real-valued functions on \([0,\infty)\), uses the two radii about zero and a strict sublevel inequality, and quantifies over every holomorphic disk self-map. Definition 2.2 requires containment of the joining geodesic segment. It imposes no openness or nonemptiness condition. The distance in §2 is \(\log((1+\rho)/(1-\rho))=2\mathop{\mathrm{artanh}}\nolimits\rho\), with \(\rho\) the pseudohyperbolic distance. These details agree with the paper. [Preprint, §§2 and 5](https://arxiv.org/pdf/2411.10222v1#page=13) · [Published version, p. 662](https://ems.press/content/serial-article-files/52381#page=16)

**PROVED — CORRECT, lines 19–25.** The summary has the same scope as Theorems 1–3. In particular, only the differential criteria require the additional regularity and range assumptions. For the comparison with the source, writing \(s=r(z)\) and \(t=r(f(z))\) gives
\[
\log\cosh(s/2)-\log\cosh(t/2)
=\tfrac12\log\frac{1-|f(z)|^2}{1-|z|^2}.
\]
Thus the threshold is \(e^{2\mu}>1\) for positive levels. The identity transform at negative levels is the centered case of the source's distance theorem. Both comparisons are accurate. [Theorem 3.1](https://arxiv.org/pdf/2411.10222v1#page=5) · [Theorem 4.1](https://arxiv.org/pdf/2411.10222v1#page=9)

Theorem 2 below gives \(\log\cosh s\) at every level, hence at each prescribed nonzero level and throughout any open interval. Its derivative at zero is zero, excluding a positive multiple of \(s\). Its limiting slope is 1, so a matching multiple of \(\log\cosh(s/2)\) would need coefficient 2. The resulting second derivative at zero is \(1/2\), whereas that of \(\log\cosh s\) is 1. This answers both follow-up questions as worded. [Problem 5.4 and follow-up questions](https://arxiv.org/pdf/2411.10222v1#page=13)

## 2. Theorem 1 — Fixed-level criterion

**PROVED — CORRECT, lines 29–44 and 46–64.** I checked the differential estimate and the direction of interpolation first.

The diameter \(x\mapsto\tanh(x/2)\) has distance \(|x-y|\) between parameters \(x,y\) by the subtraction formula for \(\tanh\). Disk automorphisms preserve this distance and move any point and direction to any other. We can therefore center the parameter at any point of a unit-speed geodesic and write the geodesic as \(M(\tanh(x/2))\).

Rotate the output so that \(f(M(0))=p\in[0,1)\). Applying the inverse translation at \(p\) gives a disk map \(w\) fixing zero. Write \(w(z)=\alpha z+\beta z^2+O(z^3)\). Schwarz's lemma gives \(|w(z)/z|\le1\). If this quotient attains modulus 1 inside, it is a unimodular constant and \(\beta=0\). Otherwise Schwarz–Pick at zero gives \(|\beta|\le1-|\alpha|^2\).

With \(t=2\mathop{\mathrm{artanh}}\nolimitsp\), \(w=w(\tanh(x/2))\), and \(v=\cosh r(f(\gamma(x)))\), direct expansion of \((1+|f|^2)/(1-|f|^2)\) gives
\[
v=\cosh t\,\frac{1+|w|^2}{1-|w|^2}
 +\sinh t\,\frac{2\Re w}{1-|w|^2}.
\]
Since \(w=\alpha x/2+\beta x^2/4+O(x^3)\),
\[
v''(0)=|\alpha|^2\cosh t+\Re\beta\,\sinh t
\le \cosh t-(1-|\alpha|^2)e^{-t}\le v(0).
\]
This includes \(p=0\) and constant maps. For automorphisms \(w\) is a rotation, giving equality. Recenter at every point to obtain \(v''\le v\) and, by the identity map, \(u''=u\) for \(u=\cosh r(\gamma)\).

The unique solution of \(Y''=Y\) with prescribed values at \(0,d\) is the paper's \(L\) evaluated at \(x\). If \(V''\le V\), subtract this solution. At a negative interior minimum the difference would have second derivative at most its negative value, contradicting the minimum condition. Hence \(V\ge L\). Applying this to \(u\) and \(v\) gives the asserted input radius \(S\) and the first output bound whenever the inverse cosines are defined.

**PROVED — CORRECT, lines 64–68.** I checked both branches, including sharpness with strict endpoint membership.

Two radii \(a,b\) at distance \(d\) must satisfy \(|a-b|\le d\le a+b\). Conversely, points of moduli \(\tanh(a/2),\tanh(b/2)\) at angles differing by \(0,\pi\) give the extreme distances \(|a-b|,a+b\). Continuity supplies all intermediate values, including the degenerate case of a zero radius. This proves realizability for the input and for the output when \(t_0+t_1\ge d\). It also proves that the corresponding interpolated cosines are at least 1. Any two ordered pairs at distance \(d\) are related by an automorphism, since moving their first points to zero leaves second points of equal modulus. Such a map realizes \(T\) exactly in the first branch, including \(t_0+t_1=d\).

If \(t_0+t_1<d\), Schwarz–Pick and the triangle inequality give the three lower bounds \(0,t_0-x,t_1-(d-x)\). For necessity, let \(c\) be the closest point to \(x\) in \([t_0,d-t_1]\). The target diameter with signed parameter \(y-c\) has endpoint radii \(c,d-c\), each at least the prescribed bound. At \(x\) its radius is exactly
\[
|x-c|=\max(0,t_0-x,t_1-d+x).
\]
An automorphism realizes this parametrized segment by matching the ordered endpoints. Increasing the output radii at the endpoints preserves their strict membership. Thus failure at \((S,T)\) gives an actual automorphism counterexample even for a discontinuous transform. Conversely, the actual output radius is at least \(T\), so passing the scalar test suffices for every holomorphic map. The endpoint restrictions follow from the triangle inequality and contraction. Coincident input endpoints require no test.

For \(\mu\le0\), strict membership forces \(t_i>s_i\), hence \(t_0+t_1>d\). At zero, both coefficients of \(L\) are positive, so \(T>S\). No inverse of \(\Phi\), continuity or unboundedness enters this proof.

## 3. Theorem 2 — Sign rule and rigidity

**PROVED — CORRECT, lines 72–82.** For \(b>-1\) both logarithm arguments are positive. With \(A=e^\mu\), \(B=b(A-1)\), the condition is \(F=Av+B-u>0\). We have \(F''-F=A(v''-v)-B\le-B\). If \(B\ge0\), interpolation gives a strictly positive interior value from two strictly positive endpoint values.

For the other sign, put \(M_p(z)=(p+z)/(1+pz)\) for real \(p\), and choose
\[
p=\sqrt{\frac{C-1}{C+1}},\qquad q=\sqrt{\frac{D-1}{D+1}},
\qquad \gamma(x)=M_p(i\tanh(x/2)),\qquad f=M_q\circ M_{-p}.
\]
For real \(h=\tanh(x/2)\),
\[
\frac{1+|M_p(ih)|^2}{1-|M_p(ih)|^2}
=\frac{1+p^2}{1-p^2}\frac{1+h^2}{1-h^2}=C\cosh x.
\]
The same computation with \(q\) gives \(D\cosh x\). If \(B<0\), take \(D>\max(1,(1-B)/A)\) and \(C=AD+B\). Then \(F=B(1-\cosh x)\) vanishes at zero and is positive on both sides. Since \(A-1\) has the sign of \(\mu\), the criterion is precisely \(b\mu\ge0\).

**PROVED — CORRECT, line 84.** Let \(J(y)=\Phi(\mathop{\mathrm{arcosh}}\nolimits(e^y))\) on \(y\ge0\). Choose \(C=e^a,D=e^b\) in the preceding construction. With \(h=\log\cosh x>0\), the difference at either endpoint \(\pm x\) is \(J(a+h)-J(b+h)\). If this were smaller than \(J(a)-J(b)\), the latter as level would exclude the midpoint and accept both endpoints. Thus the endpoint difference is at least the midpoint difference. Exchanging \(a,b\) reverses the inequality. Every \(h>0\) occurs, so setting \(b=0\) gives additivity of \(J-J(0)\) on the nonnegative half-line. For \(c=J(1)-J(0)>0\), additivity gives \(J(q)-J(0)=cq\) at every nonnegative rational \(q\). Squeezing by rationals from both sides proves the formula everywhere. Substitution gives \(\Phi(s)=c\log\cosh s+J(0)\). Conversely, the constant cancels and division by \(c>0\) reduces the claim to the sign rule with \(b=0\).

## 4. Theorem 3 — Differential tests

**PROVED — CORRECT, lines 88–105.** Continuity, strict increase and unboundedness give range \([\Phi(0),\infty)\), so \(g\) exists everywhere, is increasing and satisfies \(g(s)>s\). An automorphism carries any oriented unit-speed geodesic to any other with matching parameter, by matching the point and tangent at zero. Theorem 1 therefore permits independent input and target geodesics.

For a starting radius \(s>0\), replace \(i\) in the preceding computation by a unit complex number with real part \(p\). The cross term gives
\[
\cosh s(x)=\cosh s\cosh x+p\sinh s\sinh x.
\]
Thus \(s'(0)=p\) for every \(p\in[-1,1]\). Differentiating twice yields \(s''=\coth s(1-s'^2)\) away from zero. The distance to zero is 1-Lipschitz along the geodesic and equals \(|x-x_0|\) at a passage through zero. These facts apply to the target as well.

### Positive levels

**PROVED — CORRECT, lines 90 and 107–113.** Membership is \(s<g(t)\). If \(v>u\ge0\) and \(g(v)>g(u)+v-u\), take input radius \(x\ge0\) and target signed diameter coordinate \(x-g(u)+u\). At \(0\) membership holds since \(g>0\). At \(g(u)+v-u\) it holds by the assumed inequality. At the strictly intervening \(g(u)\) there is equality, including when \(u=0\). This proves the Lipschitz condition, hence \(0\le g'\le1\).

For \(t>0\) use target radius \(t+x\) locally and input profile \(G(t)\cosh x+G'(t)\sinh x\). Its initial radial velocity is \(G'(t)/\sinh g(t)=g'(t)\), so it is feasible. The difference between \(G(t+x)\) and this profile has value and derivative zero at zero. If \(G''(t)>G(t)\), it is strictly positive on both nearby sides, excluding the midpoint. At \(t=0\), \(G(|x|)-G(0)\cosh x=G'(0)|x|+o(|x|)\) gives the same contradiction for \(G'(0)>0\). Monotonicity supplies the other bound.

Conversely, \(G'\cosh t-G\sinh t\) starts at zero and has derivative \((G''-G)\cosh t\le0\). Hence \(G'\coth t\le G\) for \(t>0\). Along a target geodesic,
\[
(G(t(x)))''=G''(t)t'^2+G'(t)\coth t(1-t'^2)\le G(t).
\]
At the origin the even extension is \(C^2\) because \(G'(0)=0\) and the assumed second derivative extends one-sidedly. The bound follows there by continuity. Subtracting \(\cosh s\) and interpolating proves strict membership throughout the segment.

### Negative levels

**PROVED — CORRECT, lines 91–99 and 115–120.** Membership is \(t>g(s)\). At \(s>0,t=g(s)\), take velocities \(p,mp\) with \(m=g'(s)\ge0\), \(|p|\le1\), \(|mp|\le1\). Then \(g(s(x))-t(x)\) has value and derivative zero. A negative second derivative would admit both nearby sides and exclude the center. The necessary inequality is therefore
\[
g''p^2+m\coth s(1-p^2)-\coth g(s)(1-m^2p^2)\ge0.
\]
It is affine in \(p^2\). At zero it gives \(m\coth s\ge\coth g(s)\). At \(p^2=1\) for \(m\le1\) it gives \(g''\ge(1-m^2)\coth g(s)\). At \(p^2=1/m^2\) for \(m>1\) it gives \(g''\ge-m(m^2-1)\coth s\). At \(m=1\) both expressions give zero. At \(m=0\) the first inequality already fails. The endpoint tests exhaust the feasible interval.

**PROVED — CORRECT, lines 122–128.** Write \(H=g(s(x))\), \(V=\cosh t(x)\). The preceding inequality implies
\[
H''\ge\coth H(1-H'^2)
\]
where \(s>0\) and \(|H'|\le1\). Suppose two accepted endpoints enclose a point with \(H\ge t\). Choose \(0<\epsilon<\min_{\rm endpoints}(t-H)\). Then \(K=H+\epsilon\) gives \(R=\cosh K/V<1\) at the endpoints and \(R>1\) at the failure. An interior maximum above 1 follows.

If \(s=0\) there and \(g'(0)>0\), the right derivative of \(R\) minus its left derivative is \(2g'(0)\sinh K/V>0\), impossible at a maximum. If \(g'(0)=0\), the even extension is \(C^2\). At every remaining candidate \(V\) is smooth even when \(t=0\), with \(|V'|\le\sinh t\) by the geodesic profile. Thus
\[
|K'|\tanh K=|V'/V|\le\tanh t<\tanh K .
\]
Consequently \(|K'|<1\) in a neighborhood. The inequality for \(H\) extends by continuity at a smooth passage through zero. Since \(H>0\), \(K>H\) and \(\coth\) is strictly decreasing,
\[
K''\ge\coth H(1-K'^2)>\coth K(1-K'^2).
\]
It follows that \((\cosh K)''>\cosh K\). At the maximum, \(V''=V\) and \(R'=0\) give \((\cosh K)''-\cosh K=R''V>0\), contradicting \(R''\le0\). This establishes sufficiency even when the original failure is equality alone.

## 5. Examples and computations

**PROVED — CORRECT, lines 137–139, `disk.py` lines 72–96 and `extrema.py` lines 48–67.** Put \(h=\log2\), so \(\tanh(h/2)=1/3\) and \(\cosh h=5/4\). For each automorphism take \(C=AD+b(A-1)\) and the map in §3 above. The midpoint margin is zero and the endpoint margin is \(-b(A-1)/4\).

| \(A\) | \(b\) | \(D\) | \(C\) | Margin at each endpoint |
|---:|---:|---:|---:|---:|
| \(2\) | \(-1/2\) | \(1\) | \(3/2\) | \(1/8\) |
| \(1/2\) | \(1/2\) | \(65/16\) | \(57/32\) | \(1/16\) |
| \(2\) | \(-1/3\) | \(1\) | \(5/3\) | \(1/12\) |
| \(1/2\) | \(15/14\) | \(25/7\) | \(5/4\) | \(15/112\) |

For rows two and four use \(N=8,7\), respectively, and replace \(f\) by
\[
M_{(N-1)/(N+1)}\bigl((-iM_{-p}(z))^2\bigr).
\]
On \(\gamma(x)\) the squared term is \(\tanh^2(x/2)\). The real diameter addition formula gives
\[
e^t=N\frac{1+\tanh^2(x/2)}{1-\tanh^2(x/2)}=N\cosh x.
\]
At zero this gives the same \(D=(N+N^{-1})/2\). At the endpoints the margins are
\[
\frac{10+1/10}{4}-\frac14-\frac{57}{32}\frac54=\frac{31}{640},
\qquad
\frac{35/4+4/35}{4}-\frac{15}{28}-\frac54\frac54=\frac{33}{280}.
\]
The exact program rotates the construction by using \(M_{ip}(x)\) for real disk coordinate \(x\), with output \(M_{iq}(x)\) or \(M_q(x^2)\). Rotation preserves the profiles.

For the jump example use \(C=5/3,D=5/4\) in the paired construction. At the endpoints \(u=25/12,v=25/16\), both above \(5/4\). The weighted ratio is \(4/3\). At zero \(u=5/3,v=5/4\), giving \(8/3\) with the lower assignment and \(4/3\) with the upper assignment. The strict threshold \(8/3\) gives exactly the two membership patterns printed. Both assignments are strictly increasing.

For the exponential control \(D=5/4\) gives \(e^{t(0)}=2\), while \(e^{t(h)}=(25+\sqrt{369})/16>5/2\). Dividing by \(\cosh h\) gives a value greater than \(2.1\), as required by the program's stronger rejection threshold.

**COMPUTED — CORRECT, line 134 and `disk.py` lines 9–69.** My independent program represented a point by a quotient of Gaussian integers and evaluated its squared modulus by a ratio of integer norms. For indices \(i<j\) I used
\[
\sinh d_{ij}=\frac{12(j-i)(36-ij)}{(36-i^2)(36-j^2)},
\]
obtained from \(2\mathop{\mathrm{artanh}}\nolimits(j/6)-2\mathop{\mathrm{artanh}}\nolimits(i/6)\). I cross-multiplied the interpolation inequalities. For each valid shift and scale I formed the set of accepted indices, checked every index between each accepted pair \(i<k\), and counted \(k-i-1\) interiors.

On \(i=-4,\ldots,4\), the four translations and five map choices in line 134 give \(\binom93 4^3\cdot5=26{,}880\) comparisons, counting repeated constant maps as in the paper. Equality occurred exactly 5,376 times, all in degree one. The 17 valid parameter pairs gave the following counts.

| Map degree | Accepted endpoint tests |
|---:|---:|
| 0 | 29,016 |
| 1 | 66,226 |
| 2 | 52,331 |
| 3 | 44,364 |
| 4 | 39,339 |
| **Total** | **231,276** |

All accepted pairs passed at every intervening grid index.

**COMPUTED — CORRECT, line 135 and `extrema.py` lines 9–46.** I used a separate minimization. For middle radius \(y\), left and right lengths \(l,r\), and endpoint lower bounds \(a,b\), the two deficits in hyperbolic cosine are
\[
L+Pz,\quad R-Qz,\qquad
L=\cosh a-\cosh y\cosh l,\quad R=\cosh b-\cosh y\cosh r,
\quad P=\sinh y\sinh l,\quad Q=\sinh y\sinh r .
\]
Here \(z\in[-1,1]\) is the initial radial velocity for \(y>0\). The maximum of these two affine functions is minimized by clipping \((R-L)/(P+Q)\) to \([-1,1]\), or by any direction at \(y=0\). This follows from their opposite slopes. I evaluated that minimum at \(T\) and, when \(T>10^{-6}\), at \(T-10^{-6}\), with \(10^{-13}\) slack in cosine coordinates. I also bisected in \(y\) on \([0,5]\) for 50 steps as a numerical cross-check.

For \(4l,4r\in\{1,\ldots,5\}\), \(4a,4b\in\{0,\ldots,12\}\), \(|a-b|\le l+r\), the counts were as follows.

| \(a+b\) versus \(l+r\) | \(T\le10^{-6}\) | \(T>10^{-6}\) | Total |
|---|---:|---:|---:|
| Below | 375 | 200 | 575 |
| Equal | 25 | 150 | 175 |
| Above | 0 | 2,325 | 2,325 |
| **Total** | **400** | **2,675** | **3,075** |

All 3,075 upper tests and all 2,675 lower probes gave the stated outcomes. The released program bisects in direction and uses radius slack, as described. I reran both released programs with assertions enabled and compared their output directly with the saved bytes. Both matched.

## What failed

**COMPUTED — CORRECT as qualified, lines 135–137.** On the 25 cases \(a=l,b=r\), the exact interpolated argument is \(\sinh(l+r)/\sinh(l+r)=1\). In my run, seven evaluations gave a positive radius of approximately \(2.10734\times10^{-8}\) after `acosh`. This stayed below the \(10^{-6}\) cutoff. The maximum absolute difference between my radius search and the direct formula over the full grid was approximately \(2.11\times10^{-8}\). The paper accurately describes the lack of interval certification.

**PROVED — CORRECT, lines 137–139.** The deliberately invalid sign choices fail at equality at the midpoint, the lower jump assignment excludes the midpoint, and exponential interpolation overestimates the middle value. These controls behaved as claimed. I found no missing mathematical step or counterexample to the stated theorems.

## What I did not check

**OPEN — Scope of this review.** I did not independently reconstruct the historical search record in line 146, audit the provenance statements in line 5, or verify the proofs of the cited articles in full. I checked the relevant source definitions, theorem statements, problem and follow-up questions, and read the introduction and selected results of the [second cited article](https://arxiv.org/pdf/2511.00227). I did not run the shell wrapper in the read-only release directory because it creates a temporary directory there. I verified the hashes and compared both program outputs in memory. I did not certify floating-point errors by interval arithmetic or formally verify the proofs.
