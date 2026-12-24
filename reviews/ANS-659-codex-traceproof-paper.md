**Referee report ANS-659**

**Overall verdict: PROVED for all six requested items.** I found no substantive GAP or FALSE statement in the requested results. The weighted proofs in Sections 2, 3 and 6 work as written, including the comparison of traces. The identifications with known results have the correct parameters and normalizations. Three small wording improvements are suggested below; they do not affect the verdicts.

All manuscript line references below refer to `paper.md` of the frozen manuscript. This is a review with access to the manuscript, not a blind review. The computational checks described at the end were implemented independently from the definitions.

| Requested item | Verdict | Relevant manuscript lines |
|---|---|---|
| 1. Signed stacks, weighted first good place, and trace comparison | **PROVED** | 69–117, 255–301 |
| 2. Coupled recursions and functional equation | **PROVED** | 121–194 |
| 3. Merged permutation–Motzkin proof, Lemma 7.3 | **PROVED** | 331–343 |
| 4. Theorem C and its stated dependencies | **PROVED** | 373–385 |
| 5. Known-result identifications and attributions | **CORRECT** | 237–253, 333, 349–369 |
| 6. Agreement of Theorems A–C with their proofs | **PROVED** | 29–65 |

1. **Sections 2, 3 and 6: signed states and the weight \(u\)**

   **Lemma 2.1 — PROVED** (lines 69–95).

   The two elementary stack facts are correct. A token leaves a nonempty stack with the original bottom sign, and it removes exactly one unit from every run except possibly the top run.

   The meeting dependencies in line 91 give the same token–place interactions under the reordered processing. For an admissible start word, finite exhaustion of excess makes the resulting stacks finite. Conversely, in a periodic stack trajectory with both output signs, successive output changes force the original bottom runs to disappear. Periodicity then excludes units with no originating place. This supplies the claimed bijection and uniqueness.

   The signed memory coordinate is essential and is used correctly. On a closed trajectory, the product of its local \(u\)-weights is
   \[
   u^{\frac12\sum_{x=1}^{\ell}
      ([s_x\ne s_{x-1}]-[w_x\ne w_{x-1}])}
   =u^{m}.
   \]
   Thus no half-integral or negative exponent survives in the contribution of an admissible cyclic word. Each excess unit also contributes exactly its required factor \(p\) or \(q\).

   The formal sum is coefficientwise finite: for fixed \(J_+,J_-\), there are finitely many possible start words, and the converse argument permits at most one periodic state trajectory for each.

   **Lemma 3.1(ii) — PROVED** (lines 104–115).

   The first-good-place cut separates the entries before the cut from the suffix beginning with the fixed sign \(c\). The separation also works for \(u\): the sign at the cut is fixed, so no sign-change weight depends jointly on the two free pieces.

   In the particular \(+\)-to-\(-\) transition, place \(0\) converts precisely the \(k\) earlier minus tokens and leaves the last minus token unchanged. Consequently its excess is exactly \(k\), giving \(p^k\). The prefix start-sign sequence has \(2\mu+1\) changes, while the prescribed outputs have one change. The remaining factor is therefore \(u^\mu\), exactly as stated.

   The coefficient is a polynomial: all units before the cut are consumed by the finite collection of tokens under consideration, so their total excess is bounded.

   **Lemma 3.1(i) — PROVED** (lines 101, 111–117).

   After sufficiently many output changes, every original run has disappeared before the final change token passes. The existence and minimality arguments for a good place then apply.

   There is no difficulty when that last change occurs before token \(N\). Once the lower portion of the stack is empty, it remains empty; hence all subsequent prescribed outputs come from the suffix above the cut. This gives the full factor
   \[
   M_{c\to c}^{\,N-i}Z_c,
   \]
   rather than merely a factor terminating at the last change.

   For fixed initial state and prescribed outputs, the prefix weight is a finite sum of monomials in \(p,q,u^{1/2},u^{-1/2}\), with nonnegative integer coefficients. Thus the positivity assertion needed later in Section 6 is preserved.

   **Section 6 — PROVED** (lines 265–301).

   I checked the four parts separately.

   - **Spaces and boundedness** (lines 265–267). The substitution \(p=p_0\delta^2,\ q=q_0\delta^2\) is injective on the formal coefficient ring because \(p_0,q_0\) are independent indeterminates. Powers of \(u^{1/2}\) have norm \(1\). Adding \(e\) units contributes the norm factor \(\lambda_0^{-e}\), and removing units improves the bound. The stated operators and \(\Lambda_c\) are bounded. The presence of a sign change in \(w\) makes \(X_w\) compact.
   - **Injectivity of \(\Lambda\)** (lines 269–275). The diagonal operator with eigenvalues \(t^n\) isolates the least nonzero coordinate of a vector in the kernel. The remaining minimal-index argument is correct: applying the sign-changing intertwiner to the two recurrences produces the contradiction \((1-t)\Lambda_-(\varepsilon_{n-1})=0\).
   - **Dead states and compact quotient** (lines 277–287). Positivity justifies invariance of the closed span of dead states and the absence of cancellation between surviving paths. Along a path contributing to \(M_w^k\), the state after \(j\) periods has at least \(k-j\) runs. Its next period therefore removes at least \(k-j-1\) units. Multiplication of these bounds gives
     \[
     \left\|M_w^k\big|_{\bar{\mathcal N}}\right\|
       \le \lambda_0^{-k(k-1)/2}.
     \]
     This proves the asserted resolvent convergence and excludes every nonzero generalized eigenvalue on the dead subspace.

     For a nondead state, the \(i\)-th original run from below must disappear within the first \(i\ell\) tokens. Since each token removes at most one unit of that run, its length is at most \(i\ell\). In particular, states with at most \(R\) runs have length at most
     \[
     \ell R(R+1)/2.
     \]
     There are finitely many such states. Together with the column bound \(\lambda_0^{-(r-1)}\), this proves compactness of \(\bar M\). The diagonal trace consequently has exactly the interpretation claimed in line 287.
   - **Multiplicity comparison** (lines 289–301). The projections are correctly taken on \(\mathcal O\) and \(\mathcal Q\), where the respective operators are compact. Injectivity on each nonzero generalized eigenspace follows from injectivity of \(\Lambda\) and the dead-subspace resolvent bound. For surjectivity, eventual membership of every basis state in \(\Lambda\) of the finite-support vectors, followed by spectral projection and invertibility on the generalized eigenspace, gives the displayed inclusion in line 296. Density then suffices because the target image is finite-dimensional and closed.

   The invocation of non-Archimedean Fredholm theory is appropriate for these spaces. Serre’s Proposition 7 supplies the determinant and diagonal trace, and Proposition 12 supplies the finite-dimensional Riesz decomposition and multiplicities. These hypotheses concern complete non-Archimedean fields and apply to the field used here. [Serre, original article](https://www.numdam.org/article/PMIHES_1962__12__69_0.pdf#page=2).

   Finally, returning from the generic valued-field identity to the formal identity is justified. On a diagonal path for \(X_w\), the numbers of \(A\)- and \(B\)-steps agree; the number of possible \(B\)-steps is bounded by the finite word length. Thus its trace also has polynomial dependence on \(u\). No specialization \(u=1\) is used in this argument.

2. **Section 4: recursions and elimination**

   **Lemma 4.1 — PROVED** (lines 129–155).

   Removing place \(1\) gives the stated three cases. If the remaining \(n-1\) earlier outputs contain \(k'\) minus signs, the two nonempty-prefix contributions are
   \[
   \sum_{e=0}^{k'}p^e r^{k'-e}
     =\frac{p^{k'+1}-r^{k'+1}}{p-r}
   \]
   and
   \[
   \sum_{e=0}^{n-2-k'}q^e r^{1+k'+e}
     =\frac{r\big(r^{k'}-(rq)^{n-1}q^{-k'}\big)}{1-rq}.
   \]
   In particular, the strict inequality on the excess of a minus place is necessary: equality would make that place good.

   The extra factor \(u\) belongs exactly to \(I_+\) in the recursion for \(W_r\). For a minus first place, neither recursion acquires an additional factor. The treatment of \(L=0\), including its weight \(u^0\), is correct.

   **Lemma 4.2 — PROVED** (lines 165–194).

   Both identities in (4) follow directly from the definitions of \(\alpha,\beta\). With \(r=\alpha/\beta\), the combination “second recursion minus \(y\) times the first” cancels both unknown terms \(U_rh,W_rh\):
   \[
   (y-u)a_1=-y\alpha,\qquad (1-y)a_2=\alpha.
   \]
   The substitutions in line 191 then give precisely (3), including its factor \(p\) and the term \(\Phi(\beta)/y\).

   The argument is valid at both Laurent expansions. In particular, \(r\to p\) at infinity and \(r\to1/q\) at zero cause no singular specialization of \(U_r,W_r\), whose coefficients are polynomials in \(r\). The displayed quotients in the recursions have removable singularities.

   I also checked the intervening inverse argument, Lemma 5.1 (lines 199–229), because the trace proof uses it. Its two expansion symmetries and coefficient-extraction signs are correct.

3. **Lemma 7.3: the merged permutation–Motzkin proof**

   **PROVED** (lines 331–343).

   The relevant statistic can be counted when the intermediate value \(x_k=v\) is inserted. An occurrence requires its smaller endpoint \(x_i\) to have appeared and its larger endpoint \(x_{i+1}\) still to be absent. Such endpoints \(x_i\) are exactly the right endpoints of the nonterminal blocks lying to the right of \(v\).

   This gives the following contributions:

   | Insertion | Height change | Sum of weights |
   |---|---:|---:|
   | Valley in the alternating suffix | \(h\to h+1\) | \([h+1]\) |
   | Peak in the alternating suffix | \(h\to h-1\) | \([h]\) |
   | Letter in the increasing prefix | \(h\to h\) | \(t^h\) |

   The prefix letters must be included in the statistic. Each such letter contributes \(h\), rather than zero.

   The insertion choices are reversible: prefix letters occupy their next increasing-prefix position; valleys create an ordered block; peaks merge adjacent blocks, including the terminal block. The initial and final heights are zero. At every height boundary the numbers of upward and downward crossings agree, so the factors on an upward crossing and its corresponding downward crossings can be combined into the stated down-step weight \([h]^2\).

   **Wording suggestion:** in line 337, replace “smaller than its neighbours” by “smaller than its neighbours within the alternating suffix.” There is no prescribed comparison with \(x_b\). The existing construction already treats the suffix separately, so this is a boundary clarification rather than a gap.

   Lemmas 7.1 and 7.2 are also **PROVED**. In particular, the backward monomial-path correspondence in Lemma 7.2 has the correct ranks, and sorting the complemented prefix does not change the statistic because only its set of values matters.

4. **Section 8: Theorem C and its dependencies**

   **PROVED** (lines 373–385).

   For the coefficient under consideration, \(L=d-b=2m\). Attaining the exponent \(u^m\) forces every adjacent pair in
   \[
   +,s_1,\ldots,s_{2m},-
   \]
   to differ. Thus the place signs are exactly \((-,+)^m\), as claimed.

   Building the prefix from right to left gives
   \[
   k_{N+1}=k_N-e
   \quad\text{at a plus place},
   \]
   and
   \[
   k_{N+1}=k_N+1+e
   \quad\text{at a minus place}.
   \]
   The bounds on \(e\) in line 375 are correct, including the strict bound for a minus place. They are precisely the rank inequalities needed for the alternating suffix. The first added rank ranges freely through \(0,\ldots,b\), explaining the absence of a condition between \(x_b\) and \(x_{b+1}\).

   At a minus place, the excess equals the rank increase minus one. Lemma 7.1 therefore identifies its contribution to \(\nu\) exactly, giving
   \[
   \nu=J_-,\qquad
   k_d=b+m+J_--J_+.
   \]
   Hence
   \[
   u^m p^{k_d+J_+}q^{J_-}
      =u^m p^{b+m}t^{\nu},
   \]
   with the correct power \(p^{b+m}\).

   The dependency statement in line 385 is accurate. The proof uses the definition from Lemma 3.1(ii), the single-place count underlying Lemma 4.1, and the permutation identity of Theorem B. It does not require Lemma 4.2, the inverse operator, or the trace comparison.

   The correspondence is specifically with the entries before the first good place that define this coefficient of \(U_p\). It should retain that local meaning when described informally as a correspondence for start words.

   **Wording suggestion:** in line 65, “the ranks of the letters” could be made more precise as “the ranks of the added suffix letters.” The first \(b\) letters have the fixed increasing-prefix ranks.

5. **Known results, normalizations and attributions**

   **Section 5 — CORRECT** (lines 237–253).

   Under \(y=\sqrt{u/p}\,s\), the two polynomial coordinates become \(s+s^{-1}\) and \(t^{-1/2}s+t^{1/2}s^{-1}\), respectively. Formula (6) consequently becomes exactly the displayed operator \(\mathcal D\), after the separate changes of coordinates on its source and target.

   Equations (9)–(10) of Atakishiyev–Klimyk give this operator, and their equation (14) gives its eigenvalue \(t^{-n/2}\). Their discussion also explicitly identifies the 1998 statement and the 2001 generating-function proof. The manuscript reports that earlier attribution accurately and does not suggest that it consulted those two earlier papers directly. [Atakishiyev–Klimyk, original paper](https://arxiv.org/pdf/math/0602375).

   The scaling of the \(P_n^c\) gives \(VP_n^-=p^{-n}P_n^+\), not a shifted power of \(p\). Lemma 5.2 and its generating-function proof are correct. The known eigenrelation is properly distinguished from the identification of its inverse with the combinatorially defined \(U_p\).

   **Chebikin attribution — CORRECT** (lines 61, 333).

   Reversal converts the manuscript’s statistic to \(31\!-\!2\) on down-up permutations, without replacing \(t\) by \(t^{-1}\). Chebikin’s Lemma 9.4 identifies his statistic with \(31\!-\!2\), and Theorem 9.5 gives the required weighted Dyck-path sum. Thus citing Theorem 9.5 is correct; mentioning Lemma 9.4 as well would make the statistic identification easier to locate. [Chebikin, original paper](https://arxiv.org/pdf/0804.1935).

   **Section 7.4 — CORRECT** (lines 349–369).

   Setting \(x=0\) in the continued fraction gives the cited \(q\)-secant continued fraction. Its attribution to Han–Randrianarivony–Zeng through Josuat-Vergès is supported by the latter’s Definition 1 and introduction. [Josuat-Vergès, *A q-enumeration of alternating permutations*](https://arxiv.org/pdf/0907.1004).

   The Al-Salam–Chihara specialization is
   \[
   a_1+a_2=\zeta,\qquad a_1a_2=t,\qquad \eta=2x.
   \]
   It gives the Jacobi coefficients
   \[
   b_h=t^h\zeta,\qquad \lambda_h=(1-t^h)^2,
   \]
   exactly matching the weighted paths defining \(\mathcal B\). The precise normalization is
   \[
   \mathcal B\eta^N=2^N\mu_N.
   \]
   Josuat-Vergès’s Theorem 6.1.1 gives the moment expansion with the Gaussian-binomial sums \(R_n\), and Section 6.2 gives the \(q\)-secant specialization. [Josuat-Vergès, Sections 6.1–6.2](https://arxiv.org/pdf/0912.1279). The recurrence normalization is also confirmed by equation (6) in [Kasraoui–Stanton–Zeng](https://arxiv.org/pdf/0810.3232).

   The recurrence for \(R_n\) specializes correctly to that for \(h_n\). Lemma 7.4 is therefore appropriately presented as known. Its supplied proof is also correct: coefficient extraction from the equation for \(Y/S\) yields the factor \((1-t^{n-1})^2\), and applying \(\mathcal B\) gives \(\mathcal BY=S\).

   **Wording suggestion:** replace “up to the factor \(2^d\)” in line 363 by the explicit equality above.

   I found no known result improperly claimed as new. The opening disclaimer and the qualifications in Sections 5, 7.4 and 10 are consistent. This is a verification of the cited identifications, not an exhaustive novelty determination for the \(b>0\) permutation interpretation.

6. **Section 1: agreement of the statements with the proofs**

   **Theorem A — PROVED as stated.** The product order matches token processing, the exponent in \(T_c\) is \(n\), and the coefficient \(u\theta_c\) of \(B\) matches recurrence (7). The dependence assertion in line 41 is correct: the direct proof does not use the run-reduction formulas or the numbers \(c_m(d)\).

   **Theorem B — PROVED as stated.** Lemma 7.2 proves the operator-to-permutation identity, and Lemma 7.3 proves the path identity with precisely the stated weights. The cases \(m=0\) and \(b=0\) are included.

   **Theorem C — PROVED as stated**, with the local interpretation explained above. Its coefficient, power of \(p\), pattern statistic and rank indexing all agree with Section 8.

**Independent computational evidence — numerical, not a substitute for the proofs.**

The independently written program is `independent_checks.py`, with retained output in `independent_checks.log`. It imports none of the manuscript’s programs. The final execution completed successfully with the following results:

| Check | Exact finite range | Result |
|---|---|---|
| Simultaneous rule, periodic-stack outputs, and weighted matrix trace | \(\ell=2,\ldots,7\), with \(J_++J_-\le7,6,5,4,3,2\), respectively | 8,796 admissible start words; all 240 mixed final words; no discrepancy |
| Both coupled recursions from direct prefix enumeration | \(n=1,\ldots,4\), symbolic \(p,q,r,u,z\) | No discrepancy |
| Operator definition versus Motzkin paths | \(0\le m\le4,\ 0\le b\le6\) | All 35 cases agree |
| Operator definition versus permutation enumeration | Same rectangle restricted to \(b+2m\le8\) | All 23 cases agree; 4,302 admissible permutations |
| Theorem C’s entry-to-rank map, injectivity, statistic and weights | \(m=0,1,\ b\le4\); \(m=2,\ b\le2\) | All 13 cases agree; 145 entries |

Section 6 was assessed by its mathematical argument, not by a finite-dimensional numerical approximation. The manuscript’s full Section 9 computation inventory was not independently rerun.

The cited primary sources were consulted on 2026-12-25. No conjectural claim is needed for any of the six positive verdicts.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the text of [AMR-2026-071](../papers/signed-cyclic-words-trace-proof/paper.md) before its last changes; the line numbers refer to that form. The numbers of the sections, lemmas, theorems and equations are the same as in the published version. The three proposals of wording are followed; the changes after the report are listed in Section 11 of the paper and were not reviewed. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report, the name of an internal folder was replaced by a description, and the links to two local files were replaced by the names of the files; nothing else was changed. SHA-256 of the original report: `399b2091e0115b0147f1c2fa5a70137e69e933f89166ca2af55a8d54e99a7f6f`.
