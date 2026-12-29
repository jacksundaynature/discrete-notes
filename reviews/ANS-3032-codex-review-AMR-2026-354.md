# Referee report on *Eventual strict increase of the orthogonal speed of parabolic maps*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-354](../papers/parabolic-orthogonal-speed/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently reproduced the step and kernel checks and verified the rational orbit. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `aa7801c13e733e834f78d99c64e74b93010d9dbb17e5e69bccdd223d71566a05`.

CORRECT

# Referee report on *Eventual strict increase of the orthogonal speed of parabolic maps*

**PROVED — CORRECT.** The theorem holds for every fixed starting point and every fixed geodesic ray with endpoint the Denjoy–Wolff point. The proof gives eventual **strict** increase, including at zero hyperbolic step. The threshold may depend on the map, starting point and ray. I found no gap in the estimates, the passage from a subsequence to the full orbit, or the treatment of infinite representing measures.

**COMPUTED — CORRECT.** I reproduced the reported finite checks independently and reran the release checks on a scratch copy. All seven digests and both saved outputs matched. The analytical proof uses no finite check.

**OPEN — Outside the result.** The argument establishes convergence of the corrected coordinate and boundedness of the uncorrected one. It leaves convergence of the latter and the extension to general curves untreated.

Line references below refer to `paper.md` unless a program is named.

## 1. Source, quantifiers and reduction

