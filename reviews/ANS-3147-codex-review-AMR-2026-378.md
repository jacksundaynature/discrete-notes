# Referee report on *Rotation number near confluence in the deformed RSJ family*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-378](../papers/rsj-confluence/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote a partial solution of AMR-2026-378. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee flagged four wording issues in §§3–5. The referee reads “by” in the endpoint estimate as “using the size of w”. The transformed coefficient is uniformly O(1) and can stay nonzero even as w tends to zero. See the review for the order of limits, the restriction T ≥ 2 in the contraction argument and the factor u in the integral. The body retains the draft wording. The source reviewer checked the lift convention and the autonomous formula. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `6a609e2fa813bbb4168e91c5b1b66b6ca4a6c3a5655541dcfb4a89f3cb808a78`.

CORRECT

**PROVED.** The pointwise partial results in `paper.md`, lines 20–34, follow from the arguments in §§2–6. I found no missing parameter case within the stated scope, no lost integer in the lifts, and no estimate that invalidates the stated error bounds. Two estimates need clearer wording, particularly the bound at line 94. I give the precise bounds below.

**COMPUTED.** I independently reproduced the reported rotation numbers, locking indices, phase estimates and half-traces to the precision relevant to the comparisons. I also tested two further positive resonances, another zero-energy resonance and two negative offsets. All six release checksums passed. The supplied program ran successfully and its output matched `output/check.txt` byte for byte.

**OPEN.** The paper gives a bracket at strip connections and near turning-point jumps. It leaves negative-offset resonances unresolved. These limitations are disclosed at lines 22–32 and 305. The paper gives a partial answer to the source problem.

Line numbers below refer to the reviewed `paper.md` unless a program is named.

## 1. Source, normalization and scope

