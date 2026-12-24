**ANS-647 — Review of NOTE38**

**Verdict:** The substantive counting formulas and denominator are correct. There is one repairable statement gap: Theorems 5–6 need an explicit convention excluding terms whose intermediate polynomial degree becomes negative. No counterexample to the corrected results was found.

Line references refer to frozen `NOTE38.md` unless another file is named.

| Requested item | Verdict |
|---|---|
| 1. Theorem 1(e), simultaneous disappearances | **PROVED**; agrees with the previously reviewed manuscript |
| 2. Theorem 3, free block parameters and uniqueness | **PROVED**, with the reconstruction conditions in line 55 |
| 3. Theorems 4–6 | Theorem 4 **PROVED**; Theorems 5–6 **PROVED after the domain clarification below** |
| 4. Corollary 7 | **PROVED** |
| 5. Computational claims and q-secant observation | **Numerically verified** in the stated ranges; the general q-secant identity is not proved in the note |

This was not a blind review: I read the supplied arguments before completing my separate derivations. The independent verifier imports none of the supplied programs.

**1. Theorem 1(e): simultaneous disappearances — PROVED**

Lines 34–36 agree mathematically with `paper.md`, Theorem 8.1, proof part (5), lines 293–305. The changes are cross-reference and presentation changes.

In particular, the note retains all three ingredients needed for simultaneous disappearances:

- Vanishing runs split into maximal chains \(i+1,i+3,\ldots,i+2m-1\), bounded by nonvanishing runs.
- Each chain is implemented by successive legal reductions at \(i,i+2,\ldots,i+2m-2\). Earlier reductions only increase the next retained value.
- Different chains involve disjoint sets of run labels.

The merged value in line 35 is the same as the manuscript’s line 302. The cyclic case in which an entire parity class disappears is excluded because both signs remain. Thus the previously reviewed argument is preserved; no additional proof or correction is needed here.

**2. Lemma 2 and Theorem 3: block parametrization — PROVED**

For Lemma 2, lines 42–48, the deletion argument is correct. An even-starting reduction deletes \(a_{j+1},c_{j+1}\) from the parameter lists; an odd-starting reduction deletes \(a_j,c_{j+1}\). In each case the reduction inequalities force the deleted parameters to satisfy their required bounds whenever the retained ones do.

Conversely, \(a_1\ge0\) gives a nonincreasing edge at the beginning, while \(c_m\ge1\) gives a strictly increasing edge at the end. The transition between them supplies a legal reduction. Induction proves the criterion.

The formulas in lines 50–53 give a bijection. Indeed, for arbitrary
\[
a_1,\ldots,a_m\ge0,\qquad c_1,\ldots,c_m\ge1,
\]
putting \(a_0=c_{m+1}=0\) gives
\[
x_{2j-2}-x_{2j-1}=a_j-a_{j-1},
\qquad
x_{2j}-x_{2j-1}=c_j-c_{j+1}.
\]
Their prefix and suffix sums recover exactly the chosen \(a_j,c_j\). The alternating sum is \(\xi\), so Lemma 2 gives reducibility to \(\xi\). These same identities recover the parameters uniquely from the block.

For the cyclic decomposition, every surviving label represents the interval ending at that label and beginning immediately after the preceding surviving label. Theorem 1 determines those surviving labels uniquely. Consequently, the blocks, their sizes \(2m_k+1\), and their parameters are unique. Different reduction histories introduce no multiplicity.

The scope clarification in line 55 matters: these are invariant data, not complete start words. Actual reconstruction also includes the excesses, their distributions, and positive run lengths. Retain the physical restriction
\[
2\rho+2m\le\ell.
\]
Within this restriction there is no further hidden inequality on the free block parameters: choose positive cyclic run lengths, then shift all boundary lifts downward by a sufficiently large multiple of \(\ell\), making every \(E_i=x_i-\beta_i\) nonnegative.

**3. Theorems 4–6: kernel formula, exponent, and trace**

**Theorem 4 — PROVED.** The kernel equation in lines 69–74 has the correct signs. After substitution, its vanishing yields
\[
(s+s^{-1})^d=S(s+ts^{-1})+s^{-1}W.
\]
The coefficient symmetries give the recurrence in line 77. Iterating it yields
\[
W_{j+1}
=\sum_{i\ge0}
t^{\,i(j+i+1)}
(1-t^{j+2i+2})Y_{j+2i+2}.
\]
Thus, with \(j=d-2M\), the exponent in \(\sigma_M(d)\) is correctly
\[
i(d-2M+i+1).
\]
The \(+1\) is necessary. Waring’s expansion then gives the stated \(\tau_L\), including the separately handled constant term. This proves lines 65–79.

