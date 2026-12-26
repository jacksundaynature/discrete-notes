# Review of AMR-2026-092

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier frozen text of [AMR-2026-092](../papers/reversing-environments-fixation/paper.md), which was not published; the line numbers refer to it. The three corrections asked for in Section 6 of the report were made: the statement about weak selection, the comparison with a sine function, and the title of Pollak's paper. The corrected passages, and the account of the review in the paper, have not been reviewed again. The programs of the reviewer are not included. In this copy the title line, which contained the internal number of the request, is replaced by the title above. Nothing else was changed. SHA-256 of the original report: `75060905d59a42b054ecb7c6ad57a9610ececdc50da1e39b359464e11c10979f`.

**Verdict: the mathematical results are PROVED. The presentation NEEDS FIX in three places identified below.** I found no counterexample to Lemma 1, Theorems 1–3, the corollary, or Proposition 4.

References below are to the frozen version of `paper.md`, dated 2026-12-26. Verification finished at **2026-12-26 10:32:31 JST**.

**Review independence.** I wrote and ran new exact computations before inspecting the supplied programs. They independently construct transitions from the seven sampling rules and compute Taylor coefficients directly. However, I had already read the manuscript’s proofs before deriving the arguments below; this was therefore not a blind proof review.

**1. Claim-by-claim decisions**

| Claim and location | Decision | Finding |
|---|---|---|
| Setting and backward equations, lines 13–23 | **PROVED** | Almost-sure absorption gives a unique periodic hitting-probability solution. |
| Lemma 1, lines 89–99 | **PROVED** | Both the ordinary sum and the weighted sum are reversal invariant, including negative coefficients and coincident \(h_\pm\). |
| Lemma 2, lines 101–103 | **PROVED** | The argument using the two gaps between occurrences of the less frequent symbol is complete. |
| Theorem 1(1), lines 39 and 107 | **PROVED** | Rotation invariance and Lemma 2 suffice for arbitrary transition matrices. |
| Theorem 1(2), lines 40 and 107 | **PROVED** | The single transient state reduces exactly to Lemma 1. |
| Theorem 1(3), DB, lines 109–115 | **PROVED** | The formula holds for any number of fitness values. |
| Theorem 1(3), DBd, lines 117–123 | **PROVED** | The scalar reduction and the weighted conclusion of Lemma 1 apply. |
| Theorem 1(4), lines 42 and 125–132 | **PROVED by exact arithmetic** | Independently reproduced nonzero rational witnesses for all seven rules. |
| Theorem 2 hypotheses, lines 46–52 | **ADEQUATE** | No restriction on the second-order environmental terms is missing. A common first-order term \(U\) is allowed. |
| Theorem 2 proof, lines 136–151 | **PROVED** | The second-order cancellation follows from scalar autocorrelation symmetry. |
| Theorem 3, lines 54–58 and 155–186 | **PROVED** | The sign, prefactor, exponents, and ordering of \(\mu,\nu\) are correct. |
| Corollary, lines 60–66 and 188 | **PROVED** | Formula (4), positivity, and the asymptotic constant \(8/27\) are correct. |
| Proposition 4, lines 68–81 | **PROVED** | The supplied symbolic certificate passed; positivity of its denominator gives the claimed sign. |
| Complementation remark, line 85 | **PROVED** | Type exchange gives the stated identity for all seven rules. |
| Computations, lines 192–203 | **ADEQUATE** | The supplied checks passed, and the principal results were independently reproduced. |
| Literature discussion, lines 207–217 | **ADEQUATE as a limited, non-novelty claim; NEEDS FIX locally** | Qualify the sinusoidal comparison and correct Pollak’s title. |
| Weak-selection wording, line 9 and accompanying summaries | **NEEDS FIX** | Replace “third order at most” language with the unambiguous statement \(O(s^3)\). |

**2. Lemma 1 and the dependence on the update rule**

**PROVED — Lemma 1.** Write
\[
H=\prod_{t=0}^{L-1}h_{w_t}.
\]
The assumption \(|H|<1\) gives a unique periodic solution. It also guarantees absolute convergence of the iterated expressions: grouping terms into blocks of length \(L\) leaves a geometric series in \(H\). Individual coefficients need not have absolute value below one.

When \(h_+\ne h_-\), write \(g_e=\alpha+\beta h_e\). Then
\[
v_t+\beta=(\alpha+\beta)
\sum_{k\ge0}\prod_{\ell=0}^{k-1}h_{w_{t+\ell}}.
\]
For each length \(k\), reversal permutes the cyclic intervals. Their products agree because scalar multiplication commutes. Thus \(\sum_t v_t\) is preserved.

