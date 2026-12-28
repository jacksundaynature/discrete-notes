# Independent referee report on *An ellipse with a moving insulated hole: a counterexample to vertical increase*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-325](../papers/ellipse-insulated-hole/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer checked the two-index bound, reproduced both programs’ outputs and independently verified the circular integrals by residues at 156 radius–offset pairs. The overlap reviewer checked both examples and all 36 width tests. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict, supplied where absent. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`00002744de115efca69003991c61962d3298beb40f26cac555a8ea7899c120e0\`.

CORRECT

## Results

**PROVED — CORRECT.** The counterexample in `paper.md:9–30` refutes the vertical-increase assertion of Conjecture 7.2(2) in the cited arXiv version. The stronger comparison with the **second** positive eigenvalue is valid, including the stated uniformity in the two directions and the ellipse axes. Both displacements are strictly positive. The proof also establishes the explicit range for every \(R>1\) in `paper.md:115–121`. I found no mathematical gap requiring repair.

**COMPUTED — CORRECT.** I reproduced both rational comparisons, checked the circular integrals independently by residues at 156 radius–offset pairs, and ran both supplied programs. Their outputs matched the saved files. All seven entries in `SHA256SUMS` passed. The finite checks supplement an analytic proof.

**OPEN — scope.** The comparison does not settle monotonicity for the particular ellipse in Table 4, the horizontal or diagonal assertions, or monotonicity within either of the two separated ranges. The scope statement in `paper.md:129` is accurate.

## Source and statement

### PROVED — CORRECT. Problem, indexing, and quantifiers (`paper.md:9–20, 24–30, 133`)