**CORRECT — PROVED, lines 9–32, 79, 292, 298 and 305–309.** I read the source PDF identifying itself as arXiv:2507.07282v3. The rotation-number convention on p. 4, equation (2.1) on p. 6, equation (2.7) on p. 8, the parameter setup and Problem 5 on p. 9, Theorem 2 and Proposition 27 agree with the report. In particular the denominator multiplies the entire trigonometric numerator, \(D\) is additive outside that quotient, and \(\rho\) counts turns per forcing period. The question asks for the first two terms at confluence. The report states its fixed-parameter interpretation and its exceptions explicitly. [Alexandrov and Glutsyuk, source PDF, §§1–2 and §5.3](https://arxiv.org/pdf/2507.07282)

For the sign reduction, \(-\theta(-\tau)\) changes \(A\) to \(-A\) and preserves \(\rho\). Indeed backward iteration has the opposite translation number, and angle reversal negates it again. Adding \(\pi\) changes \((B,A,\omega)\) to \((-B,-A,-\omega)\). The substitution \(\pi-\theta\) changes \((B,A,D)\) to \((-B,-A,-D)\) and negates \(\rho\). Thus for \(B\ne0\) the reduced offset is \(sD\), where \(s=\mathop{\mathrm{sgn}}\nolimits(B\omega)\), the frequency is \(|\omega|\), and the answer is multiplied by \(s\). For \(B=0\) one can make the frequency positive by the angle translation and then make \(A\ge0\) by time and angle reversal. In particular the critical ratio is \(D\mathop{\mathrm{sgn}}\nolimits(B)/\omega\).

The inequalities \(B<1\) and \(B=1\) in the summary use the reduced parameters as instructed at line 20. Writing \(|B|<1\) and \(|B|=1\) there with the corresponding sign convention would make the scope easier to see in isolation.

## 2. Lift and trace formula

**CORRECT — PROVED, lines 38–53.** Direct differentiation gives
\[
2\frac{xy'-yx'}{x^2+y^2}=f+k\cos(2\arg(x+iy)).
\]
The system matrix has trace zero. For an increasing lift \(F(v+\pi)=F(v)+\pi\), comparison of \(v\le u\le v+\pi\) bounds the oscillation of \(F^n(v)-v\) by \(\pi\). The infima and suprema divided by \(n\pi\) sandwich a common limit by superadditivity and subadditivity. Their difference is at most \(1/n\), proving continuity by finite iteration. Bounded conjugating displacements give conjugacy invariance. The bounded remainder of a forcing period gives the stated normalization.

Write \(M=R(\phi)P\) and diagonalize \(P\) by a rotation. After removing \(m\pi\), the first axis moves by \(\pi u\) and the half-trace is \(H\cos(\pi u)\). For \(0<u<1\) the lower left entry is positive. In the elliptic case, for any nonzero \(v\) the sign of \(\det(v,Mv)\) is constant, since a zero would be a real eigenline. Hence the conjugate rotation has angle in \((0,\pi)\) modulo \(2\pi\). Varying \(P\) from identity to its given value along \(P^t\) fixes the lift, since \(\mathop{\mathrm{tr}}\nolimits(P^t)/2\) increases from one and the elliptic segment is connected. Beyond either parabolic edge the eigenline gives an integer, fixed by continuity from that edge. The endpoints \(u=0,1\) follow directly. This proves the clipped arccosine formula, including central matrices.

The inverse cosine has a square-root modulus at either endpoint and bounded derivative away from them. Smooth polar data on compact sets and subdivision at a seam give the claimed half-Hölder estimate. Left rotation only translates the polar angle and preserves \(H\), so the constants can be uniform in that rotation.

## 3. Fast rotation

**CORRECT — PROVED, lines 57–79.** With \(S=\mathop{\mathrm{diag}}\nolimits(\lambda,\lambda^{-1})\), the off-diagonals after \(S^{-1}MS\) at the coefficient level are
\[
-\frac{\kappa k+\lambda^{-2}g}{2},\qquad
 \frac{\kappa k+\lambda^2g}{2}.
\]
Using \(\lambda^{-2}=(B+1)/\kappa\) and \(\lambda^2=(B-1)/\kappa\) gives lines 62–63. Rotating the frame gives line 69. The initial and final frame rotations combine by lifted conjugacy. Their difference is \(\pi(\kappa/(\omega\epsilon)+BD/\kappa)\), since the sine integral vanishes and the half-angle substitution gives \(\int d\tau/w=2\pi/\epsilon\).

For \(A=D=0\) the remaining transfer is identity. Equivalently one angular circuit takes \(\int_0^{2\pi}d\theta/(B+\cos\theta)=2\pi/\kappa\) in the time \(d\tau/(\omega w)\). This gives exactly \(\kappa/(\omega\epsilon)\), as in [Proposition 27, equation (5.24)](https://arxiv.org/pdf/2507.07282#page=24).

**CORRECT — PROVED, lines 81–94, with a wording clarification.** Put \(M_0=\cos\Phi\,K+\sin\Phi\,L\). Then \(N'=\Phi'M_0\), \(M_0N=J\), and \(E=-rN'\). Substitution cancels the unbounded term and gives line 91. The bound needed there is
\[
\|(I-rN)^{-1}(grJ/(2\kappa)+r'N)\|
 \le C\left(1+\frac{(t+\epsilon^2)^2}{t^2+\epsilon^2}\right)\le C'.
\]
The words “uniformly bounded by \(w\asymp t^2+\epsilon^2\)” at line 94 should read “uniformly bounded, since \(w\asymp t^2+\epsilon^2\).” A literal \(O(w)\) estimate would be false. For example take \(B=2,A=1,D=0,\omega=1\) at \(\tau=0\) with \(\delta<1\). Then \(r=g=0\), \(r'=1/6\), and the coefficient has operator norm \(1/6\) while \(w=1-\delta\to0\). The uniform \(O(1)\) bound above suffices for every subsequent step.

For \(t\ge a=\epsilon^{2/3}\), the reciprocal-weight difference is \(O(\epsilon^2/t^4)\). Multiplication by \(\sin\tau\) gives the \(g\) estimate, and integration from \(\pi\) gives the phase estimate. The rational expression for \(r\) has a denominator bounded away from zero on the chosen ends, so \(r,r'\) change by \(O(\epsilon^2)\). The \(gr\) difference is \(O(\epsilon^2/t^2)\). Thus the integrated coefficient error is bounded by
\[
C\left(a+\epsilon^2\int_a^c(t^{-3}+t^{-2}+1)\,dt\right)
=O(\epsilon^{2/3}).
\]
At confluence \(r\to0\), giving a unique endpoint transfer by the bounded transformed equation. For finite \(\epsilon\) the endpoint gauge error is \(O(\epsilon^2)\). On the omitted short arcs \(rN\) is uniformly small, and outside them its difference tends uniformly to zero. Together with compact-middle convergence this fixes the path lift. Gronwall and §2 give \(O(\epsilon^{1/3})\).

For \(H>1\), strict hyperbolicity holds inside the plateaus and the elliptic region excludes integers. In a phase cell the set \(|H\cos(\pi u)|\ge1\) has length \(2\arccos(1/H)/\pi\). Removing arbitrarily small edge neighborhoods and using the uniform matrix estimate proves the limiting fraction. The same argument gives zero for \(H=1\). Periodicity concerns the limiting staircase minus its fast argument.

## 4. The open strip

**CORRECT — PROVED, lines 98–102.** In the rescaled time the linearization at \(p=\arccos(-B)\) is \(-\sin p<0\), and at \(-p\) it is positive. On each compact \(B\)-subinterval of the strip, small traps and a positive contraction rate can be chosen locally uniformly. The rescaled length tends to infinity as the initial cutoff tends to zero at confluence. Two starts inside the initial trap therefore differ at a fixed interior point by at most the trap diameter times an exponential tending to zero. This gives existence, uniqueness and continuous dependence of the selected solution. The backward construction at \(-p\) works the same way. Outside the traps the limiting field is bounded away from zero on each intervening arc and points toward a stable trap. A trajectory staying in the repelling trap forever must coincide with the backward selection by backward contraction.

For a stable end the finite-period map sends a closed initial trap strictly inside its translated copy for small \(\epsilon\). To see uniformity, fix the target accuracy, choose a short left cutoff giving sufficient contraction to a fixed interior section, and then use ordinary continuous dependence between fixed cutoffs. The final trap is invariant. Subtracting the translation gives a fixed point.

Let \(U(B),V(B)\) be the forward and backward selected values at \(\pi\) with the indicated original branches. Since \(p\) increases strictly with \(B\), forward comparison increases \(U\) and backward comparison decreases \(V\). Thus \(U-V\) is continuous, strictly increasing and bounded on compact subintervals. Each level \(2\pi m\) occurs at most once and only finitely many occur on each such compact interval. Between \(V+2\pi(m-1)\) and \(V+2\pi m\) the final stable index is \(m-1\), and above \(V+2\pi m\) up to the next threshold it is \(m\). Choosing one fixed \(B\) on each side of a connection and applying monotonicity for small \(\epsilon\) proves the eventual bracket, without assuming a uniform onset over \(B\).

When \(B=D=0\), time reversal with the angle shift by \(\pi\) negates the rotation number of the same equation. A connection from \(\pi/2\) to \(-\pi/2+2\pi m\) would give a second solution with the same initial limit by reflection and translation by \((1-2m)\pi\). At \(\pi\) equality would require \(1-2m=0\), impossible for integer \(m\).

## 5. The turning point

**CORRECT — PROVED, lines 106–136.** Substituting \(t=\tan(\tau/2)\) gives \(w=(1+\delta)(t^2+h^2)/(1+t^2)\), hence the displayed \(a,b\). On the negative arc the bound \(|t|+h^2/|t|\le c+h^2/l\) allows \(c\) to be chosen first and \(h\) second, for either sign of \(D\). The sector endpoints point inward. In backward time the first-quadrant ratio satisfies the stated Riccati equation. On a dyadic interval, \(Z=z/\sqrt d\) has derivative between \(m-Z^2/m\) and \(M-Z^2/M\). After one unit it is between \(m\tanh 1\) and \(M\coth 1\). Subtracting two equations gives a negative coefficient bounded away from zero thereafter. The available time is comparable to \(d^{-1/2}\), and unscaled differences cannot increase on the remaining arc. Nested quadrant images therefore select one interior ray. Backward evolution of the upper endpoint from \(\pi\) uses the first quadrant translated by \(\pi\), so the two limits really are \(r,r+\pi\).

In the central variables the coefficients are \(l^2a/(\omega h^2)\) and \(\omega h^2 b\), tending to \(v\) and 1 respectively. For the large-\(T\) argument take \(T\ge2\), so \([-T,-T+1]\subset[-T,-1]\). On that first unit \(1\le-v\le T\). The stated bounds follow by comparison, then differences decrease at least as fast as \(\exp(-2\tanh(1)(T-2))\) times the first-unit diameter. Propagation from \(-1\) to zero is regular. This also explains the implicit large-\(T\) qualification in line 130.

**CORRECT — PROVED, lines 138–172.** The balanced equations have diagonal entries \(-H_0,H_0\) and skew part \(k_0J\). Substituting \((\cos 2p)'=-2(k_0+H_0\sin 2p)\sin 2p\) gives precisely lines 144–148. For the central system this is an integrable tail of order \(T^{-3/2}\). Continuous dependence to a fixed positive point followed by that uniform tail estimate proves the asserted selection of \(\gamma\). The coordinate ratio agrees since \(l^3 A=\omega^2h^4\).

On \([lT,d]\), multiplication by \(t^2+h^2\) leaves positive factors comparable to \(t,1\) with bounded derivatives through order two. The endpoint and integral errors are bounded by a constant times
\[
\sqrt d+h^2(lT)^{-3/2}=O(\sqrt d+T^{-3/2}).
\]
The speed error integrates to \(O(\sqrt d)\) because \((t+h^2/t)\sqrt t/(t^2+h^2)=t^{-1/2}\). For the constant in line 164, after scaling, inversion \(u\mapsto1/u\) gives
\[
\int_0^\infty\frac{2u^2\,du}{1+u^4}
=\int_0^\infty\frac{1+u^2}{1+u^4}\,du
=\frac12\int_0^\infty
\left(\frac1{u^2-\sqrt2u+1}+\frac1{u^2+\sqrt2u+1}\right)du
=\frac{\pi}{\sqrt2}.
\]
This supplies a direct evaluation for line 166. The low tail follows by \(t=lv\) and the high tail by domination by \(Ct^{-3/2}\). The low tail cancels the central phase. The difference between \(\pi\sqrt A/(\omega\sqrt{2h})\) and \(\pi\Lambda\) is \(O(\epsilon^{3/2})\). These computations give line 169 with the stated order of limits.

**CORRECT — PROVED, lines 174–185 and 26–31.** At confluence the same bound on each subinterval of \((0,d]\) makes the corrected backward angle Cauchy. Integrating \(2H_0\cos(2p)\) by parts using \((\sin 2p)'\) gives a uniform bound on the log angular derivative in both directions. The exterior contributes fixed positive upper and lower derivative bounds. At fixed \(d\) these bounds persist, with slack, by smooth dependence for small \(h\).

Consequently the balanced distance to the translated threshold \(r+j\pi\) is
\[
\pi(\Lambda+c_*-j)+O(\sqrt d)+o_h(1)
\]
on each compact input interval inside \((r,r+\pi)\). At phase separation \(\eta>0\), choose \(d\) so the first error is below \(\pi\eta/4\), then \(h\) so the remaining error is below the same amount. The lower derivative bound gives a positive output margin independent of the eventual input trimming. Trim each end by less than that margin and then take \(h\) sufficiently small for that fixed compact interval. The translated interval maps into itself, giving index \(n\) in the cell \((n,n+1)\).

Within \(\eta\) of \(j\), the upper derivative estimate puts the midpoint image within \(C\eta\) of \(r+j\pi\). For \(C\eta<\pi/2\) its displacement is between \((j-1)\pi\) and \(j\pi\). Iterating the two order inequalities gives the closed bracket. Using decreasing tolerances and decreasing cutoffs gives the ceiling bounds, including exact integer phases by choosing a strictly larger bracket radius than the tolerance. Continuity between the two locked sides gives every intermediate value along sequences tending to the jumps.

## 6. The unforced critical point

**CORRECT — PROVED, lines 189–220.** For \(D=0\) the constant solution gives zero. Otherwise eliminating \(y\) and differentiating \(x=\sqrt p\,u\) gives exactly lines 192–201. For \(D>0\) the triangular frame fixes the upward vertical and its lift, so it contributes no winding. The inner Schwarzian contribution is \(-1/4+3\mathop{\mathrm{sech}}\nolimits^2s/4\), the outer one is \(-1/4-\mathop{\mathrm{sech}}\nolimits^2s/4\). The outer \(D^2\) term adds \(D^2\mathop{\mathrm{sech}}\nolimits^2s\). At the cut,
\[
b_i=\mathop{\mathrm{arsinh}}\nolimits\sqrt{8/\epsilon},\qquad
b_o=-\log\tan(\sqrt{8\epsilon}/4),
\]
both \(L/2+O(\epsilon)\). The two \(p\)'s are \(\sqrt{\epsilon^2+\tau^2}\) and \(2\sin(\tau/2)\) at the positive cut, and the logarithmic derivatives there are \(\tanh b_i,\tanh b_o\). At the other cut the signs reverse. This gives the claimed join estimates by multiplying the triangular frames. The two integrated errors are \(O(\epsilon^2 e^{2b_j})=O(\epsilon)\).

For \(q\ge0\) conjugation by \(F(s)\) costs at most \(C(1+|s|)^2\), bounded for \(q>0\). Integrating the conjugated tails and actual errors gives the claimed \(O(\epsilon(1+L)^2)\) and \(O(\epsilon)\). The same integral estimates give uniform convergence of the interaction paths, so the scattering lifts are determined as asserted.

**CORRECT — PROVED, lines 222–231.** The positive rescaling makes the free flow a rotation. Each intervening free length is \(b_i+b_o=L+O(\epsilon)\). Cyclic conjugacy and bounded rotations give lifted matrix error \(O(\epsilon)\) and translation-number error \(O(\sqrt\epsilon)\). The two additional \(\pi\)-rotations are central in the lift and add two turns. Thus \(\mathcal P(z)-2z/\pi\) is continuous and \(\pi\)-periodic, with the sign and integer branch specified.

**CORRECT — PROVED, lines 233–249.** For \(q=0\) every error times any fixed power of \(L\) tends to zero. With \(N_{12}=1\) and all other entries zero, the quadratic coefficient of \(\mathop{\mathrm{tr}}\nolimits(S_i(I+LN)S_o(I+LN))\) is \((S_i)_{21}(S_o)_{21}\). The lower left entry is the outgoing slope for the solution with incoming constant one and zero slope. Exponential tails with polynomial weights ensure this characterizes boundedness at both ends.

Multiplying the two first-order factors gives line 246. On bounded zero-energy solutions the inverse lowering map is \(P_j^*/j^2\) for \(j>0\). Derivatives tend to zero by integration of the equation and boundedness. For \(-1<j<0\) integration by parts gives zero integral of a sum of nonnegative terms with strictly positive potential, forcing the zero solution. At \(j=0\) constants work. Repetition gives precisely the stated integer test. Reflection gives \(S^{-1}=\mathop{\mathrm{diag}}\nolimits(1,-1)S\mathop{\mathrm{diag}}\nolimits(1,-1)\), hence equal diagonals. In the triangular case these are \(\sigma=\pm1\), and the linear coefficient is \(2\sigma(S_i)_{21}\ne0\). In either case eventual strict hyperbolicity makes the continuous rotation number constant on a connected tail.

**CORRECT — PROVED, lines 251–257.** For \(q=-\nu^2\), the free propagator over \(s\ge0\) has norm at most \(Ce^{\nu s}\). Dividing the variation-of-constants inequality by that exponential and applying Gronwall bounds normalized transfers by \(C\exp(C\|V\|_1)\). Duhamel then bounds their changes by \(C'\|\Delta V\|_1\) for bounded potential norms. For support in \([-R,R]\), the exterior diagonal free factors on either side kill all entries except the growing-to-growing entry after normalization and passage to \(b\to\infty\). The uniform perturbation bound removes the truncation. The decaying solution at the right behaves as \(e^{-\nu s}(1+o(1))\), and reduction of order supplies a second solution asymptotic to \(e^{\nu s}/(2\nu)\). Hence the growing coefficient vanishes exactly at two-sided decay.

On energy \(-\nu^2\), raising after lowering multiplies by \(j^2-\nu^2\). Lowering from \(j>0\) is invertible except at \(j=\nu\), where \(\mathop{\mathrm{sech}}\nolimits^j s\) is decaying. At \(-1<j\le0\) the nonnegative energy form excludes a negative eigenvalue. Iteration proves the resonance condition. Normalizing both pulses and using \(b_i+b_o=L+O(\epsilon)\) gives the claimed trace limit. The inner cancellation requires \(D=0\), already handled.

**CORRECT — PROVED, lines 259–277.** For \(0<\nu<1/2\), the free-frame perturbation error is \(O(\epsilon e^{2\nu b})=o(1)\) and the growing diagonal has the stronger normalized error \(O(\epsilon)\). Thus at outer cancellation the growing product and join errors are \(O(\epsilon e^{2\nu L})=o(1)\). The decaying product vanishes. Reflection in the exponential basis interchanges the modes, forcing opposite off-diagonals. With the outer growing entry zero, determinant one makes those entries \(\pm1,\mp1\). The limiting absolute trace is \(2|(S_i)_{12}|\).

For the lowered barrier of strength \(\lambda>0\), the integral kernel is \(\lambda\sinh(\nu(s-t))\mathop{\mathrm{sech}}\nolimits^2t/\nu\) for \(t<s\). For either positive free input the iterates are positive and increase with \(\lambda\). For decreasing input the right decreasing coefficient is
\[
1-\frac{\lambda}{2\nu}\int_{\mathbb R}e^{\nu t}\mathop{\mathrm{sech}}\nolimits^2t\,y_\lambda(t)\,dt .
\]
At \(\lambda=\nu(1-\nu)\), \(y_\lambda=(2\cosh s)^\nu\) has zero such coefficient, since its next right term is \(O(e^{(\nu-2)s})=o(e^{-\nu s})\). At \(1/4\) the coefficient is strictly negative. The growing input has positive right growing coefficient by the positive kernel. The factors \((\pm\nu+1/2)/(\pm\nu-1/2)\) relating each inner diagonal to its lowered value are both negative. The two inner diagonal entries therefore still have opposite signs. With opposite off-diagonals, determinant one gives \(|(S_i)_{12}|^2=1-(S_i)_{11}(S_i)_{22}>1\). This proves strict hyperbolicity even at positive resonance. Line 277 correctly requires an eigenline **lift** to recover the integer.

## 7. Independent finite checks

**CORRECT — COMPUTED, lines 281–290, `programs/flows.py` lines 6–92 and `programs/check.py` lines 5–70.** I wrote `audit.py` and `even.py` in the assigned working folder. The first uses the physical vector angle \(\alpha=\theta/2\) and log radius \(\ell\), with
\[
\alpha'=\tfrac12(f+k\cos 2\alpha),\qquad
\ell'=\tfrac12 k\sin 2\alpha .
\]
I propagated two initial axes using \(t=h\sinh z\) for \(|t|\le1\) and \(-\cot(\tau/2)\) on the complementary arc. For locking I separately shot scalar solutions with \(\tan(\tau/2)=h\tan(u/2)\), bracketing the integer displacement. I estimated the fast polar data from the physical transfer on the finite confluent arc, and started the central solution at \((-\mathop{\mathrm{Ai}}\nolimits'(0),\mathop{\mathrm{Ai}}\nolimits(0))\), since \(Y=\mathop{\mathrm{Ai}}\nolimits(-v)\) solves the selected central equation. I also reconstructed the pulse transfers by reflection from their positive halves.

- **Autonomous and fast, lines 79 and 283.** At \(\epsilon=\sqrt3/(n+0.31)\), \(n=14,28\), I obtained \(14.3100000000002\) and \(28.3100000000004\). For \((B,A,D,\omega)=(2,1.5,0.7,1)\), cutoff 1200 gave shift \(0.586425645\) and stretch \(1.186102270\). At phases \(n+(0,0.25,0.45,0.75)\), the respective \(\rho-n\) were \((0,0.188425,0.444666,0.822151)\) for \(n=100\) and \((0,0.185563,0.442445,0.819276)\) for \(n=200\).
- **Strip, lines 284 and 290.** At both \(\epsilon=0.02,0.01\) with \(\omega=1\), the triples \((B,A,D)=(0.5,1.5,0.7),(0,2,0),(-0.091,1.5,0.7),(-0.089,1.5,0.7)\) gave \(1,0,0,1\), respectively.
- **Turning point, line 285.** At \(A=1.5,\omega=1\), cutoff 64 gave \(0.785241786\). The backward cutoff \(0.0002\) gave shifts \(-0.724841881,-0.147852875\) for \(D=0,0.7\). With \(\epsilon=A/(n+f-c_*)^2\) using those estimates, both \(f=0.2,0.8\) gave \(11,21,41\) for \(n=10,20,40\) at each offset.
- **Signs, line 288.** For \((B,D,\omega)=(1,-1,-1),(-1,1,-1),(-1,-1,1)\) with \(A=0,\epsilon=0.00003\), I obtained \(-7.36099,+7.36099,-7.36099\), respectively.

For \(B=1,A=0\), I used all three \(\epsilon=0.003,0.0003,0.00003\). The largest absolute half-trace discrepancy from my matched product over the 15 cases was about \(0.000205\). The final column below gives the matched value at the smallest \(\epsilon\).

| \(D\) | \(\omega\) | Direct \(\rho\) at \(0.00003\) | Direct half-trace | Matched half-trace |
|---:|---:|---:|---:|---:|
| 1 | 1 | 7.360990 | −0.422964 | −0.422964 |
| 0.5 | 1 | 4.277928 | 0.642425 | 0.642425 |
| 0.25 | 1 | 1 | −26.861848 | −26.861846 |
| 0.75 | 4 | 1 | −1.411964 | −1.411965 |
| 0.5 | 2 | 1 | −7.563076 | −7.563074 |

**CORRECT — COMPUTED, additional boundary tests for lines 249 and 257–275.** For \(A=0,B=1\), let \(U=\begin{pmatrix}a&b\\c&d\end{pmatrix}\) be the physical transfer from \(0\) to \(\pi\). The coefficient is even under time reflection and anticommutes with \(J_0=\mathop{\mathrm{diag}}\nolimits(1,-1)\). The other half is \(J_0U^{-1}J_0\), giving half-trace \(ad+bc\). I used this second calculation to reduce cancellation error. The first two rows have \(\nu=1/4\) with outer indices \(\nu+1,\nu+2\). The third has \(q=0\) and outer index 1. For the last two rows I display the half-trace multiplied by \((\epsilon/8)^{2\nu}\).

| \(D\) | \(\omega\) | Quantity | \(10^{-3}\) | \(10^{-5}\) | \(10^{-7}\) |
|---:|---:|---|---:|---:|---:|
| 1.75 | \(28/3\) | Half-trace | 1.394716 | 1.412266 | 1.414019 |
| 2.75 | \(44/3\) | Half-trace | −1.389839 | −1.411779 | −1.413970 |
| 1.5 | 6 | Half-trace | 4.694086 | 7.625853 | 10.557595 |
| −0.75 | 1 | Scaled half-trace | 0.152843 | 0.152842 | 0.152842 |
| −1 | 4 | Scaled half-trace | 0.028630 | 0.028635 | 0.028635 |

The direct angle calculations gave indices \(2,3,2,0,0\) in row order at all three cutoffs. These are floating-point observations. At \(D=-0.75,\omega=1,\epsilon=10^{-7}\), the determinant evaluated by subtracting two large products was \(1.4680064\) instead of 1. I would use that row only for the scale of the trace. The proof of the negative-energy criterion uses the analytic normalized transfer estimate.

**CORRECT — PROVED, scope of the program checks.** In `flows.py` lines 35–40 a first-axis displacement in \((m\pi,(m+1)\pi)\) confines the translation number to \([m,m+1]\) by iteration. After factoring out \((-1)^m\), the first column has positive second component, selecting the positive elliptic angle. At exact integer displacement the axis is an eigenline and either adjacent interval gives the same clipped endpoint. Lines 26–34 bracket a fixed point of the translated lift. Lines 42–54 unwrap the polar angle against a column whose displacement from the polar rotation is less than \(\pi/2\). Lines 56–74 use the correct free propagation in all three energy regimes. Lines 76–92 preserve the central and backward branches through positive diagonal changes. The finite comparisons in `check.py` are diagnostics. None of §§2–6 requires extrapolating their finite range.

## What failed

**PROVED — wording issues, lines 94, 116, 130 and 166.** The stronger \(O(w)\) reading of line 94 fails by the explicit example above. At line 116 the ratio \((t^2+h^2)/|t|\) at \(t=-c\) tends to \(c\) for fixed \(c\), so the displayed bound \(c+h^2/l\) and the order of choosing \(c,h\) are preferable to bare little-\(o\) notation. At line 130 the first-unit argument uses \(T\ge2\). At line 166 a direct partial fraction decomposition involves a factor \(u\) multiplying the difference of kernels. The inversion and half-sum calculation above removes that factor. All four points admit the stated elementary clarifications.

**COMPUTED — failed numerical approaches.** A coarse grid of input angles missed the narrow displacement sign change for \(B=-0.091,\epsilon=0.02\). Shooting on both sides of the returned direction recovered the bracket. An initial finite truncation at \(|\tan(\tau/2)|=10^5\) omitted a regular piece of the period and shifted some traces. Including the complementary arc corrected it. Full-period polar integration also lost digits in the extra resonant examples at \(10^{-7}\), which led to the half-period calculation above.

**COMPUTED — source access and runner.** The version-specific PDF link failed in the web reader. The accessible PDF displayed the v3 identifier. The release runner creates a temporary file in the release directory, so I verified its checksums there and ran `python3 -B` on the supplied `check.py` with output redirected to the assigned working folder. The subsequent `diff` was empty.

## What I did not check

**OPEN.** I did not determine the exact rotation number at general strip connections, derive a transition profile inside the shrinking jump neighborhoods, or resolve negative-offset outer cancellations. I did not establish uniform asymptotics as other parameters approach the critical lines.

**COMPUTED — limits of verification.** I did not obtain rigorous numerical enclosures, validate every last digit across platforms, or test every parameter value. I did not inspect unavailable exploratory scripts, independently audit the search log at line 294, read every proof in the source, or formally verify the manuscript.
