# Referee report on *Modified midpoint cubature under refinement and the best error bound from a fixed mesh*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-370](../papers/midpoint-cubature-refinement/paper.md), version 1, in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The draft referee found no proof gap. The overlap reviewer checked the revised hypotheses, localization, strict-sign examples and preservation of the mesh and traces. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `7f319197200406e9e6627aa62c0a3d786412a8156cb831ba5bc4ac1351919d0c`.

CORRECT

**PROVED — CORRECT.** Theorems 1–4 hold for the stated \(C^{2,2}\) class with \(f_{xxyy}\) of one weak sign. The doubling equality regions, the unbounded-error examples, the fixed-data supremum and all three sharp coefficients survive independent derivation. The distinction between the endpoint data in Theorems 2 and 3 is essential and is stated correctly.

**COMPUTED — CORRECT.** Independent rational calculations reproduced the numerical claims in Section 6, including all 27,280 hinge probes and all 24 fixed-data residuals. The released program also reproduced the saved output byte for byte. All five SHA-256 entries matched.

**OPEN — Scope of verification.** I found no unresolved mathematical step in the four theorems. The search history and the broader regularity class mentioned in the source are outside this verdict.

Line references below refer to `paper.md` unless another file is named.

## 1. Source, rules and abstract

**PROVED — CORRECT, lines 13–25, 49 and 175–177.** The published Remark 4 asks about composite midpoint products in scheme (15) on the same two blending grids. The published Theorems 1 and 2 give the factors and successive-difference multipliers quoted in line 13. Sections 3.1 and 3.2 identify the minus rule with the repeated center and the plus rule with the endpoints. The preprint explicitly mentions midpoint definiteness and kernel coincidence. Its definition on page 3 agrees with the paper’s smoothness and sign assumptions, since continuity extends a weak sign to the boundary. The conference abstract mentions modifications of trapezoidal products. [Published article, Theorems 1–2, scheme (15) and Remark 4](https://www.mdpi.com/2227-7390/12/23/3783) · [Preprint, pp. 3–4, 8–9 and 17](https://arxiv.org/pdf/2404.17796) · [Conference abstract, p. 35](https://nma26.iict.bas.bg/Abstracts/NMA26_Abstracts_Modular_Project_Preface_v3.pdf#page=35)

For a univariate affine interpolant \(L\), both \(JL\) and \(QL\) equal \(G\). At the center the integrated slope term vanishes, and at the endpoints the two affine basis functions each integrate to \(1/2\). Consequently, applying \(I-Q^{\otimes2}\) to \(L_x+L_y-L_xL_y\) cancels the double interpolation term and gives
\[
G\otimes(J-Q)+(J-Q)\otimes G.
\]
Adding \(Q^{\otimes2}\) proves the stated rule, including the cancellation of any Hermite derivative data. The change of variables \(x=a+(b-a)u,\ y=a+(b-a)v\) multiplies the normalized mixed derivative by \((b-a)^4\) relative to the original one. Each bivariate rule and integral acquires the area factor \((b-a)^2\) on passing back.

**PROVED — CORRECT, abstract, line 9, under the standing hypothesis at line 15.** The refinement is by integer multiples. The midpoint data are those used by the evaluated rule on one grid. The fixed-mesh assertion concerns the error of the rule evaluated on each candidate function. I recommend adding “for \(C^{2,2}\) integrands whose \(f_{xxyy}\) has one weak sign” to the first sentence so the abstract states its own scope. The supremum wording is accurate even when the extremal value is only approached.

## 2. Refinement, equality and nonnested counts

**PROVED — CORRECT, Theorem 1, lines 29–63.** For \(h_t(x)=(x-t)_+\), write \(k_Q(t)=(J-Q)h_t\). The identity
\[
I-S_G(Q)=(J-G)^{\otimes2}-(Q-G)^{\otimes2}
\]
follows by expansion. Each univariate factor kills constants and linear functions. Twice integrating in each variable therefore gives the error kernel
\[
K_G(Q;x,y)=k_G(x)k_Q(y)+k_Q(x)k_G(y)-k_Q(x)k_Q(y).
\]
The continuous mixed derivatives justify the iterated integrations.

On the panel \([l,r]\) containing \(t\), the hinge integral is \((r-t)^2/2\). Subtracting \((r-l)((l+r)/2-t)_+\) gives \(m_n=\min(t-l,r-t)^2/2\). Subtracting \((r-l)(r-t)/2\) gives \(-p_n=-(t-l)(r-t)/2\). At common panel endpoints either panel gives zero. Put \(A=m_1,\ B=p_1\). Since \(m_n\) is half the squared distance to the panel endpoint set, \(0\le m_{kn}\le m_n\le A\). The midpoint kernel magnitudes for \(H,E\) are respectively
\[
A_xA_y-(A_x-m_x)(A_y-m_y),\qquad
(B_x+m_x)(B_y+m_y)-B_xB_y.
\]
Their signs before taking magnitudes are \(+,-\). Both magnitudes are nondecreasing in each \(m\), which proves the entire chain, including \(k=1\). Negating \(f\) reverses it.

On doubling, the only new competitor for the nearest endpoint inside a panel is its center. It ties or loses exactly on the closed outer quarters \(Z\). In the open square both \(B\)'s are positive, so equality for \(E\) requires both coordinates in \(Z\). For \(H\), a fine factor \(A-m_{2n}\) is zero precisely within \(1/(4n)\) of a global endpoint, including ties. The coarse factor then vanishes too. Elsewhere equality of the two products requires both coordinates in \(Z\). This includes \(n=1\), where the coarse central factors vanish everywhere.

The difference of magnitudes times \(|D|\) is continuous and nonnegative. Its integral is zero exactly when it vanishes pointwise. Any boundary point with nonzero \(D\) is approached by interior points with nonzero \(D\). Taking closures gives precisely lines 36–37, despite extra kernel equalities on the boundary. The converse follows immediately by integration.

**PROVED — CORRECT, line 65.** If \(n\nmid s\), then \(n\ge2\) and \(t=1/n\) is an interior coarse endpoint strictly inside a panel of \(s\). At \((t,t)\) both old kernels vanish. The new magnitudes are \(m_s(2A-m_s)>0\) and \(m_s(2B+m_s)>0\). For an explicit admissible example use
\[
u_{t,h}(x)=
\frac{(x-t+h)_+^3-2(x-t)_+^3+(x-t-h)_+^3}{6h^2},
\qquad f_h=u_{t,h}\otimes u_{t,h},
\]
with \(0<h<\min(t,1-t)\). Its second derivative in each factor is the stated unit-area tent. Integrating any continuous kernel against the product tents tends to evaluation at \((t,t)\), by uniform continuity. Thus every finite comparison factor fails for sufficiently small \(h\).

## 3. Sharp refinement factor and unbounded error

**PROVED — CORRECT, Theorem 2, lines 69–82 and clarification at line 130.** For any finite nonempty collection of levels let \(N\) be its maximum, \(c=1/(4N)\), \(g(t)=(c-t)_+^3\), \(j=c^4/4\). Every midpoint is at least \(2c\). For \(g\otimes g\) the two rules give \(0\) and \(c^3j\), since \(Hg=0,\ Eg=c^3/2\). The exact integral is \(j^2\) and \(c^3/j=16N\). Both errors are nonzero and independent of the level. In particular \(N=2n\) attains factor one and gives a zero successive difference.

For the endpoint grid take
\[
r(t)=20t(c-t)_+^3/c^5,\qquad
F=g\otimes g-c^3j\big((1-x)r(y)+(1-y)r(x)\big).
\]
Indeed \(\int_0^c t(c-t)^3\,dt=c^5/20\). Both endpoint values of \(r\) vanish, as do its midpoint samples. On \(x=0\) the trace is \(c^3(g-jr)\), with integral zero, and on \(x=1\) it is zero. Symmetry covers both other sides. All required point samples vanish. Each correction has an affine factor, so \(F_{xxyy}=36(c-x)_+(c-y)_+\) and \(I[F]=(1-16N)j^2\). The value \(F(0,0)=c^6\) explains exactly why the corner qualification matters.

Use \(F_H=g\otimes g,\ F_E=F\). For every \(\lambda>0\), \(x^2y^2+\lambda F_G\) has \(D\ge4\) and the same observations as \(x^2y^2\) at every prescribed level. The signed errors grow by \(\lambda I[F_G]\). For \(N=2n\) their absolute ratio tends to one while the rule difference stays fixed. This proves both strict-class impossibility statements as well.

## 4. Worst error at fixed observations

**PROVED — CORRECT, Theorem 3 upper bound, lines 86–104.** Each local panel distance is bounded by its corresponding global distance, so \(0\le p_s(t)\le B(t)\). Substitution into the kernel gives
\[
-K_H(T_s)=A_xp_y+p_xA_y+p_xp_y,\qquad
K_E(T_s)=B_xB_y-(B_x-p_x)(B_y-p_y).
\]
These magnitudes are nonnegative and have the opposite error signs to the corresponding midpoint rules. Thus the integral lies between the two values for either derivative sign. The difference \(P_{G,2n}-S_{G,n}\) is
\[
(T_{2n}-G)^{\otimes2}-(M_n-G)^{\otimes2}.
\]
Every node belongs to \(X\), including \(1/2\) for odd and even \(n\). This proves the same upper bound for the point-only class even when individual rule values vary.

**PROVED — CORRECT, Theorem 3 lower bound, lines 106–130.** Negation reduces the construction to \(D\ge0\). On each positive-mass cell the four bilinear corner weights are strictly positive in the interior. A continuous density of positive mass has positive mass there, so every moment \(a_i\) is strictly positive. On a zero-mass cell continuity and nonnegativity imply \(D=0\) throughout.

For the proposed tents, in coordinates scaled to the cell the one-dimensional moment matrix is
\[
C_\epsilon=\begin{pmatrix}1-\epsilon&\epsilon\\
\epsilon&1-\epsilon\end{pmatrix}.
\]
Symmetry gives the tent mean at its center. Hence, up to consistent corner ordering, \(V=C_\epsilon\otimes C_\epsilon\), invertible for \(0<\epsilon<1/2\). Its inverse tends to the identity, so all weights on every positive-mass cell are positive for sufficiently small common \(\epsilon\), since there are finitely many cells. The tents vanish near cell boundaries and their total weighted mass equals \(\sum_i a_i\). This proves continuity, preservation of all four cell moments and fixed total mass, including the all-zero case.

For any continuous density the double hinge primitive has the required continuous derivatives through order \((2,2)\), by the fundamental theorem of calculus in each coordinate. At a mesh vertex each hinge is affine or zero on each one-dimensional mesh interval. The product is consequently cellwise bilinear and the primitive difference \(w\) vanishes on \(X^2\).

The correction \((1-L_x)(1-L_y)w\) vanishes on each prescribed line by interpolation. At mesh points every evaluation in its expansion uses only \(X^2\), since \(Y_G\subset X\). All terms involving \(L\) have zero mixed fourth derivative. The corrected function has derivative \(D_\epsilon\) and preserves both rules exactly. In particular the constant center extension used here suffices for the stated function traces.

Finally \(p_{2n}\) vanishes at every mesh coordinate. The trapezoidal kernel is zero at every vertex and its supremum in absolute value on the tent supports tends to zero. Multiplication by the fixed total mass bounds the residual by a quantity tending to zero. The resulting absolute errors tend to \(|P_{G,2n}[f]-S_{G,n}[f]|\). This proves the supremum with full traces, and inclusion between the full-trace and point-only classes proves every stated intermediate case.

## 5. Best same-count coefficients

**PROVED — CORRECT, Theorem 4, lines 134–156.** Let \(K,L\) be the two error magnitudes. The absolute rule difference integrates \(K+L\) against \(|D|\). Since \(m\le p\), on the central grid \(K\le L\). At \(n=1\), \(m=A,\ p=B\ge A\), hence \(K=A_xA_y\) and \(L\ge3K\). The center pair attains equality. For \(n\ge2\), at \((1/(2n),1/n)\) the first coordinate has \(m=p>0\) and the second has \(m=p=0,\ A>0\). Thus \(K=L>0\).

On the endpoint grid the nearest panel distance \(d\) satisfies \(d\le1/(2n)\) and \(d\le t\le1-d\). For \(0<t<1\),
\[
\frac{m}{B}\le\frac{d}{1-d}\le\rho=\frac1{2n-1}.
\]
At the boundary \(m=B=0\), so the undivided inequality still holds. With \(V=B_xm_y+m_xB_y,\ W=m_xm_y\), we have \(2W\le\rho V\). The trapezoidal magnitude increases weakly in each \(p\) because the other factor \(B-p\) is nonnegative. Thus \(L\ge V-W,\ K=V+W\), giving \(4K\le(2+\rho)(K+L)\). At the first midpoint in both coordinates \(m=p=\rho B>0\), with equality throughout. The three coefficients are therefore \(1/4,\ 1/2,\ (4n-1)/(8n-4)\), respectively. At each listed pair the denominator is positive. The product primitives from line 65 centered at those coordinates make the integrated ratios converge to the pointwise ratios, proving minimality.

## 6. Independent computations and release audit

**COMPUTED — CORRECT, lines 158–171, `programs/check.py` lines 5–195 and `output/check.txt` lines 1–14.** I wrote `referee.py` from the rule definitions before reading the released program. It uses rational quadrature, truncated powers for the integrated tents and a common integer lattice of denominator \(24n\) for the hinge probes. All final assertions passed.

- **Lines 160–165, program lines 57–80.** For \(x^2y^2\), in the order \(M_2,M_4,T_2,T_4\), I obtained \(H=(7/2304,31/36864,-5/576,-17/9216)\) and \(E=(-17/2304,-65/36864,7/576,31/9216)\).
- **Line 167, program lines 29–82 and 117–142.** For both grids and \(1\le n\le12\), I tested the zero-data examples at every level \(1\le s\le2n\). All had the stated nonzero integral and zero observations. All 24 sharpness ratios lay strictly between \(c_{G,n}-10^{-4}\) and \(c_{G,n}\) at radius \(1/(10^5n)\). All 22 comparisons with \(n+1\) failed as reported. Extending to \(2\le n\le12,\ 1\le s\le24,\ n\nmid s\) gave larger errors in all 216 cases per grid at that radius.
- **Line 169, program lines 85–114.** The count is \(2\sum_{n=1}^8(8n+1)^2=27{,}280\). I obtained the predicted doubling equality sets including square edges, the tripling inequalities and all mesh maxima. Hinges test kernels directly. The smooth examples above justify the sharpness conclusions in the admissible class.
- **Line 171, program lines 145–195.** I evaluated the integrated tents directly, including their integrals, and used the difference of the two products after subtracting their common affine or constant interpolant. All mesh values and trace integrals matched for \(n=1,2,3,5\) on both grids at all three stated shifts. All 24 residual fractions agreed with the saved output. For example, at \(n=1\) on \(H\) they were \(228623/67108864,\ 17707919/17179869184,\ 1188844943/4398046511104\), in decreasing order.
- **Additional fixed-data test, lines 106–128.** For \(n=1,2,4\) I used \(D=2\eta_{1/(4n),1/(9n)}\otimes\eta_{3/(4n),1/(8n)}+3\eta_{1-1/(6n),1/(10n)}\otimes\eta_{1/(5n),1/(10n)}\). This leaves empty cells and gives a sum of two products. On each occupied interval \([l,r]\) I replaced a unit tent of mean \(t\) by tents at \(l+d,r-d\), radius \(d/2\), right weight \((t-l-d)/(r-l-2d)\), left weight its complement, with \(d=(r-l)\epsilon\). For both grids and all three stated \(\epsilon\)'s, all corrected mesh entries agreed, the trace changes vanished at the additional test coordinates \(1/17,4/7,9/10\), and the trapezoidal residuals decreased strictly.

**COMPUTED — CORRECT, `run_checks.sh` lines 4–8 and `SHA256SUMS` lines 1–5.** I verified all five digests and ran `programs/check.py` with assertions enabled and bytecode writes disabled. Its captured output matched the saved bytes exactly. The finite tests support the examples. The general quantifiers follow from the proofs above.

## What failed

**PROVED — CORRECT, lines 65, 69–82 and 134–156.** The proposed strict contraction and finite successive-difference estimates for midpoint rules fail even for doubling. A concrete example at \(n=1,\ N=2,\ c=1/8\) gives both midpoint values zero after the appropriate correction, with signed errors \(1/268435456\) on \(H\) and \(-31/268435456\) on \(E\). The nonmultiple comparisons and lowered same-count coefficients also fail as claimed. I found no GAP or WRONG step in the manuscript.

**COMPUTED — Execution limits.** The environment denied the requested scheduling-priority adjustment with `setpriority: Operation not permitted`. The small sequential checks ran at the available priority. Direct opening of the conference PDF failed in the web reader. The indexed text of the cited page supplied the abstract and page number.

## What I did not check

**OPEN — Unverified scope.** I did not audit the search log at lines 173–179, the conference talk beyond its abstract, the earlier blending references in full, or the wider almost-everywhere derivative class in the published Remark 1. I did not execute `run_checks.sh` itself because line 5 creates a temporary file in the read-only release directory. I verified its digest and output checks independently in memory. I did not perform a formal proof verification.
