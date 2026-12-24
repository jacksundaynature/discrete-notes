**ANS-643 — Review of NOTE36**

All line references below refer to the frozen `NOTE36.md`, unless another filename is specified.

**Mathematical verdict: PROVED for all five requested results.** I found no false theorem statement. The two stopping-time arguments count distinct conversions correctly; the interval characterization in Proposition 3 is valid; and the trace calculation in Theorem 6 is legitimate over formal power series. There is one gap in the description of the program coverage, identified below.

| Item | Verdict | References |
|---|---|---|
| Theorem 2: stopping-time bound and sharpness | **PROVED** | Lines 38–46 |
| Proposition 3: one-sign count | **PROVED** | Lines 50–61 |
| Proposition 4: one final minus sign | **PROVED** | Lines 63–69 |
| Theorem 5: preservation and displacement of boundaries | **PROVED** | Lines 73–80 |
| Theorem 6: generating function | **PROVED** | Lines 84–96 |
| Angel/Woelki comparison | **CORRECT within its stated numerical scope**, with a clarification recommended | Lines 111–118 |
| Claim that `check.py` directly tests both conversion-counting arguments | **GAP in program documentation**, repairable | `check.py`, lines 1–2, 35–38 |

The proofs below are mathematical arguments. The finite checks reported afterward are **numerical evidence**, not proofs.

**1. Theorem 2 — PROVED**

The token description in Lemma 1, lines 28–32, is correct. A site retains its sign while it has excess. An incoming token of the opposite sign consumes one unit of that excess and acquires the site’s sign. A site with zero excess simply takes the incoming token’s sign.

Every conversion reduces total excess by one. If some excess remained after conversions ceased, all circulating tokens would have to agree with every site retaining excess. They would therefore all have one sign. The sum would then have absolute value at least \(\ell\), contradicting the standing assumption. Thus there are exactly \(J_++J_-\) conversions, and both final signs occur.

Use the convention implicit in the note: the initial state is time \(0\), and conversions during the first update occur at time \(1\).

For the upper bound, the case \(T\leq\ell-2\) is immediate. Otherwise assume, after exchanging signs if necessary, that a positive site \(n\) makes a last conversion at time \(T\). Choose a token whose final sign is negative. Its visit to \(n\) in the interval
\[
[T-\ell+1,T]
\]
occurs at a time \(s<T\). It leaves that visit positive and subsequently undergoes a negative conversion at a site
\[
k=n-\delta,\qquad 1\leq\delta\leq\ell-1,
\]
at time \(s+\delta\leq T\).

The two counting arguments are valid separately.