**Theorem 5: block weights and the exponent — PROVED.** The run-length formulas in line 91 and the binomial distribution counts in lines 92–99 are correct. Their divided differences enumerate precisely the allowed choices, each once.

The exponent in line 86 is correctly
\[
\boxed{\theta_k^{\,d-m}}.
\]
To verify it, track
\[
\deg_\theta-\deg_{\bar\theta}-\deg_\zeta.
\]
It starts at zero on \(\eta^d\), is preserved by \(\hat D_1\), increases by one under \(\hat D_2\), and is preserved by substituting \(\eta=\theta\zeta\). After \(m\) pairs of operators, the final \(\zeta\)-degree is \(d-2m\), so
\[
\deg_\theta-\deg_{\bar\theta}=d-m.
\]
Specialization at \(\theta=1,\bar\theta=t\) identifies the remaining polynomial as \(c_m(d)\).

**The trace — PROVED.** From the odd-run length inequalities,
\[
a_m\le\sum_{j=0}^{m-1}E_{2j}-m,
\qquad
e'=E_{2m}+a_m\le\sum_{j=0}^{m}E_{2j}.
\]
Hence the coefficient of \(z^{e'}\) is divisible by \(\theta^{e'}\). Modulo \((p,q)^N\), every block operator therefore has image in polynomials of degree below \(N\).

This gives a finite free module on which to compute the trace. Translation by \(\gamma_k\) is an invertible basis change on that module. The final centered basis matches the initial one because the run index is cyclic. Closing the boundary state by taking the trace therefore counts each start word once.

**Minor GAP in the displayed domains of Theorems 5–6.** Line 111 says the sum is over “all \(r\ge0\)” and the listed allocations, but these conditions can produce negative intermediate degrees. The expressions are then literally undefined.

For example, take final run lengths
\[
(\kappa_1,\kappa_2,\kappa_3,\kappa_4)=(1,1,1,3),
\]
and choose
\[
r=0,\quad (m_k)=(1,0,0,0),\quad (j_k)=(0,0,0,2).
\]
These satisfy the printed conditions, but give
\[
(d_1,d_2,d_3,d_4)=(0,-2,-2,0),
\]
requiring undefined terms such as \(c_0(-2)\).

**Repair:** In Theorem 5, declare a summand zero when \(d<2m\), before writing its output power. In Theorem 6, restrict the sum to
\[
\boxed{d_k\ge2m_k\quad\text{for every }k.}
\]
Equivalently, terminate a summand as zero at its first invalid intermediate degree.

With this clarification, Theorem 6 is **PROVED** by expanding the trace. The return condition is exactly \(\sum j_k=2m\), and
\[
2m=\sum j_k\le\sum(\kappa_k-1)=\ell-2\rho
\]
gives the stated bound.

**4. Corollary 7: rationality and denominator — PROVED**

The argument in lines 115–119 is correct, using the clarified summation domain.

For fixed allocations, write \(d_k=r+\alpha_k\). Theorem 4 expresses
\[
(1-t)^{2m_k}c_{m_k}(d_k)
\]
as a finite sum of terms
\[
\pi_\lambda(d_k)t^{\lambda d_k},
\qquad
0\le\lambda\le m_k,\qquad
\deg\pi_\lambda\le m_k-\lambda.
\]
The degree bound follows directly from the degrees of \(\tau_L\) and the binomial factors in \(\sigma_M\).

After multiplying over blocks and including the \(\theta_k\)-weights, the tail in \(r\) consists of sums
\[
\sum_{r\ge r_0}\pi(r)t^{(\rho+\lambda)r},
\qquad \deg\pi\le m-\lambda.
\]
Their denominators divide
\[
(1-t^{\rho+\lambda})^{m-\lambda+1}.
\]
The \(\gamma_k\) factors and the factors from Theorem 4 together require at most \((1-t)^{\ell-2\rho}\). The finite initial segment introduces no additional denominator.

This proves the stated common denominator. Finally, multiplying the integer formal power series \(\Gamma_m\) by the displayed integer polynomial produces an integer formal power series. Since the rational argument also makes it a Laurent polynomial, it must be an ordinary polynomial with integer coefficients.