Likewise, \(q_e=\gamma+\kappa h_e\), so
\[
\sum_tq_{w_t}v_{t+1}
=\gamma\sum_tv_t+\kappa\sum_t(v_t-g_{w_t}),
\]
which is preserved.

When \(h_+=h_-=h\), the first sum depends only on letter counts. The weighted sum expands into quantities
\[
\sum_tq_{w_t}g_{w_{t+d}}.
\]
Writing both binary functions affinely in a scalar encoding of the letters reduces these quantities to the mean and cyclic autocorrelations. Those autocorrelations are unchanged by reversal. This covers the degenerate case completely.

**NUMERICAL — Independent exact tests.** I checked both conclusions for **3,057 cases**, using all binary words of lengths \(1,\ldots,9\) with three choices of \((g,h,q)\), omitting cases outside the hypothesis. The choices included negative coefficients, equal \(h_\pm\), and \(h_+=2,h_-=0\). There were no discrepancies.

**PROVED — DB at \(N=3\).** The transient rows differ only by their boundary contributions, giving
\[
u_t(2)-u_t(1)=\frac13.
\]
With \(p_t=a_t/(1+a_t)\),
\[
u_t(1)=\frac23u_{t+1}(1)+\frac29p_t.
\]
Averaging proves
\[
F_3(w)=\frac23\,\overline{\frac{a_t}{1+a_t}}.
\]
This establishes order independence for arbitrarily many fitness values.

**PROVED — DBd at \(N=3\).** Adding the two equations in line 120 gives
\[
v_t=g(a_t)+h(a_t)v_{t+1},
\]
where
\[
g(a)=\frac{a}{a+2},\qquad
h(a)=\frac{a}{1+2a}+\frac1{a+2}.
\]
For \(a>0\),
\[
1-h(a)=\frac{a^2+a+1}{(1+2a)(a+2)}>0.
\]
Also \(u_t(1)=q(a_t)v_{t+1}\), with \(q(a)=a/(1+2a)\). For two fitness values, Lemma 1 therefore proves the claim. The manuscript correctly does not extend this conclusion to arbitrary numbers of environments.

**NUMERICAL — Independent exact witnesses.** For \(w=++-+--\), fitnesses \(2,1/2\), and
\(\Delta=F_N(w^{\mathrm{rev}})-F_N(w)\), I obtained:

| Rule | Population | Exact \(\Delta\) |
|---|---:|---:|
| BD | 3 | \(88067574/404216942833\) |
| BD* | 3 | \(525/399359\) |
| PC | 3 | \(57404376/64059233839\) |
| EV | 3 | \(1377/206770\) |
| WF | 3 | \(29362083932160/17715834654916211\) |
| DB | 4 | \(134802/2662760191\) |
| DBd | 4 | \(-10005/1340049004\) |

Together with the universal exclusions for smaller populations and periods, these establish all seven minimality statements.

The EV calculation uses the embedded chain of changes in mutant count:
\[
p_i^+=\frac{a}{1+a},\qquad p_i^-=\frac1{1+a}.
\]
This agrees with holding the environment fixed during unsuccessful BD updates and advancing it after a change. It is the interpretation required for EV in the manuscript’s phase-based setting.

**3. Theorem 2: the hypotheses are sufficient**

**PROVED.** Let \(Q\) be the transient block of \(M_0\). Almost-sure absorption in a finite chain implies \(\rho(Q)<1\). At \(s=0\), the transient block over one environmental cycle is \(Q^L\), so its fixed-point equation is invertible. Analyticity of the periodic hitting probabilities follows by analytic matrix inversion.

Let \(R=(I-Q)^{-1}\), and interpret matrix products below on vectors with zero boundary values. The first two averaged coefficients satisfy
\[
\bar u^{(1)}=R\,\bar X\,u^{(0)}
\]
and
\[
\bar u^{(2)}
=
R\left(
\bar Y\,u^{(0)}
+\sum_{k\ge1}
\overline{X_tQ^{k-1}X_{t+k}}\,u^{(0)}
\right).
\]
Here \(Y_t\) is the second-order coefficient; it may depend arbitrarily on the environment.

For \(X_t=U+a_tV\), the expression inside the sum is
\[
UQ^{k-1}U
+\bar a\bigl(UQ^{k-1}V+VQ^{k-1}U\bigr)
+c_kVQ^{k-1}V,
\]
where
\[
c_k=\frac1L\sum_ta_ta_{t+k}=c_{-k}.
\]
Every term is reversal invariant. The average \(\bar Y\) is also preserved. Exponential decay of powers of \(Q\) justifies the sums.