**PROVED — CORRECT, lines 9–27 and 249–250.** I read the definitions, Example 3.2 and concluding question in Christodoulou and Zarvalis. The quotation at line 15 agrees with §6, p. 23. The source distinguishes eventual increase from eventual strict increase and gives the positive-step argument for the orbit of \(1\) projected onto \([1,\infty)\). Its Example 3.2 uses more general curves. The manuscript answers the geodesic question with the stronger strict conclusion. The usual speed takes the observer and starting point equal. Theorem 1.1 of Betsakos and Karamanlis concerns strict increase for non-elliptic continuous semigroups, as stated. [Christodoulou–Zarvalis, pp. 2–5](https://arxiv.org/pdf/2506.19562#page=2) · [Example 3.2](https://arxiv.org/pdf/2506.19562#page=10) · [§6, p. 23](https://arxiv.org/pdf/2506.19562#page=23) · [Betsakos–Karamanlis, Theorem 1.1](https://arxiv.org/pdf/2209.09505#page=3)

**PROVED — CORRECT, lines 29–37.** In the right half-plane, Julia’s inequality at infinity gives \(\Re F(z)\ge\Re z\), and the angular derivative condition gives \(F(R)/R\to1\). The Denjoy–Wolff theorem gives \(|z_n|\to\infty\). If \(\Re p\) vanishes anywhere, the minimum principle and holomorphicity give \(p=i b\) with \(b\ne0\). Then the squared modulus increment is \(2b(y_0+nb)+b^2\), eventually positive.

Otherwise \(\Re p>0\). For real \(s\ge1\),
\[
4x\cosh^2 d_{\mathbb H}(z,s)=s+2x+|z|^2/s.
\]
Its derivative in \(s\) is \(1-|z|^2/s^2\), giving the unique minimizer \(\max(1,|z|)\), including at \(|z|=1\). The distance from \(1\) is eventually \(\frac12\log|z|\). For an independent observer \(u\), the same derivative calculation with \(u\) in place of \(z\) gives strict increase once \(s>|u|\). Normalizing at the ray origin therefore covers the additional assertion at line 37. Finally,
\[
|F(z)|^2-|z|^2=2\Re(\bar z p(z))+|p(z)|^2.
\]
The radial inequality proved in the paper suffices.

## 2. Hyperbolic step and positive step

**PROVED — CORRECT, lines 41–81.** The distance formula gives \(r=\delta/\sqrt{1+a}\). Schwarz–Pick makes \(r_n\) nonincreasing, and \(r\ge\delta/\sqrt{1+\delta}\) gives the asserted boundedness and zero-step equivalence.

The two half-plane-to-disc coordinates in lines 51–55 send the base points to zero, so Schwarz’s lemma gives \(g\), allowing constant unimodular values. Solving for the displacement gives
\[
\frac{p(z+up(z))}{p(z)}
=1+\frac{ua g(\zeta_u)}{1-u\lambda d_u/2}.
\]
Subtracting \(1+ua\) gives the stated \(uE_u\). In particular,
\[
\lambda_{n+1}=\lambda\left(1+\frac E{1+a}\right),\qquad
(1+a)(a'-a)=\Re(\lambda E).
\]
Thus the numerator of the relative squared step loss is
\[
\Re(\lambda E)-2(1+a)\Re E-|E|^2
=-\Re((2+\bar\lambda)E)-|E|^2.
\]
With \(d=d_1\) and \(k=1-\lambda d/2\), substitution gives
\[
\frac{|2+\lambda|^2}{|k|^2}
\left(-\frac a2\Re d+\frac{a^2}4|d|^2-\frac{a^2}4|d|^2\right)
=\frac{|2+\lambda|^2D}{2|k|^2}.
\]
For \(\delta\le1/8\), the bounds at line 81 give \(a'<1/4\). Since \(0\le s/r\le1\),
\[
r-s\ge\frac{r}{2}(1-s^2/r^2)
\ge\frac{\delta D}{(9/8)^{3/2}(5/4)(9/8)^2}
\ge\frac{\delta D}{3}.
\]
This includes equality \(D=0\) and the endpoint \(\delta=1/8\).

**PROVED — CORRECT, lines 83–92.** If \(r_n\to l>0\), the identity and boundedness imply \(D\to0\). The disc bound gives \(|d|^2\le-2\Re d\), and
\[
|k|\ge\frac{|2+\lambda|-|\lambda|}{2}
=\frac{2(1+a)}{|2+\lambda|+|\lambda|}.
\]
Hence \(E\to0\) and consecutive normalized displacements differ by \(o(1)\). Along any subsequence with \(a_n\to c\), each fixed shift also tends to \(c\). Multiplying the \(m\) real-part ratios gives the stated limit. Contracting first by \(F^n\) and comparing the endpoints with \(R,F^m(R)\) yields
\[
\tfrac12 m\log(1+c)\le 2d_{\mathbb H}(z_0,R)+m d_{\mathbb H}(R,F(R)).
\]
Divide by \(m\), take \(m\to\infty\) for fixed \(R\), then \(R\to\infty\). This forces \(c=0\). Consequently \(|\Im\lambda_n|\to l\), and a sign change on the tail would contradict the vanishing consecutive differences. The heights eventually have the sign of their increments because the latter have magnitude at least \(lx_0/2\). Then \(x\Re p+y\Im p>0\).

## 3. Corrected primitive at zero step

**PROVED — CORRECT, lines 96–118.** A primitive exists since \(p\) is nonvanishing on the simply connected half-plane. The pseudohyperbolic distance of the segment points is
\[
\frac{(1-u)\delta}{|2+\lambda+u\bar\lambda|}\le\delta/2.
\]
For \(g_1=g(\zeta_1)\), Schwarz–Pick gives
\[
|g(\zeta_u)-g_1|\le\frac{\delta/2}{1-\delta/2}(1-|g_1|^2)
\le\frac{16}{15}\delta D/a.
\]
The constant unimodular case has zero difference. Since \(D/a\le |d_1|\), this gives \(|d_u|\le(17/15)|d_1|\). The coefficients multiplying \(\delta D\) in the two estimates at line 108 are bounded respectively by
\[
\frac{17}{16}\left(\frac{16}{15}+\frac{(17/15)^2}{7/8}\right)<3,\qquad
2\left(\frac{17}{16}\frac{17}{15}\frac87\right)^2<4.
\]
The second estimate uses \(a\le\delta\). Neither estimate divides by \(D\).

**PROVED — CORRECT, lines 120–140.** Put \(P=1+ua\). The exact remainder after the linear term in \(1/(P+uE_u)\) is \(u^2 E_u^2/[P^2(P+uE_u)]\). The lower bound \(6/7\) on the last denominator factor follows from \(|a+E_u|\le a/(1-\delta)\). Also,
\[
\Im((1+u\lambda/2)L)=(1+ua/2)B-\tfrac u2\Im\lambda\,D.
\]
Thus the total error coefficient is at most \(4(7/6)+3+1/2<9\). Differentiating \(u^2/[2(1+ua)]\) gives the integrand in line 124, so the main term is \(-B/[2(1+a)]\).

For the correction, the two argument changes come from \(1+v\) and \(1+\lambda v/(2+\lambda)\), with \(v=E/(1+a)\). Both perturbations have modulus below \(1/3\). The original arguments lie in \((-\pi/2,\pi/2)\), so their differences lie in \((-\pi,\pi)\) and agree with the principal arguments of the ratios. The logarithm remainders in the half difference cost at most \(|v|^2\le4\delta D\). The linear term is \(\Im(E/((1+a)(2+\lambda)))\), whose replacement by \(B/[2(1+a)]\) costs at most \(3\delta D/2\). This verifies the stated bound of \(8\delta D\).

The main terms cancel. On the zero-step tail,
\[
\sum_{n\ge N}|\Delta(H+G)|\le 51\sum_{n\ge N}(r_n-r_{n+1})\le51r_N.
\]
The manuscript’s constant 60 is valid. Boundedness of \(G\) gives boundedness of \(H\), exactly what the later proof uses.

## 4. Inward displacements and the measure

**PROVED — CORRECT, lines 144–161.** Since \(\Re q>0\), the positive harmonic real part on the disc has the Poisson representation described at line 152. For fixed interior \(\xi\), the kernels at \(\xi/r\) converge uniformly on the circle as \(r\uparrow1\), justifying passage against the bounded-mass measures. The atom at \(1\) gives \(Az\). For the other points the transformed kernel is \((1+t^2)/(z-it)-it\). This gives the displayed weight and compensation sign. The imaginary primitive of the Cauchy kernel is \(\arg(z-it)\). Adding \(\frac\pi2\mathop{\mathrm{sgn}}\nolimits{}t\) cancels its constant tail, and subtracting \(xt/(1+t^2)\) cancels the leading \(x/t\) term. The bracket and its first derivatives are locally uniformly \(O(|t|^{-2})\) at infinity. Local finiteness handles bounded \(t\), including an atom at zero.

**PROVED — CORRECT, lines 163–184.** One has \(J=\Re(\bar z p)/|p|^2\). At height zero \(J=xU>0\). For infinitely many nonpositive values one may choose a common height sign and, if necessary, use \(\overline{F(\bar z)}\). Adding \(xJ/y\) to \(H\) cancels \(bx\) and the compensation, while \(Axy+(x/y)A(x^2-y^2)=Ax^3/y\). The atom contributes
\[
\arctan v+\tfrac\pi2\mathop{\mathrm{sgn}}\nolimits{}t+
\frac{x/y+v}{1+v^2}.
\]
For \(t>0\), \(\phi' =2/(1+v^2)^2\) and \(\phi(-\infty)=-\pi/2\) prove positivity, with the stronger bound \(\pi/2\) for \(t\le y\). At \(t=0\), \(v=y/x>0\). For \(t<0\), the tail integral in lines 174–177 is at most \(1/[v(1+v^2)]\), and \(1/v<x/y\). This verifies the sign even for arbitrarily large negative \(t\).

On selected indices this nonnegative expression is bounded above by \(H\). A bounded-height subsequence forces \(x\to\infty\), so \(Ax^3/y\) diverges if \(A>0\). Otherwise \(U>0\) requires a bounded interval of positive measure. On it \(v\to0\) uniformly and the \(x/y\) term diverges uniformly while the other terms stay bounded. Thus selected heights tend to \(+\infty\). The bound on \((0,y]\) gives finite positive-side mass, and local finiteness includes the atom at zero.

## 5. Exclusion of all limiting cases

**PROVED — CORRECT, lines 188–198.** For \(t=-T\le-1\) and \(y\ge0\), the uncompensated imaginary part is at least \(-1/(y+T)\ge-1/T\). The compensated lower bound is therefore \(-1/[T(1+T^2)]\), integrable against the given measure. The other parts are bounded below using \(x\ge x_0\) and finite mass on \([-1,\infty)\). This yields \(V\ge Ay-C\).

If the increasing \(x_n\) were bounded, \(\delta_n\to0\) would give \(p(z_n)\to0\), while escape gives \(|y_n|\to\infty\). Eventually the heights cannot change sign because their increments tend to zero. The selected subsequence forces the positive sign. The real part \(U\) is bounded by the estimates at line 196, so \(|q|\to\infty\) and \(V\ge-C\) force \(V\to+\infty\). The heights would then decrease on the full tail, an impossibility. Thus \(x_n\to\infty\). For \(A>0\), \(|p|\le1/(Ax)\to0\) and \(V>0\) above a fixed height. Once all steps have length at most one, the height is bounded above by the larger of its initial tail value and that fixed height plus one.

**PROVED — CORRECT, lines 200–217.** With \(A=0\), only the negative half-line can make \(\beta\) infinite, and only toward \(+\infty\).

- If \(\beta<0\), the compensation is absolutely integrable. At nonnegative heights the negative half-line contributes a nonpositive imaginary part to the uncompensated integral. Thus \(V\le\beta+M/(2x)<0\) eventually, whereas \(J\le0\) requires \(V\ge xU/y>0\).
- If \(\beta>0\), including \(+\infty\), truncate at \(-K\). The uncompensated part on \([-K,\infty)\) is bounded in imaginary absolute value by \(\mu([-K,\infty))/(2x)\). The omitted compensated tail is bounded below by the negative of an integral tending to zero by lines 188–194. Taking \(x\to\infty\) first gives the claimed uniform lower limit upon sending \(K\to\infty\).
- For a crossing from \(y<0\) to positive height, \(|y|\le|p|\) and \(V(z)<0\). The resolvent difference and \(|z-it|\le(1+\delta)|x-it|\) give
  \[
  |q(z)-q(x)|\le(1+\delta)|y|U(z)/x\le(1+\delta)/x.
  \]
  This tends to zero, whereas \(V(x)\) is eventually bounded below by a fixed positive number. Landing exactly at zero cannot lead to a later upward step from zero. Thus repeated excursions to arbitrarily large positive heights are excluded.

**PROVED — CORRECT, lines 219–228.** When \(\beta=0\), absolute integrability of the compensation implies integrability of \(1/|t|\) on \(|t|\ge1\) by comparison. The uncompensated integral for \(q\) is therefore absolute. Subtracting the primitive from \(H_*\) gives the angle \(\theta=\pi/2-\arg(z-it)\) on every part of the measure, including \(t=0\). Since \(0<\theta<\pi\),
\[
H_*-H\ge\int\sin\theta\,d\mu
=x\int|z-it|^{-1}d\mu\ge x|q|=1/\delta_n
\]
along the orbit. This contradicts bounded \(H\). The subsequence argument exhausts both signs of height and all cases for \(A,\beta\). It proves eventual strict positivity of the radial component and completes the abstract’s claim.

## 6. Example and computational checks

**PROVED — CORRECT, lines 230–232.** For \(F(z)=z+25/(z-2i)\), \(z_0=1\),
\[
z_1=1+25(1+2i)/5=6+10i,\qquad
z_2=6+10i+25(6-8i)/100=15/2+8i.
\]
The squared radii are \(1,136,481/4\). Both images project beyond \(1\), so the orthogonal speed strictly decreases at the second step. From \(z_1\) onward \(c\le25/36<1\), giving \(|y-2|\le8\). If \(x\le X\) throughout, \(c\ge25/(X^2+64)>0\) forces geometric growth. Hence \(x\to\infty\), and \(\delta\le25/x^2\to0\). The positive real displacement excludes interior fixed points, the orbit identifies the Denjoy–Wolff point, and the angular ratio tends to one. Finally \(F'(5+2i)=0\), proving noninjectivity.

**COMPUTED — CORRECT, lines 234–241, `programs/steps.py` lines 7–58, `programs/radial.py` lines 7–46, and both saved outputs.** I wrote `referee.py` from the definitions before reading the supplied Python implementations. I evaluated the correction as half the phase of \(p(z)/(2\Re z+p(z))\), computed the radial sign independently with rational arithmetic, and evaluated the angle with `atan2`. I then inspected both supplied programs and ran `run_checks.sh` lines 1–15 on a scratch copy.

| Independent check | Result |
|---|---:|
| Affine cases, maximum absolute drop or primitive increment | 9 cases, \(1.39\times10^{-17}\) |
| Other steps passing both bounds | 243 of 243 |
| Reversed correction failures | 12 |
| Omitted correction failures | 8 |
| Kernel identities passing at \(10^{-9}\) | 360 of 360 |
| Exact \(J\le0\) count | 157 |
| Reversed radial sign failures | 360 of 360 |

I used the full products at lines 238–239. Both 128 and 512 Simpson subintervals gave the same counts. The largest observed \(|\Delta(H+G)|/(r-s)\) was about \(0.360571\) rounded upward. The largest absolute kernel residual was about \(1.46\times10^{-11}\).

I also tested 2,000 additional steps at nominal \(|\lambda|=1/8\) with seed 3032, \(\Im\lambda\) sampled uniformly in \([-0.12499,0.12499]\), \(a=\sqrt{1/64-(\Im\lambda)^2}\), unit-modulus \(e\), and alternating unit and random subunit radii for \(c\). With 64 Simpson subintervals the minimum observed \((r-s)/(\delta D)\) was about \(0.7940\), and the maximum corrected ratio was about \(0.3345\) rounded upward. These are floating-point diagnostics. The inequalities at the exact boundary follow from the estimates above.

## What failed

**COMPUTED — CORRECT negative controls, lines 238–239.** For a concrete example in the stated grid, take \(z=1,\lambda=1/256,c=i,e=0\). With 512 subintervals I obtained
\[
60(r-s)\simeq0.000908422,\quad
\Delta H\simeq-0.001950582,\quad
\Delta G\simeq0.001945530.
\]
Both omission and sign reversal exceed the allowed error, while the sum passes. For the radial identity take \(x=y=1\) **as an analytical example outside the grid**, \(t=0,A=b=0\), and a unit atom. Then \(q=(1-i)/2,\ J=1,\ H=\pi/4\), and the kernel is \(\pi/4+1\). Reversing the sign gives \(\pi/4-1\). The supplied negative controls behave as reported.

**PROVED — CORRECT scope, lines 9, 25, 37 and 241.** The second-step example defeats strict increase from the start. It leaves the eventual assertion intact. I found no failed proof step or missing case requiring repair.

## What I did not check

**OPEN — Verification limits.** The version-specific PDF endpoint and a page screenshot were unavailable through the web tool. I read the relevant text through the unversioned arXiv PDF, whose first page identifies it as v1. I did not compare journal editions, verify the proofs of the cited background theorems, reproduce the search history at line 245, formally verify the argument, or certify the floating-point computations by interval arithmetic. I did not investigate convergence of \(H\) alone or the general-curve question.