For line 42, take every \(s'\in\{0,\ldots,s\}\). The token at \(n\) at time \(s'\) is positive there and is negative when it reaches \(k\) at time \(s'+\delta\). Consequently it undergoes a negative conversion at some time \(s'+i\), at site \(n-i\), where
\[
1\leq i\leq\delta<\ell.
\]
These conversions are distinct: their site determines \(i\) uniquely in this range, and their time then determines \(s'\). Hence
\[
J_-\geq s+1\geq T-\ell+2.
\]
This remains valid if a token makes several circuits: it is conversion events, rather than token identities alone, that are being distinguished.

For line 44, take every
\[
r\in\{0,\ldots,T-\ell+\delta\}.
\]
Since
\[
T-\ell+\delta<s+\delta,
\]
site \(k\) still has negative excess at those times. The token there is negative and reaches \(n\) by time \(T\), so it undergoes a positive conversion at time \(r+i\), at site \(k-i\), with
\[
1\leq i\leq\ell-\delta<\ell.
\]
Again, the site determines \(i\), and the time determines \(r\). Thus these are distinct events, giving
\[
J_+\geq T-\ell+\delta+1\geq T-\ell+2.
\]

Together these inequalities prove
\[
T\leq\ell-2+\min(J_+,J_-).
\]

The sharpness construction in line 46 also works, including when \(j\geq\ell\). Write
\[
j=J_-\leq J_+,\qquad c=J_+-J_-.
\]
Admissibility implies \(0\leq c\leq\ell-2\). Place excess \(j+c\) at positive site \(1\), excess \(j\) at negative site \(0\), and choose \(c\) additional negative unit entries among sites \(2,\ldots,\ell-1\).

While site \(1\) remains positive, site \(0\) consumes its excess at times \(1,\ldots,j\), and its tokens at times \(0,\ldots,j\) are negative. The negative arrivals at site \(1\) consist of:

- the \(c\) initial negative tokens at times at most \(\ell-2\);
- the tokens leaving site \(0\) at times \(0,1,\ldots\), arriving at site \(1\) after another \(\ell-1\) steps.

For \(j>0\), the first \(j+c\) negative arrivals include precisely the first \(j\) of those returning tokens. The last arrives at time
\[
(j-1)+(\ell-1)=\ell-2+j.
\]
Before then fewer than \(j+c\) units have been consumed, which verifies the assumed persistence of site \(1\) by induction. For \(j=0\), choosing site \(\ell-1\) among the additional negatives makes the last arrival occur at time \(\ell-2\). The construction has sum \(\ell-2\), so it satisfies the hypotheses.

**2. Propositions 3 and 4 — PROVED**

For Proposition 3, lines 54–58, the letters are encoded quantities:
\[
a_n=
\begin{cases}
e_n,&u_n>0,\\
-1,&u_n=-1.
\end{cases}
\]
They are not the original odd entries. Naming these letters separately would make the proof easier to read.

The necessity of cancellation inside the stated gaps can be made explicit as follows. With \(J_-=0\), tokens can change sign only from negative to positive. Therefore every negative token of the final word was initially negative and is never converted.

Take a gap between successive final negative tokens, with lifted endpoints \(a<b\). A positive site \(n\in(a,b)\) encounters the surviving negative token \(b\) at time \(b-n<\ell\). Its excess must already have been exhausted before that encounter. Thus every conversion at that site concerns a token initially indexed strictly between \(n\) and \(b\). In particular, its conversions stay inside this gap and match excess to negative tokens on its right.

Applying this argument to every positive site shows that every conversion occurs inside its own gap. Every initially negative token inside a gap is eventually converted, because its final sign is positive. Consequently each gap has equal total capacity and demand. In every prefix of that gap, negative demand is matched to capacity farther left in the same prefix. Its encoded partial sum is therefore nonnegative.

This supplies the precise justification for line 56:

> “All \(-\) letters in the gap are converted, and … this is done by places of the same gap.”

For sufficiency, the induction in line 58 is sound. At a positive-capacity site \(n\), let \(q\) be the first endpoint for which the encoded sum over \([n,q]\) is zero. Such an endpoint exists: the sum starts positive, ends nonpositive by the gap’s total-zero condition, and can decrease only in steps of one.

Before \(q\), the partial sums starting at \(n\) are strictly positive. Thus every positive-capacity site \(n'\in(n,q]\) has its corresponding first-zero endpoint \(q'\leq q\). Induction shows that these sites consume their capacities on tokens originating in \((n,q]\). The total-zero identity leaves exactly \(e_n\) initially negative tokens unconverted when they reach \(n\). Site \(n\) therefore consumes all its excess before encountering a token beyond \(q\). This proves that all conversions remain within the gaps and that their separating negative tokens survive.

The cycle-lemma enumeration in lines 60–61 is also correct. For a gap of length \(g\geq1\), append one \(-1\). Among words of length \(g+1\), total \(-1\), and letters at least \(-1\), exactly one cyclic rotation has nonnegative proper partial sums. A nontrivial period is impossible because the total is \(-1\). With exactly \(J+1\) negative letters, the count is
\[
\frac1{g+1}\binom{g+1}{J+1}\binom{g-1}{J}
=
\frac1g\binom gJ\binom g{J+1}.
\]
Empty gaps contribute \(N_0=1\). This proves Proposition 3.

For Proposition 4, conservation of the sum gives
\[
m=J_+-J_-+1=D+1
\]
initial negative sites, so \(0\leq D\leq\ell-2\). The total number of initial words is
\[
\binom{\ell}{D+1}
\binom{j+\ell-2}{\ell-D-2}
\binom{j+D}{D}.
\]
Every final word has exactly one negative token. Rotation equivariance makes the fibers over its \(\ell\) possible locations equinumerous. Dividing by \(\ell\) and simplifying gives exactly
\[
\frac1{\ell-1}
\binom{\ell-1}{D}
\binom{\ell-1}{D+1}
\binom{j+\ell-2}{\ell-2}.
\]
This argument does not require an unjustified assumption about orbit sizes of the initial words.

**3. Theorem 5 — PROVED**

Lines 78–80 give the correct local evolution.

At a run’s right boundary \(n_i\), either the site has positive excess, in which case the physical boundary stays fixed and
\[
\beta_i\mapsto\beta_i+1,\qquad E_i\mapsto E_i-1,
\]
or it has zero excess, in which case the physical boundary moves one site left and \(\beta_i\) remains fixed.

A site gained or lost through a sign change has zero excess. Hence there is no additional contribution to the run’s excess, and
\[
x_i=\beta_i+E_i
\]
is invariant while the run labels survive.

Each physical boundary moves left by zero or one site. Consecutive boundaries therefore cannot cross; they can only coincide, causing a run to disappear. New runs cannot arise.

For the first disappearance, retain the old labels through the update, before merging. If run \(i+1\) disappears, then
\[
\beta_i=\beta_{i+1},\qquad E_{i+1}=0,
\]
and therefore
\[
x_i=\beta_i+E_i\geq\beta_{i+1}=x_{i+1}.
\]
This contradicts initially strict cyclic ordering. Conversely, if no run disappears, all \(x_i\) remain invariant until all excess is exhausted, when they become the strictly ordered final boundaries.

Thus the ordering criterion and the displacement by the excess of the run on the left are both correct.

**4. Theorem 6 — PROVED**

The combinatorial parametrization in lines 87–90 is correct:
\[
L_i=\kappa_i-E_i+E_{i-1}\geq1,\qquad
\#\text{distributions}
=\binom{\kappa_i-1+E_{i-1}}{E_i}.
\]
For fixed final boundaries, such data reconstruct the initial boundaries and excess distributions. Theorem 5 guarantees that the resulting word preserves its runs and has the desired final word. Conversely, the initial boundaries and their excesses determine their final boundary labels, so periodicity of the final word introduces no extra multiplicity.

The matrix entry
\[
[z^e]A_i(z^f)=\binom{\kappa_i-1+f}{e}w_i^e
\]
establishes the trace representation. For any fixed \(p^a q^b\), only finitely many excess vectors contribute, so the combinatorial series is well-defined in \(\mathbb Z[[p,q]]\).

The finite-dimensional justification in line 93 is valid. Let
\[
R_K=\mathbb Z[[p,q]]/(p,q)^K,\qquad
F_K=\operatorname{span}_{R_K}(1,z,\ldots,z^{K-1}).
\]
Every coefficient of \(z^e\) in the output of the last operator contains \(w_{2\rho}^{\,e}\). Hence the full product has image in \(F_K\) modulo \((p,q)^K\). Its trace can therefore be computed on this finite free module.

Crucially, \(F_K\) is the module of polynomials of degree below \(K\), **not** the quotient ring by \(z^K\). Translation by any element of \(R_K\), including \(z_0\), preserves this module and has inverse translation by \(-z_0\). Ordinary finite-matrix trace invariance under conjugation applies.

Writing
\[
(Ah)(z)=G(z)h(\alpha+\omega z),\qquad
\omega=(pq)^\rho,\qquad
z_0=\frac{\alpha}{1-\omega},
\]
translation gives
\[
h(z)\longmapsto G(z+z_0)h(\omega z).
\]
In the monomial basis its diagonal entries are \(G(z_0)\omega^e\). Taking compatible traces modulo every \((p,q)^K\) yields
\[
\operatorname{tr}A=\frac{G(z_0)}{1-(pq)^\rho}.
\]
Both the fixed point and the geometric series are legitimate formal power series, since the relevant denominators have constant term one.

Finally, the cyclic fixed-point equations in line 96 have a unique solution. Shifting their indices by two preserves the equations, so uniqueness gives \(z_{i+2}=z_i\). Consequently
\[
z_{i-1}
=1+w_i(1+w_{i+1}z_{i-1})
=\frac{1+w_i}{1-pq},
\]
and
\[
G(z_0)=
\frac{(1+p)^{P-\rho}(1+q)^{M-\rho}}
     {(1-pq)^{\ell-2\rho}}.
\]
This proves the stated generating function.

There is also no issue with spatial translation: rotating all initial and final site labels is a bijection preserving the excesses and run counts. The formula is rotation invariant, and indeed depends only on \(P,M,\rho\).

**5. Literature comparison and program coverage**

The numerical identification in line 113 is correct. Section II, page 2, equation (1) of [Woelki’s paper](https://arxiv.org/pdf/1311.2388) gives
\[
\frac1{L+1}\binom{L+1}{N}\binom{L+1}{N+1},
\]
which becomes the coefficient of \(p^J\) in \(N_g(p)\) under \(g=L+1,\ J=N\). Woelki attributes this result to Derrida, Janowsky, Lebowitz and Speer. It is a total stationary weight at fixed particle number, in the stated normalization, and appears in the discussion of random-sequential updating; it should not be described as an arbitrary parallel-update count.

[Angel’s paper](https://arxiv.org/pdf/math/0501005), Theorem 2.2 and Section 4, does give the uniform-pair collapsing construction and the factorization \(\prod_i W(A_i)\) over segments between separator sites. In his particle/antiparticle convention those separators represent second-class particles. His individual factors depend on the internal binary segment, whereas Woelki’s Narayana expression sums weights at fixed particle number.

Thus the note correctly identifies known numbers and a related segment factorization. Its explicit statement that no bijection was worked out appropriately limits the claim. To remove ambiguity, replace “the numbers and the product form … are known” with:

> The Narayana factors coincide with known fixed-particle-number TASEP weight sums, and Angel proves a related factorization of collapse multiplicities over segments. No equivalence of the dynamics or bijection between these preimage sets is asserted.

I checked these two primary sources during this review; the recorded clock reading was **2026-12-25 02:53:00 JST**. This was verification of the cited comparison, not a broader novelty search.

The supplied programs meaningfully test the main formulas, with the following limits:

| Program | What the code checks |
|---|---|
| `check.py`, lines 24–46 | Exhaustive bounded-excess enumeration; agreement of final output and stopping time between token and integer simulations; the stopping bound and attained maxima; Propositions 3 and 4 |
| `family.py`, lines 5–12 | The sharpness construction for \(2\leq\ell\leq9\), \(0\leq j\leq8\), and the specified choices of additional negatives |
| `runs.py`, lines 19–44 | Initial/final run counts, final boundary displacement, the ordering criterion, and coefficients of Theorem 6 |
| `gf.py`, lines 14–40 | Finite enumeration and searches for rational fits; not proofs of the fitted generating functions |
| `reduce.py`, lines 15–24 | Random experiments concerning order-dependent boundary reduction |

**GAP — program documentation only.** The `check.py` docstring promises:

> “(P) both counting steps in the proof of (T)”

However, the conversion log obtained at line 35 is never inspected. Lines 36–38 compare final outcomes and test the bound and sharpness; they do not directly test the two event-counting certificates. This can be repaired by checking the selected conversion events and their distinctness, or by removing the unused promise. Similarly, the comparison supporting Lemma 1(a) is an endpoint comparison, rather than a step-by-step comparison.

The scripts generally accumulate Boolean counters instead of asserting success. Also, `run_all.sh` compares against saved logs; log equality alone is not a mathematical correctness criterion. The inspected saved logs contain no failed substantive checks.

**Independent numerical verification.** I wrote `verify_independent.py` from the simultaneous integer update, without importing the supplied programs. The final run exited successfully and exhaustively checked:

| Length \(\ell\) | Bounds on each of \(J_+,J_-\) | Initial words | Result |
|---:|---:|---:|---|
| 2 | 12 | 26 | PASS |
| 3 | 10 | 726 | PASS |
| 4 | 7 | 5,320 | PASS |
| 5 | 5 | 17,580 | PASS |
| 6 | 4 | 47,170 | PASS |
| 7 | 3 | 67,760 | PASS |
| **Total** | | **138,582** | **PASS** |

These checks cover all 240 labelled final words across these lengths. They verify the local token/excess transition at every update; exhaustion of exactly the initial total excess; the stopping bound and sharpness for every occurring nonzero excess pair; distinctness of the two selected families of conversions when \(T\geq\ell-1\); the interval characterization and counts of Proposition 3; Proposition 4; intermediate boundary invariants before the first disappearance; and the coefficients of Theorem 6. The output is recorded in `independent.log`.

**Blocked reproduction step.** I attempted to execute the supplied `run_all.sh` in a local copy. The copy retained read-only directory permissions, and creation of its `out/` directory failed with `Permission denied`. I stopped that reproduction attempt without changing permissions. Accordingly, I do **not** claim to have reproduced the supplied suite or matched its saved logs. The successful independent verification above is separate.

The rational fits in line 107 remain **conjectural beyond their computed ranges**, exactly as the note states.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in English, NOTE36, written before [AMR-2026-067](../papers/signed-cyclic-words/paper.md). The note is not included, and the line numbers refer to it. Lemma 1 of NOTE36 is Lemma 2.1 of the paper, Theorem 2 is Theorem 3.1, Propositions 3 and 4 are Propositions 4.1 and 4.2, Theorem 5 is Theorem 5.1, and Theorem 6 is Theorem 6.1. The missing check of the two counting arguments is now made by `check_basic.py`, and the proposed wording on the TASEP is used in the section on known results (Section 13 in version 2). The programs `check.py`, `family.py` and `runs.py` correspond to `check_basic.py`, `check_family.py` and `check_runs.py`. The programs `gf.py` and `reduce.py` and the fitted formulas are not in the paper; version 2 treats the number of all start words in another way, in Sections 9 and 10. Version 2 also added a Lean proof of Theorem 3.1. This report does not cover these additions. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `65c292fe328518e5ed65b190f7aa18f7e9a94dae0f5a97d9f952da5b582aed2b`.