Thus the coefficients of \(1,s,s^2\) agree. The stated hypotheses are sufficient, including nonzero \(U\), arbitrarily many scalar environmental values, and unrestricted second-order environmental dependence.

**NUMERICAL — Additional exact tests.** I tested four sequences in an analytic four-state family with nonzero \(U\), four values of \(a_e\), and different second-order matrices \(Y_e\). Direct coefficient solutions gave zero reversal difference through second order in every case.

The affine-line condition on first derivatives has real content. As an additional exact test, consider \(N=2\), absorbing endpoints, and transient rows
\[
\begin{aligned}
M_A(s)_{1,\cdot}&=(1/4,\;1/2,\;1/4),\\
M_B(s)_{1,\cdot}&=(1/4-s/10,\;1/2+s/10,\;1/4),\\
M_C(s)_{1,\cdot}&=(1/4-s/10,\;1/2,\;1/4+s/10).
\end{aligned}
\]
These share an absorbing baseline, but their first derivatives do not lie on one affine line. For the cycle \(ABC\), direct exact coefficient calculation gives
\[
[s^2]\bigl(F_2(CBA)-F_2(ABC)\bigr)=-\frac2{525}.
\]
This is outside Theorem 2’s hypotheses and confirms why a common baseline alone would not suffice for three environments.

**4. Theorem 3 and its corollary**

**PROVED — Cubic coefficient.** The three first-order perturbations contribute
\[
\sum_{j,k\ge1}C(j,k)\,
D_1P^{j-1}D_1P^{k-1}D_1x.
\]
The displayed identities imply
\[
D_1P^{j-1}D_1P^{k-1}D_1x
=
\frac{N-1}{N^3}\mu^{j-1}\nu^{k-1}D_1e_3.
\]
In particular, the ordering of \(\mu\) and \(\nu\) in formula (3) is correct.

The resolvent identity can be checked directly using
\[
Pe_2^2=
\left(1-\frac{12}{N^2}\right)e_2^2
+\left(\frac2{N^2}+\frac2{N^4}\right)e_2.
\]
It gives
\[
(I-P)\left[-\frac{N-2}{2}
\left(e_2^2+\frac{N+1}{N^2}e_2\right)\right]=D_1e_3.
\]
Evaluating the bracketed function at \(x=1/N\) gives
\[
-\frac{(N-1)(N-2)}{N^3}.
\]
Consequently the forward cubic contribution is
\[
-\frac{(N-1)^2(N-2)}{N^6}
\sum_{j,k\ge1}\mu^{j-1}\nu^{k-1}C(j,k).
\]
Reversal exchanges \(C(j,k)\) and \(C(k,j)\), proving the sign and constant in formula (3). The remaining third-order terms depend only on the mean of \(a_t\), since \(a_t^2=1\), and cancel.

**PROVED — Explicit certificate for the corollary.** For \(++-+--\), direct expansion gives the finite polynomial identity
\[
\sum_{j,k=1}^{6}\mu^{j-1}\nu^{k-1}
\bigl(C(j,k)-C(k,j)\bigr)
=
\frac43(\nu-\mu)(1-\mu)(1-\nu)(1+\mu^2\nu^2).
\]
Using
\[
1-z^6=(1-z)g(z)
\]
proves the kernel evaluation in line 188 and hence formula (4). Its positivity for \(N\ge3\) and asymptotic value
\[
\frac8{27}N^{-5}
\]
follow as stated.

**NUMERICAL — Independent exact coefficient verification.** I solved Taylor coefficient equations directly through degree three for four binary sequences and every \(N=2,\ldots,8\): **28 sequence/population cases**. All coefficients through degree two vanished in the reversal difference, and every cubic coefficient agreed exactly with formula (3). For the witnessing sequence at \(N=3\), the coefficient is
\[
\frac{778}{1176721}.
\]

These are coefficient calculations, not estimates from a small positive selection strength.

**5. Reproduction and numerical scope**

**NUMERICAL — All requested computational checks passed.**

The independent computations covered:

- All seven rules at \(r=2\), \(N=2,\ldots,8\): 49 exact reversal differences.
- All seven rules at fitness sequence \((1/2,1,3)\), \(N=2,3,4\): 21 exact differences.
- The 28 direct cubic-coefficient comparisons described above.
- The 3,057 scalar-recursion cases.
- Four tests of Theorem 2 with nonzero \(U\) and environment-dependent second-order terms.

For the three-environment example, the independently obtained WF effect at \(N=2\) is
\[
-\frac5{396},
\]
confirming that the restriction to two environments matters.

