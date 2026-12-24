**ANS-657 — Review of NOTE40 v2, NOTE41, NOTE42, and NOTE43**

**Overall verdict:** all three revisions in Part A are **ADEQUATE**. All mathematical claims requested in Part B are **PROVED**. I found no counterexample or unresolved proof gap. The dependence on NOTE41 is correctly stated, although it can be described more precisely: the configuration interpretations need its combinatorial decomposition and single-place counting, not its analytic trace argument.

Line references below refer to the frozen versions specified in the request. Numerical checks are reported separately from proofs.

| Requested item | Verdict |
|---|---|
| NOTE40 v2: terminology for the two polynomial systems | **ADEQUATE** |
| NOTE40 v2: Section 8 nonexistence argument | **ADEQUATE** |
| NOTE40 v2: Section 6(b)–(d), especially the quotient and spectral projections | **ADEQUATE** |
| NOTE41: Lemma 2, weighted splitting | **PROVED** |
| NOTE41: Lemma 3, coupled recurrences | **PROVED** |
| NOTE41: Lemma 4, elimination with ratio \(-\sigma:1\) | **PROVED** |
| NOTE41: inverse, polynomial systems, and Section 6 | **PROVED** |
| NOTE42: Lemma 1 | **PROVED** |
| NOTE42: use of the known Lemma 2 | **PROVED** |
| NOTE42: Proposition 3 | **PROVED** |
| NOTE43: Lemmas 1–2 | **PROVED** |
| NOTE43: Corollaries 3–4 | **PROVED** |
| NOTE43: Proposition 5 | **PROVED** |
| Dependence of the configuration interpretations on NOTE41 | **CORRECT** |

**1. Part A: confirmation of the revisions to NOTE40**

**Polynomial terminology — ADEQUATE** (lines 101–107 and 145).

The displayed identities are
\[
VP_n^-=p^{-n}P_n^+,\qquad T_pP_n^+=p^nP_n^-.
\]
Thus the matrix is diagonal when the source uses the \(P_n^+\) basis and the target uses the \(P_n^-\) basis. The revised text explicitly distinguishes this from an eigenvector statement on one fixed polynomial space. This resolves the previous terminology issue.

**The nonexistence argument — ADEQUATE** (line 148).

The revised hypotheses explicitly specify the normalized reverse intertwiners. Put
\[
H=Z_--\emptyset.
\]
This is an element of the completed stack space, and the continuous stack operator satisfies \(M_+H=0\). Consequently,
\[
T_-R_-H=R_+M_+H=0.
\]
Injectivity of \(T_-\) gives \(R_-H=0\), hence \(R_-Z_-=e_0\). On the other hand,
\[
R_-Z_-=R_-M_-\emptyset=X_{-\to-}e_0,
\]
which would imply
\[
(1-t)e_0=(1+q)e_0+e_1.
\]
This is impossible.

The argument applies \(R_-\) to \(H\) and \(Z_-\) as whole vectors. It does not require continuity of \(R_-\) or an unjustified interchange with an infinite sum. The final qualification correctly limits the obstruction to the stated class of maps.

**Section 6(b), the dead subspace — ADEQUATE** (line 119).

Positivity implies that every stack occurring in the image of a dead stack is dead. Thus \(\bar D\) is a closed invariant coordinate subspace. A dead stack has zero diagonal entry, since a nonzero diagonal transition could be repeated indefinitely.

Along a branch surviving \(k\) periods, the stack after \(j\) periods has at least \(k-j\) runs. Otherwise eventual capture in a nonzero positive combination of the \(M_c^iZ_c\) would contradict deadness. The first token of the next period therefore removes at least \(k-j-1\) units. Summing these removals gives
\[
\left\|(M_w|_{\bar D})^k\right\|
\le \tau^{-k(k-1)/2}.
\]
For every \(\lambda\ne0\), the stated resolvent series converges. In particular, \(\bar D\) contains no nonzero generalized eigenvector with nonzero eigenvalue.

**Section 6(c), the quotient — ADEQUATE** (line 121).

Because \(\bar D\) is a closed coordinate subspace, the quotient
\[
Q=E/\bar D
\]
has the normalized nondead stack classes as an orthonormal basis.

For a nondead stack, its \(i\)-th initial run from below must disappear within \(i\ell\) tokens. Each token removes at most one unit from that run, so its length is at most \(i\ell\). There are therefore finitely many nondead stacks with at most \(R\) runs.