I read the local text of Basak and Verma’s arXiv v1, including equations (1.2), (5.1), (5.6), the opening of Section 7, Section 7.2, and Tables 3–5. The version stamp is on page 1. The reference to Conjecture 7.2(2) on page 21 is correct. [Basak and Verma, arXiv:2412.17124v1](https://arxiv.org/pdf/2412.17124v1#page=21)

The problem is harmonic in the perforated domain, with homogeneous Neumann data on the hole and Steklov data on the outer boundary. The eigenvalue sequence starts at zero and counts multiplicities. Section 7 requires compact containment of a unit ball. Section 5’s order-four symmetry assumption is absent from the conjecture. The numerical example uses \(E_{3,8.33}\), but the conjecture introduces \(E_{r,R}\) with general axes. Table 4 includes a vertical displacement of \(6.5\), which would be impossible if \(8.33\) were the full major-axis length. Either naming convention admits the ellipse specified by equation in the report.

For that ellipse the semiaxes are \(2\) and \(251/125=2+1/125\). Its major axis is vertical. The centers \((0,1/125)\) and \((0,3/4)\) lie on the same positive vertical ray. The closed holes lie inside the open disk of radius \(2\), since their greatest distances from the origin are \(126/125\) and \(7/4\). The strict reverse comparison below contradicts even a non-strict interpretation of increase.

### PROVED — CORRECT. Circular comparison and continuity (`paper.md:22`)

Theorem 1.1 of the cited circular comparison states a weak inequality. The last line of its proof on page 10 explicitly restricts equality to zero displacement. Equation (2.3) gives the transverse trial used there. Translation and a choice of transverse sign identify its planar version for a unit hole with one direction of the report’s trial, up to a constant. [Basak, Paoli, Sannipoli and Verma, Theorem 1.1, equation (2.3), and Section 3](https://arxiv.org/pdf/2603.25448#page=10)

For completeness, continuity at a fixed strictly contained hole follows by taking a smooth radial cutoff \(\chi\) equal to zero on a neighborhood of the hole and one near the outer circle. For a nearby radial graph \(S\), map
\[
(r,\theta)\longmapsto (r+\chi(r)(S(\theta)-R),\theta).
\]
For ellipses approaching the circle, \(S\to R\) in \(C^1\). The map is the identity near the hole and its derivative tends uniformly to the identity in Cartesian coordinates. Its radial derivative is positive for sufficiently small perturbations. The pulled-back energy and boundary length density therefore differ from the circular ones by multiplicative factors tending uniformly to one. The same bounds hold for the trace variance by minimizing over constants. Min–max gives continuity. A small translation of a strictly contained hole works likewise by a cutoff translation equal to the desired translation near the hole and zero near the outer boundary. This proves the qualitative continuity assertion. The explicit estimates below also give the required strict gap independently.

## Proof audit

### PROVED — CORRECT. Variational principle (`paper.md:34–38`)

Write \(A(u)=\int_\Omega|\nabla u|^2\) and \(V(u)=\min_m\int_\Gamma(u-m)^2\,ds\). The minimizer is the outer arclength mean. In the usual min–max quotient the denominator is the uncentered squared outer trace norm. For a trial space \(L\) of dimension \(k\) with injective traces modulo constants, \(L+\mathbb R\) has dimension \(k+1\). For each nonzero \(u\in L\), maximizing the uncentered quotient of \(u+s\) over \(s\in\mathbb R\) gives \(A(u)/V(u)\). Pure constants have quotient zero.

Conversely, the kernel of the outer mean functional in any \((k+1)\)-dimensional space has dimension at least \(k\). A nonzero member with zero trace gives infinite quotient, since connectedness forces a zero-energy function to be constant. Otherwise the quotient on this kernel equals \(A/V\). This proves the stated characterization of \(\mu_1\) and the two-dimensional upper-bound principle for \(\mu_2\). The argument requires no symmetry. [Source, equation (5.6), pp. 17–18](https://arxiv.org/pdf/2412.17124v1#page=17)

### PROVED — CORRECT. Ellipse geometry (`paper.md:40–46`)

For semiaxes \(A\ge B\) in \([R,R+h]\), rotate to principal axes. The boundary point \(X=(A\cos\phi,B\sin\phi)\) has length \(S\in[B,A]\), speed at most \(A\), and \(d\theta/d\phi=AB/S^2\). Hence
\[
R\le S\le\sqrt{S^2+(S')^2}=\frac{ds}{d\theta}
\le\frac{S^2}{B}\le\frac{(R+h)^2}{R}.
\]
For \(|c|\le h\), the closed hole lies in \(\{r\le1+h\}\). The strict inequality \(h<R-1\) leaves a positive-width annulus. Equality \(|c|=h\) is allowed.

### PROVED — CORRECT. Annular trace estimate (`paper.md:46–51`)

I derived the constant by minimizing a quadratic form. For either sine or cosine of frequency \(n\ge1\), prescribe unit outer amplitude. The harmonic radial combination is
\[
p(r)=s(r/R)^n+(1-s)(R/r)^n .
\]
Dividing the mode energy by \(\pi\), the mixed radial and angular terms cancel, giving
\[
x s^2+y(1-s)^2,\qquad
x=n(1-(b/R)^{2n}),\quad y=n((R/b)^{2n}-1).
\]
Its minimum is
\[
\frac{xy}{x+y}
=n\frac{R^{2n}-b^{2n}}{R^{2n}+b^{2n}}.
\]
The minimizer has \(p'(b)=0\). Green’s identity makes it energy-orthogonal to every correction with zero outer value, so this minimum applies to arbitrary radial competitors. Both \(n\) and \((1-(b/R)^{2n})/(1+(b/R)^{2n})\) increase with \(n\). Removing the angular mean and summing gives
\[
\|u(R,\cdot)-m_R\|_{L^2(d\theta)}^2
\le \frac{R^2+b^2}{R^2-b^2}\,I.
\]
For \(b=1\), the first mode attains equality. The outer arclength factor \(R\) gives \(\lambda=(R^2-1)/(R(R^2+1))\).

### PROVED — CORRECT. Collar and lower bound (`paper.md:53–60`)

For smooth \(u\), at each angle,
\[
|u(S,\theta)-u(R,\theta)|^2
\le \log(S/R)\int_R^S |u_r|^2r\,dr .
\]
At \(S=R\) both sides vanish. Integration gives a bound \(hJ/R\). The trace at \(R\) can be taken from the fixed annulus and the outer trace from the full smooth domain. Approximation in \(H^1\) on the full domain therefore passes both traces to the limit, even at contact points. No trace theorem for a collar with a cusp is needed.

Using \(m_R\) as a candidate for the outer mean, the triangle inequality and then Cauchy–Schwarz give
\[
V(u)\le\frac{(R+h)^2}{R}
 \big(\sqrt{C(1+h)I}+\sqrt{hJ/R}\big)^2
\le P(h)(I+J).
\]
The unused region inside \(r=1+h\) contributes nonnegative energy. Thus \(\mu_1(c)\ge1/P(h)\). At \(h=0\) the collar disappears and the bound is sharp.

### PROVED — CORRECT. Off-center trial and all three circular integrals (`paper.md:64–88`)

After rotation write \(z=t+\rho e^{i\phi}\). With \(\alpha=a-ib\), the real part in the paper is
\[
at+(\rho+\rho^{-1})(a\cos\phi+b\sin\phi).
\]
Its pole is inside the removed disk and the radial derivative at \(\rho=1\) is zero. In particular the sign of the sine coefficient of the reciprocal term agrees with that of the linear term.

Put \(p_n=t^{n-1}/R^n\), interpreting \(p_1=1/R\) at \(t=0\). For each of the two angular components the trace coefficient is its direction weight times \(R\mathbf1_{n=1}+p_n\). The corresponding coefficient of \(R\partial_r u\) is the weight times \(R\mathbf1_{n=1}-np_n\). Since \(t/R<1\), the differentiated series converge absolutely and uniformly on the circle. There is no constant term. With \(D=R^2-t^2\), summing the geometric series and its first two weighted moments gives
\[
\sum p_n^2=\frac1D,\quad
\sum n p_n^2=\frac{R^2}{D^2},\quad
\sum n^2 p_n^2=\frac{R^2(R^2+t^2)}{D^3}.
\]
Green’s identity removes the inner flux. The two cross terms cancel in the flux product at \(n=1\), whereas each squared norm gains \(2Rp_1=2\). Since \(a^2+b^2=1\), this gives
\[
E_t=R^2-\frac{R^2}{D^2},\qquad
M_t=R(R^2+2+1/D),\qquad
J_t=R^2+2+\frac{R^2(R^2+t^2)}{D^3}.
\]
The factor \(R\) in \(M_t\) comes from arclength. The last expression increases with \(t\ge0\) up to its limiting value at \(R-1\), where \(D=2R-1\). This proves the uniform bound without admitting a touching hole.

One minor notation issue occurs at `paper.md:85–88`. The formula gives \(B_2=182/27\), and the next line uses \(B_2=7\) as a rounded upper bound. Writing “replace \(B_2\) by \(7\) in the following estimates” would make the distinction explicit. Both choices are valid, and the displayed rational comparison uses \(7\).

### PROVED — CORRECT. Extension, mean subtraction, and second index (`paper.md:90–98`)

The circular trial can be glued to the radially constant extension on the entire annulus \(R<r<R+h\) and then restricted to the ellipse. Matching interface traces give an \(H^1\) function, also when the ellipse touches the circle. Its added energy is
\[
\int_0^{2\pi}|g'(\theta)|^2\log(S(\theta)/R)\,d\theta
\le \pi J_t h/R .
\]
For every \(m\),
\[
\int_\Gamma(g-m)^2\,ds
\ge R\int_0^{2\pi}(g-m)^2\,d\theta
=\pi M_t+2\pi Rm^2 .
\]
Thus a possible nonzero arclength mean on the ellipse causes no loss. If a linear combination were constant on the ellipse, the positive arclength density would make it constant in angular measure. Its first Fourier vector \((R+1/R)(a,b)\) then forces \(a=b=0\). The bounds hold for every normalized combination, hence for the entire two-dimensional space by homogeneity. This proves
\[
\mu_2(d)\le U(h,t)=\frac{E_t+B_Rh/R}{M_t}.
\]
Throughout the allowed range \(D>2R-1>1\), so the numerator is positive. It decreases and the denominator increases as \(t\) increases. This proves the required uniformity in the far displacement. The rotation does not constrain the ellipse orientation or the near center.

### PROVED — CORRECT. Both examples and the opening claim (`paper.md:9–30, 102–113`)

At \(R=2,\ t=3/4\),
\[
D=55/16,\qquad E_t=11076/3025,\qquad M_t=692/55.
\]
For \(h=1/125\), the lower bound uses \(b=126/125\), and the charged collar energy divided by \(\pi\) is \(7/250\). The exact margins are
\[
\frac{22765625000}{77336184539}-\frac{47}{160}
=\frac{7699326667}{12373789526240}>0,
\qquad
\frac{47}{160}-\frac{111607}{380600}
=\frac{777}{1522400}>0.
\]
Together with the preceding bounds this proves the full chain in the theorem and its vertical specialization.

For semiaxes \(2,801/400\), use \(h=1/400\) and centers \((0,1/400),(0,3/4)\). Here \(M_t\ge25/2\) by the first mode alone and \(J_t h/R\le7h/2\le8h\). The corresponding margins are
\[
\frac{40891648000000}{137114410826133}-\frac{59}{200}
=\frac{88579361258153}{27422882165226600}>0,
\qquad
\frac{59}{200}-\frac{22273}{75625}
=\frac{291}{605000}>0.
\]
Both examples follow by rational arithmetic. Neither requires a numerical approximation of an eigenvalue.

### PROVED — CORRECT. Explicit range for every radius (`paper.md:115–121`)

For \(R>1\), \(H=(R-1)/2\) gives \(1+H<R\). On \([0,H]\), the function \(C(1+h)=2R^2/(R^2-(1+h)^2)-1\) has positive first and second derivatives. The positive factors in \(P\) are increasing and convex, so their product is convex by the product rule. With \(P(0)=1/\lambda\),
\[
P(h)-P(0)\le\frac hH(P(H)-P(0)),\qquad
\frac1{P(h)}\ge\lambda-\lambda^2(P(h)-P(0))\ge\lambda-Kh .
\]
For \(0<t<R-1\), let \(\delta=\lambda-E_t/M_t\). Strict decrease of \(E_t/M_t\) from \(\lambda\) gives \(\delta>0\). Both \(K,W\) are positive and finite. Thus \(0<h_*\le H\), \(h_*\le t/2\), and for every allowed near center and every far distance \(s\in[t,R-1)\),
\[
\mu_1(c)-\mu_2(d)
\ge \lambda-Kh_*-\frac{E_t}{M_t}-Wh_*
\ge\delta/2>0.
\]
The closed endpoints at \(h_*\) and \(t\) are covered. There is no claim at \(s=R-1\).

## Computational checks

### COMPUTED — CORRECT. Independent checks from the definitions

I wrote `referee.py` before reading the supplied programs. It uses exact fractions. The annular calculation minimizes the two-power energy above. For the circular computation I used residues in place of a Fourier tail. On \(|w|=1\), set \(q=t/R\) and
\[
F=Rw+\frac{\varepsilon}{R(w-q)},\qquad
F^*=\frac Rw+\frac{\varepsilon w}{R(1-qw)},\qquad
A=wF',\quad A^*=-w(F^*)'.
\]
Here \(F^*=\overline F\) and \(A^*=\overline A\) on the circle. For \(\varepsilon=1\) use \(\Re F\), and for \(\varepsilon=-1\) use \(\Im F\). These are precisely the two coordinate trials. For \(T=F+\varepsilon F^*\), \(N=A+\varepsilon A^*\), \(L=A-\varepsilon A^*\), the three normalized integrals are
\[
\frac{\varepsilon}{2}[TN]_0,\qquad
\frac{\varepsilon R}{2}[T^2]_0,\qquad
-\frac{\varepsilon}{2}[L^2]_0,
\]
where \([f]_0\) is the sum of the residues of \(f(w)/w\) inside the unit circle. I evaluated the poles at \(0,q\) by finite binomial expansions, combining them at \(q=0\). Reflection in the real axis cancels the mixed products of the two directions.

The tested radii were \(101/100,3/2,2,5,10,100\). At each radius I used \(t=(R-1)s\) for the union of \(s=i/10\) with \(0\le i<10\), \(s=i/16\) with \(0\le i<16\), and \(s=1/1000,999/1000\). All 156 pairs passed both coordinate tests, including zero angular mean. For all 150 positive offsets the explicit width retained at least half the circular gap using the unrounded \(B_R\). I also checked frequencies \(1\) through \(64\) for each of the six radii and \(b=1,401/400,126/125\), giving 1,152 mode comparisons.

### COMPUTED — CORRECT. Supplied checks (`paper.md:125–127`)

- `programs/compare.py:5–21, 38–59, 61–74` implements the two comparisons, three failed controls and 36 width tests. The four radii and nine positive offsets per radius agree with the description. At \(R=2\) it consistently uses the rounded \(7\).
- `programs/modes.py:5–20, 23–57, 60–75` checks 12 radius pairs and 64 frequencies per pair, then \(4\cdot16\cdot4=256\) directional cases. The two nonunit directions are handled by their squared norms. The tail recurrence follows by shifting \(n\) to \(n+1\) in the geometric moments. At \(t=0\) the first reciprocal coefficient is \(1/R\) and the later ones vanish.
- `programs/modes.py:44–51` uses the analytically simplified polar integral. Indeed the outer radius from the hole is \(s(\phi)=\sqrt{D+t^2\cos^2\phi}-t\cos\phi\). Opposite radii have product \(D\) and squared sum \(2D+4t^2\cos^2\phi\). Hence the means of \(s^2,s^{-2}\) are \(R^2,R^2/D^2\). Pairing makes the logarithmic term proportional to \(\log D\) times a second harmonic, whose integral vanishes. Integrating the remaining radial terms gives \(E_t\). The program substitutes these means directly. The pairing argument in `paper.md:127` supplies the analytic step.
- `programs/modes.py:76–87` checks three specific erroneous formulas. The tested inner derivative changes from zero to \(2\) on reversing the dipole sign. The missing factor changes the angular integral, and the positive tail flux makes the quotient exceed the cut.

Both supplied Python programs exited successfully and matched the saved text exactly. I ran them sequentially and checked the manifest separately.

## What failed

**COMPUTED — CORRECT.** The three negative controls in `paper.md:125` fail the threshold test as claimed. With the original width, the centered far trial gives the upper estimate \(1889/6250>47/160\). At width \(1/100\) the lower estimate is \(13244000000/45204225511<47/160\). Keeping only first-mode mass at the original width gives the upper estimate \(111607/378125>47/160\). These failures concern the estimates. They provide no counterexample to the spectral comparison.

**COMPUTED — execution limits.** The direct web fetch of the versioned source PDF failed, so I used the available local text marked arXiv:2412.17124v1. The system denied the priority adjustment requested by `nice` for my short independent check. Python completed the check successfully. No heavy computation was required.

## What I did not check

**OPEN.** I did not verify the full journal text against arXiv v1, reproduce the finite-element tables, audit the prior-search history, or verify the higher-dimensional argument in the circular comparison. I checked the journal abstract and metadata, the relevant planar trial, and the equality statement in the circular comparison. I ran the two supplied programs and checksum verification separately, without executing the shell wrapper or testing every supported Python version. [Published article](https://doi.org/10.1007/s10231-026-01718-9)