I also ran `run_checks.sh` successfully and subsequently ran both supplied Python programs in the final verification harness. All checks and negative controls passed, including the symbolic identity for Proposition 4 and the kernel identity for the corollary.

The work products are `independent.py`, `additional.py`, `independent_results.json`, `verify_all.py`, and their logs. All computations ran sequentially without `nice`. The final verification process had a measured peak resident memory of **67,469,312 bytes**, below 2 GB. All **nine entries** in the frozen `ALL-SHA256SUMS` manifest matched.

The finite computations at \(r=2\) establish the stated range through \(N=8\). The all-\(N\) weak-selection conclusion follows from the proof of the corollary. An all-\(N\) assertion at every fixed \(r\ne1\) remains open as stated in line 219.

**6. Literature assessment and required corrections**

**ADEQUATE — Limited literature positioning.** The manuscript explicitly disclaims novelty and distinguishes partial reading from a complete literature review. That is appropriate.

The principal descriptions are supported by the sources:

- Ashcroft–Altrock–Galla give fixation equations for a population coupled to an independent finite-state environmental Markov chain. Encoding the phase as the environmental state specializes their framework to a deterministic cycle. [AAG, Sections 2–3](https://arxiv.org/pdf/1406.5619)
- Murray–Young study a death–birth process with sinusoidally varying fitness and examine frequency and initial phase. [MY, Sections 2.1 and 2.3](https://arxiv.org/pdf/1909.07831)
- Harper–Fryer–Vlasic’s Moran section selects environments by independent biased coin flips and studies averaged outcomes. [HFV, Section 4](https://arxiv.org/pdf/1306.2373)
- Uecker–Hermisson develop branching-process approximations with time-dependent selection and population size, including cyclic selection. [UH](https://pmc.ncbi.nlm.nih.gov/articles/PMC3176092/)
- Dean–Lehman–Yi study fluctuating selection in the Moran model, including periodic and random environments. [DLY](https://academic.oup.com/genetics/article/205/3/1271/6066409)
- Taitelbaum and coauthors compare random and periodic switching of carrying capacity. [T](https://arxiv.org/abs/2002.10372)

The following changes are needed.

**NEEDS FIX — Weak-selection wording.** The abstract’s “of order \(s^3\) at most” and the summaries’ “third order at most” are ambiguous about the order of the first nonzero term. Replace them with:

> “The reversal difference is \(O(s^3)\): its constant, linear, and quadratic coefficients vanish.”

For Theorem 3, the text may additionally state that the witnessing sequence has a nonzero cubic coefficient for every \(N\ge3\).

**NEEDS FIX — Sinusoidal comparison, line 210.** The sentence

> “Such a function is symmetric under time reversal up to a shift, so there is no effect to be seen.”

needs the averaging qualification. Murray–Young explicitly examine dependence on initial phase. Reversal symmetry up to a continuous shift does not establish equality at a fixed initial phase, or under an arbitrary discrete set of phase samples. [MY, Section 2.3 and results](https://arxiv.org/pdf/1909.07831)

Suggested replacement:

> “A single sinusoidal forcing is mapped by reversal to a phase shift. Its fixation probability averaged uniformly over the continuous phase therefore cannot distinguish the two directions. This observation concerns phase-averaged fixation; their phase-specific probabilities can depend on the initial phase.”

**NEEDS FIX — Pollak title, line 215.** Change “survival of genes” to **“survival of a gene.”** The correct reference is:

> E. Pollak, *Some effects of fluctuating offspring distributions on the survival of a gene*, Biometrika 53(3–4) (1966), 391–396.

The publisher’s abstract confirms cyclic offspring-distribution fluctuations, but I did not inspect the complete article. Its detailed scope should therefore retain the manuscript’s explicit secondary attribution rather than be presented as directly verified. [Publisher record](https://academic.oup.com/biomet/article-abstract/53/3-4/391/246748)

**Search scope and access limitations.** On 2026-12-26 JST, I searched combinations of fixation, periodic environments, sequence reversal, time reversal, and Moran processes; targeted the named GitHub repositories and Left to Solve pull-request repositories; and searched OEIS for binary-necklace context. These searches did not identify a direct antecedent to the precise reversal comparison. They were not exhaustive repository or citation audits, and establish no novelty claim.

Some arXiv HTML/abstract requests failed; the corresponding PDFs were accessible. Direct PMC access encountered a browser challenge; available indexed text and publisher sources were used where possible. Pollak’s complete article and the manuscript’s historical DataCite/Crossref search activity were not independently verified.

**Final disposition: mathematical content PROVED; publication text NEEDS FIX as specified above. No conjecture or heuristic is needed to support the accepted theorems.**