Let \(P_R\) retain precisely those coordinates. The first-token removal estimate gives
\[
\|U-UP_R\|\le \tau^{-R}.
\]
Thus \(U\) is completely continuous. Its diagonal entries are the original stack diagonal entries, with only zero diagonal entries discarded. Hence
\[
\operatorname{tr}_Q U
=\sum_v\langle v|M_w|v\rangle.
\]

The field and spaces used here fall within the complete non-Archimedean framework of [Serre’s paper](https://www.numdam.org/item/PMIHES_1962__12__69_0.pdf). Local compactness is unnecessary; the relevant notion is approximation in operator norm by finite-rank operators.

**Section 6(d), equality of multiplicities — ADEQUATE** (lines 123–129).

The revised argument now places every projection on the correct space. With
\[
L=\kappa\Lambda,\qquad UL=LX_w,
\]
the spectral projections of the two completely continuous operators satisfy
\[
\pi_QL=L\pi_O.
\]
No spectral projection on \(E\) is used.

For \(\lambda\ne0\), the restriction
\[
L:O_\lambda\longrightarrow Q_\lambda
\]
is injective: \(\Lambda\) is injective, and its image of \(O_\lambda\) cannot meet \(\bar D\) nontrivially by part (b).

For surjectivity, eventual capture gives, for each stack \(v\), some \(k\) and finitely supported \(f\) such that
\[
M_w^kv=\Lambda f.
\]
Therefore
\[
U^k\pi_Q\kappa v=L\pi_Of.
\]
The operator \(U\) is invertible both on \(Q_\lambda\) and on the invariant subspace \(L(O_\lambda)\). It follows that \(\pi_Q\kappa v\in L(O_\lambda)\). Density of the stack classes and closedness of the finite-dimensional image then give
\[
Q_\lambda=L(O_\lambda).
\]
The multiplicities, and consequently the traces, agree. This fully resolves the previous ambiguity.

**2. NOTE41: the weighted trace formula**

**Lemma 1 — PROVED** (lines 11–19).

On a periodic trajectory, the stored sign is forced to be the start sign of the preceding token. The product of transition factors is
\[
\eta^{\#\text{start changes}-\#\text{output changes}}
=\eta^{2m}=u^m.
\]
Thus the decorated trace counts each starting word with exactly its required weight.

**Lemma 2 — PROVED** (lines 23–27).

The first-good-place cut continues to separate the data. At a good place \(i\), the start sign is fixed: \(s_i=c\). Consequently, the boundary factor
\[
\eta^{[s_{i-1}\ne s_i]}
\]
belongs entirely to the prefix once \(s_i=c\) is imposed. The suffix begins with \(Z_c\), and its subsequent factors depend only on its own entries.

For part (ii), the prefix starts with sign \(+\) and ends with the fixed sign \(-\). Its number of start-sign changes is \(2\mu+1\), while the prescribed full output sequence has one change. Its net factor is therefore
\[
\eta^{2\mu+1-1}=u^\mu.
\]
There is no missing boundary factor.

For part (i), the same cut works after enough output changes have consumed all inherited units. The initial stored sign affects only the prefix coefficient. The resulting suffix lies in the stated \(F_c\).

**Lemma 3 — PROVED** (lines 31–39).

After removing place \(1\), let \(k'\) count the minus exits among the remaining first \(n-1\) tokens.

For a plus place, the allowed excesses are \(0\le e\le k'\), giving
\[
\sum_{e=0}^{k'}p^er^{k'-e}
=\frac{p^{k'+1}-r^{k'+1}}{p-r}.
\]
The remainder has the \(U\)-weight. Starting the entire sequence with minus instead of plus adds two changes relative to the normalization of \(U\), so this contribution acquires one factor \(u\) in \(W\).

For a minus place, avoiding a good place requires
\[
0\le e<n-1-k'.
\]
The contribution is
\[
\sum_{e=0}^{n-2-k'}q^er^{1+k'+e}
=\frac{r\bigl(r^{k'}-(rq)^{n-1}q^{-k'}\bigr)}{1-rq}.
\]
The remainder has the \(W\)-weight, with no additional factor in either recurrence.

The empty prefix contributes \(r^nz^n\) to both. These three cases give exactly equation (1). The apparent denominators are finite geometric sums, so specialization at \(r=p\) or \(r=1/q\) is legitimate after polynomial cancellation.

**Lemma 4 — PROVED** (lines 45–71).

The two identities
\[
\omega(1-rq)=1-\sigma,\qquad
\omega(p-r)=u\sigma^{-1}-1
\]
are correct. With
\[
a=\frac r{p-r},\qquad b=\frac r{1-rq},
\]
they imply
\[
(1-\sigma)b=w,\qquad
(\sigma-u)a=-\sigma w.
\]
These are exactly the two cancellation conditions for the combination
\[
-\sigma\,(\text{first recurrence})+(\text{second recurrence}).
\]

The remaining equation is
\[
\sigma-1
=(1-\sigma)\frac z{\omega-z}
+(u-\sigma)\frac p{p-r}R
-(1-\sigma)bW_{1/q}[h(rq\,\cdot)].
\]
Using
\[
\frac{u-\sigma}{p-r}=\sigma\omega,\qquad
\frac{(1-\sigma)b}{rq}=\frac{\omega}{q}
\]
gives the displayed formula
\[
pR(\sigma)
=\frac1{\omega(\sigma)-z}
+\frac1{\sigma}
\left(
\frac1qW_{1/q}\!\left[\frac1{\omega(\sigma)/q-\cdot}\right]
-\frac1{\omega(\sigma)-z}
\right).
\]

Both expansions are justified coefficientwise: \(r\) approaches a finite value, while \(w^{-1}\) and \(\omega^{-1}\) vanish. The polynomial dependence on \(r\) prevents a hidden singularity.

**Lemmas 5–6 and the intertwiners — PROVED** (lines 75–91).

The involution is now
\[
\bar\sigma=\frac{u}{p\sigma}.
\]
The quotient defining \(Vh\) is an invariant Laurent polynomial, hence a polynomial in \(w\), of degree at most \(\deg h\).

The coefficient argument for the inverse remains valid because
\[
w'(\sigma)=-\frac{p(\sigma-\bar\sigma)}{(1-t)\sigma},
\qquad
\omega'(\sigma)=-\frac{1-qu\sigma^{-2}}{1-t}.
\]
The symmetry \(\sigma\mapsto qu/\sigma\) cancels the \(G\)-term and gives the required coefficient transformation for the remaining term. Thus \(U_pV=1\); restriction to each finite-dimensional polynomial space gives mutual invertibility.

For Lemma 6, write
\[
C=g(-a\sigma)g(-a\bar\sigma).
\]
Then
\[
E^-(a)(\omega(\sigma))=(1+a\bar\sigma)C,\qquad
E^-(a)(\omega(\bar\sigma))=(1+a\sigma)C.
\]
Substitution into (5) gives
\[
VE^-(a)=C=E^+(a/p).
\]
Hence
\[
U_pP_n^+=p^nP_n^-,
\]
and equation (6) follows.

The heading “the inverse and the eigenbasis” at line 73 could use the same revised terminology as NOTE40. This is editorial; the displayed mathematical statement is correct.

**Section 6 and the full theorem — PROVED** (lines 95–101).

The changes listed there suffice:

- In \(K=\mathbb Q(x,y,\eta)((\delta))\), every \(\eta\)-factor has norm \(1\), so the transition norm bounds remain valid.
- Decorating each stack with one of two signs preserves finiteness of the relevant coordinate sets.
- Coefficients lie in the positive Laurent-polynomial semiring in \(\eta\), so the support and deadness arguments retain their positivity property.
- Lemma 2(i) supplies the same eventual-capture statement.
- The factor \(u\) in the polynomial recurrence is a nonzero scalar in the generic field and cancels in the injectivity comparison.

The quotient argument and spectral-multiplicity comparison therefore apply unchanged.

Although the intermediate argument uses the generic field with \(u=\eta^2\), the final identity is a formal identity with polynomial dependence on \(u\). The generic substitution is injective, and the identity consequently includes specializations such as \(u=0\).

Grouping the tokenwise factors by runs gives precisely the denominator \((1-t)^{\ell-2\rho}\) and the operator product of Theorem 10.1 of 067. Thus NOTE41 proves the full weighted theorem.

**3. NOTE42**

**Lemma 1 — PROVED** (lines 11–17).

Reading a monomial path backwards gives
\[
i_{N+1}\le i_N\quad(N\text{ even}),\qquad
i_{N+1}>i_N\quad(N\text{ odd}),
\]
with weight \(t^{i_N-i_{N+1}}\) in the first case. The other restrictions in the definitions of \(D_1,D_2\) are exactly accounted for by \(0\le i_N\le N\).

Interpreting \(i_N\) as the insertion rank of \(x_{N+1}\) gives the asserted alternating permutation of \(2m+1\) letters. The condition \(i_{2m}=2m\) makes the last letter largest.

At each descent, the rank difference counts the intervening earlier values, hence occurrences of \(2\text{-}31\). Deleting the final largest letter removes no such occurrence. Complementing the remaining values changes descents to ascents and \(2\text{-}31\) to \(2\text{-}13\). Every operation is reversible, proving the weighted bijection.

**Use of Lemma 2 — PROVED** (lines 21–27 and 49).

The normalization agrees with the known result. Reversing an even up-down permutation gives a down-up permutation, and carries \(2\text{-}13\) to \(31\text{-}2\). Josuat-Vergès states the corresponding \(q\)-Euler enumeration and attributes the bijective result to Chebikin, Theorem 9.5. The same paper defines the even \(q\)-secant numbers by the continued fraction with numerators \([h]_q^2\). See [the introduction of arXiv:0907.1004](https://arxiv.org/pdf/0907.1004).

Thus the invoked known result proves exactly the equality needed here, with \(q=t\). There is no pattern-orientation or continued-fraction normalization mismatch.

**Proposition 3 — PROVED** (lines 31–39).

A prefix with \(M\) internal signs has \(M+1\) edges between its fixed endpoints \(+\) and \(-\). If it contributes \(u^\mu\), it has \(2\mu+1\) changes. Hence
\[
M\ge2\mu.
\]
Equality forces every edge to change sign, so the internal signs are exactly \((-+)^\mu\).

For \(n=2m\), the coefficient of \(u^mz^0\) therefore consists precisely of prefixes with \(M=2m\) and signs \((-+)^m\).

Adding places from right to left gives
\[
\begin{array}{ll}
+\text{ place}:&k_{N+1}=k_N-e,\quad0\le e\le k_N,\\[2mm]
-\text{ place}:&k_{N+1}=k_N+1+e,\quad0\le e<N-k_N.
\end{array}
\]
The first plus place gives \(k_1=0\). The subsequent inequalities are exactly the insertion-rank inequalities for up-down permutations.

For minus places, \(e\) counts the \(2\text{-}13\) occurrences created at the corresponding ascent, so the statistic is \(J_-\). Summing the changes in \(k\) gives
\[
k=m+J_--J_+.
\]
The weight is consequently
\[
u^mp^{k+J_+}q^{J_-}
=u^mp^mt^{J_-},
\]
as claimed. The inverse construction recovers each excess from two successive ranks.

**4. NOTE43**

**Lemma 1 — PROVED** (lines 23–31).

The backward monomial-path construction extends correctly to degree \(D\). The endpoint evaluation \(\eta=\zeta\) means that every terminal exponent \(i_D\in[0,D]\) is allowed.

A sorted initial block of \(D\) letters followed by the insertion ranks gives a unique permutation of \(d+1\) letters. The last rank \(i_d=d\) makes the final letter largest.

After deleting that letter and complementing, the initial block is decreasing. Sorting it increasingly preserves the statistic: only its set of values occurs in the pattern counts at positions \(i\ge D+1\). This operation is reversible on the specified class.

The absence of a condition between \(x_D\) and \(x_{D+1}\) is essential and is correctly stated.

**Lemma 2 and the continued fraction — PROVED** (lines 35–41).

During increasing-value insertion, a value assigned to the initial block has exactly one position: the next free place in that block. It lies to the left of every suffix block. Each of the \(h\) ordinary suffix blocks contributes one pattern occurrence, giving the level-step weight \(t^h\).

Suffix insertions have the same choices as in NOTE42:
\[
h\to h+1:\ [h+1]_t,\qquad
h\to h-1:\ [h]_t.
\]
For each height, upward and downward crossings occur equally often. Their factors may therefore be transferred to the downward steps, giving \([h]_t^2\) there and weight \(1\) upward.

This proves the Motzkin sum. First-return decomposition gives the displayed continued fraction. The specializations at \(D=0\), \(t=1\), and \(m=1\) follow as stated.

**Corollary 3 — PROVED** (lines 45–51).

The \(Q_n\) are monic, so the functional defined by
\[
L(Q_0)=1,\qquad L(Q_n)=0\quad(n\ge1)
\]
exists uniquely over \(F[\zeta]\). Iterating
\[
\eta Q_h
=Q_{h+1}+t^h\zeta Q_h+(1-t^h)^2Q_{h-1}
\]
expresses \(L(\eta^d)\) as the Motzkin sum with level weight \(t^h\zeta\) and downward weight
\[
(1-t^h)^2=(1-t)^2[h]_t^2.
\]
A path with \(m\) downward steps has \(d-2m\) level steps, so its contribution has precisely the factor
\[
(1-t)^{2m}\zeta^{d-2m}.
\]
Lemma 2 identifies this with \(\mathcal B\eta^d\), proving \(L=\mathcal B\).

**Corollary 4, including Lemma 10.4 of 067 — PROVED** (lines 53–61).

The generating-function equations follow from the two recurrences. Since \(S(0)=1\), the quotient \(Z=Y/S\) is well-defined formally. It satisfies
\[
(1-c\eta+c^2)Z(c)
=(1-c\zeta+tc^2)Z(tc).
\]
For \(n\ge2\), coefficient extraction gives
\[
Z_n=(\eta-t^{n-1}\zeta)Z_{n-1}
-(1-t^{n-1})^2Z_{n-2}.
\]
Together with \(Z_0=1\) and \(Z_1=\eta-\zeta\), this identifies \(Z_n=Q_n\).

Corollary 3 gives \(\mathcal BZ(c)=1\). Because \(\mathcal B\) is \(F[\zeta]\)-linear,
\[
\mathcal BY(c)=\mathcal B(S(c)Z(c))=S(c).
\]
Comparing coefficients proves
\[
\mathcal BH_n(\eta)=h_n(\zeta).
\]

This argument uses no kernel equation. The subsequent route through Theorem 9.4 and Section 10.3 of 067 is therefore valid.

**Proposition 5 — PROVED** (lines 65–71).

Without places, the first \(D\) tokens are minus, so
\[
k_D=D.
\]
The first added plus place gives
\[
k_{D+1}\in[0,D]
\]
freely. This correctly supplies the unrestricted relation between the initial increasing block and the first suffix letter.

The remaining places alternate minus and plus, producing the required alternating suffix through the same rank inequalities as before. Minus-place excesses count \(\nu(x)\), including contributions from the initial \(D\) letters.

The accumulated rank change is
\[
k=D+m+J_--J_+.
\]
Therefore
\[
u^mp^{k+J_+}q^{J_-}
=u^mp^{D+m}t^{J_-}
=u^mp^{d-m}t^{\nu(x)}.
\]
The construction is invertible.

Finally, \(z^{d-2m}\) selects exactly \(2m\) places, and \(u^m\) then forces the alternating signs by the maximal-change argument above. Thus the coefficient statement follows directly.

**5. Dependence on NOTE41**

The stated dependence is correct and noncircular.

For both NOTE42 Proposition 3 and NOTE43 Proposition 5, the necessary ingredients are:

1. the prefix interpretation of \(U_p\) and its \(u\)-weight from NOTE41 Lemma 2(ii);
2. the single-place constraints and changes in \(k\) used in NOTE40 Lemma 3 and carried into NOTE41 Lemma 3.

Neither proposition needs NOTE41 Lemmas 4–6, the Banach-space construction, or the trace theorem.

NOTE42’s original general-\(d\) remark used the polynomial-basis comparison to identify the whole operator. NOTE43 Proposition 5 replaces that step with a direct configuration bijection. Its replacement claim at line 71 is correct.

Sections 1–3 of NOTE43 remain independent of NOTE41: they concern \(D_1,D_2\), permutations, paths, and their moment functional.

**6. Identification with known orthogonal polynomials**

The Al-Salam–Chihara identification is exact.

In the standard recurrence
\[
\mathscr Q_{n+1}(x)
=\bigl(2x-(a+b)t^n\bigr)\mathscr Q_n(x)
-(1-t^n)(1-abt^{n-1})\mathscr Q_{n-1}(x),
\]
set
\[
x=\eta/2,\qquad a+b=\zeta,\qquad ab=t.
\]
This gives precisely NOTE43’s recurrence. Both cited papers display this standard recurrence: [arXiv:0912.1279, Section 6](https://arxiv.org/pdf/0912.1279) and [arXiv:0810.3232, Section 2](https://arxiv.org/pdf/0810.3232).

If \(\mu_d(a,b\mid t)\) denotes the normalized standard moment, uniqueness of the moment functional gives
\[
\mathcal B\eta^d
=2^d\mu_d(a,b\mid t)
=\sum_m(1-t)^{2m}c_m(d)\zeta^{d-2m},
\qquad a+b=\zeta,\ ab=t.
\]
Thus these are specialized Al-Salam–Chihara moments. At \(\zeta=0\), the parameters can be taken as \(a=-b=i\sqrt t\), matching the \(q\)-secant specialization explicitly discussed in Section 6.2 of arXiv:0912.1279.

I did not identify the exact increasing-prefix permutation formulation or its signed-word interpretation in the inspected sources. No novelty conclusion follows from this limited search. The source checks concerned the three cited arXiv papers and Serre’s paper and were made on 2026-12-25 JST.

**7. Numerical verification**

**NUMERICAL.** I wrote two independent programs from the definitions, without importing the author’s implementations.

`independent_checks.py` verified:

- The direct finite-prefix definition of both \(U_r\) and \(W_r\) against the coupled recurrences, coefficientwise, for \(0\le n\le5\), enumerating all signs, all prefix lengths, and excesses \(0\le e_i\le n\).
- \(U_pP_n^+=p^nP_n^-\) symbolically for \(0\le n\le5\).
- The generic algebraic cancellation identities in Lemma 4.
- The \(D_1,D_2\) sum against the Motzkin sum for all **54 cases** \(0\le m\le5,\ 0\le D\le8\).
- The permutation sum for all **25 cases** \(D+2m\le8\).
- The rank-generated configuration maps against the direct prefix rule, their statistics, weights, and injectivity, for those same cases: **4,304 permutation/configuration instances**.
- Corollaries 3–4 through degree \(9\), and
  \[
  \mathcal B(Q_nQ_k)=
  \begin{cases}
  0,&k<n,\\
  \prod_{i=1}^n(1-t^i)^2,&k=n,
  \end{cases}
  \]
  for \(0\le k\le n\le4\).

`weighted_trace_check.py` independently compared the synchronous odd-integer update rule with the weighted operator trace:

- lengths \(2\le\ell\le7\);
- total excess \(J_++J_-\le4\);
- **33,280 admissible starting words**;
- **all 240 mixed labelled final words** of those lengths;
- coefficients distinguished by \(J_+,J_-\), and the number of lost pairs.

Every comparison agreed. The control replacing \(\theta_c^n\) by \(\theta_c^{n+1}\) failed for all 240 final words. The trace-height cutoff was exhaustive in this range: at most \(\ell\) downward steps are possible, so a sign-change factor excludes every initial height greater than \(4+\ell\).

I also reran the supplied NOTE41, NOTE42, and NOTE43 programs. All **six generated logs were byte-for-byte identical** to their frozen counterparts.

These finite computations support the combinatorial and algebraic identities; they do not replace the proof of complete continuity or the spectral argument.

The environment refused the requested `nice` priority adjustment, but the commands continued and all computations completed successfully. No Lean execution was needed.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about four working notes in English, from which [AMR-2026-071](../papers/signed-cyclic-words-trace-proof/paper.md) is made: the second version of NOTE40 (see [ANS-651](ANS-651-codex-note40.md)), NOTE41, NOTE42 and NOTE43. The notes are not included, and the line numbers refer to them. "067" is [AMR-2026-067](../papers/signed-cyclic-words/paper.md), version 2. Lemmas 1 to 6 of NOTE41 are Lemmas 2.1, 3.1, 4.1, 4.2, 5.1 and 5.2 of the paper. Lemmas 1 and 2 of NOTE43 are Lemmas 7.2 and 7.3, Corollary 3 is the statement on the map B in Section 7.4, Corollary 4 is Lemma 7.4, and Proposition 5 is Theorem C. Lemmas 1 and 2 and Proposition 3 of NOTE42 are their cases b = 0. Lemma 5.2, Lemma 7.4 and the case b = 0 of Lemma 7.3 are presented as known results in the paper. The heading mentioned in part 2 of the report is changed. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `aadbfccebb6ae2f035f0b7a3bf1e826d7f443e894fbf51db0a8fbd60fdeac873`.