The denominator is a **common denominator**, not a claim of a reduced denominator. Numerator nonnegativity is neither stated nor established.

**5. Programs, controls, and the q-secant observation**

I reran the supplied `count.py` at every requested length and bound, and `cm_check.py 40`. Both resulting logs match the frozen logs byte for byte.

The exhaustive enumeration in `count.py`, lines 71–83, covers every labelled initial sign pattern, every pair of excess totals in the indicated square, and every distribution satisfying \(|\sigma|<\ell\). Every nonconstant final word occurs, since it is itself an initial word with zero excess.

| \(\ell\) | Bound on each \(J_\pm\) | Initial words | Final words |
|---:|---:|---:|---:|
| 4 | 8 | 7,542 | 14 |
| 5 | 5 | 17,580 | 30 |
| 6 | 4 | 47,170 | 62 |
| 7 | 3 | 67,760 | 126 |
| 8 | 2 | 48,222 | 254 |

No coefficient discrepancy was reported. The formula implementation in lines 51–68 already excludes invalid degrees, as required by the statement repair above.

The controls have the following precise interpretation:

- The wrong exponent \(i(d-2M+i)\) is detected at every length \(6,7,8\). It need not fail for every final word: at length 8, twelve \(m=2\) comparisons still pass.
- This control can detect failure through polynomial divisibility before coefficient comparison: `cm(2,4,1)` returns `None`. Thus it is not uniformly a comparison against coefficients of a fully expanded wrong rational candidate.
- Removing the final denominator factor fails the finite-support check in 20 of 23 cases; three still pass. This is consistent with cancellation in particular cases.
- The negative-numerator diagnostic in 15 cases is not a failure of Corollary 7.
- The denominator checks through degree 40 are finite numerical checks, not proofs of rationality.

The supplied Lemma 2 test covers \(216+3125+2187=5528\) sequences, as stated. Theorem 4 is compared with the operator definition in 55 cases. The q-secant comparison tests seven complete polynomials.

My independent `verify_independent.py` additionally completed:

- 5,528 finite-sequence checks of Lemma 2 and parameter inversion;
- 2,460 constructions from free block parameters;
- 144 exact integer evaluations of Theorem 4;
- 96 exact integer evaluations of the \(\theta^{d-m}\) scaling;
- polynomial comparisons with the q-secant formula for \(m=1,\ldots,7\);
- direct integer-update enumeration of 14,744 initial words, giving 6,386 coefficient comparisons.

The independent enumeration used bounds \(3,2,2,1,1\) at lengths \(4,\ldots,8\). All comparisons passed. Its output is in `independent.log`.

Line 133 explicitly labels the q-secant coincidence as numerical and unproved. It does not use an identity for arbitrary \(m\) in any proof. That distinction is appropriate. In the linked arXiv version, the cited formula is **Theorem 1.4, equation (8)**, so the reference “Theorem 4” should be adjusted accordingly. [Josuat-Vergès, *A q-enumeration of alternating permutations*](https://arxiv.org/pdf/0907.1004#page=3)

No novelty claim is made here, and I did not repeat the broader literature searches or rerun the confluence/random suites.

The environment rejected the requested `nice -n 15` priority adjustment, although the launched verification command continued and completed. I did not retry or bypass that restriction.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a third working note in English, NOTE38, from which Section 9 of version 2 of [AMR-2026-067](../papers/signed-cyclic-words/paper.md) is made. The note is not included, and the line numbers refer to it; `paper.md` in part 1 of the report is a form of the paper before version 1. Theorem 1 of NOTE38 is Theorem 8.1 of the paper, Lemma 2 is Lemma 9.1, Theorems 3, 4, 5 and 6 are Theorems 9.2, 9.3, 9.4 and 9.5, and Corollary 7 is Corollary 9.6. The clarification of the range of summation that the report asks for is made in Theorems 9.4 and 9.5, and was confirmed in [ANS-650](ANS-650-codex-signed-words-4.md). The coincidence with the q-secant numbers, which was not proved in NOTE38, is now Theorem 10.3. The programs `count.py` and `cm_check.py` correspond to `check_count.py` and `check_cm.py`. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `e967d7ef010570126c18486d7d92077d77b3dfa1d63df9b67b172f60a0e98f38`.
