**ANS-651 — Review of NOTE40**

**Overall verdict: PROVED for the main trace identity at \(u=1\).** Lemmas 1–6 and the analytic comparison in Section 6 support the theorem. The proof avoids the explicit sum, the reduction of Section 8 of 067, \(D_1,D_2\), and \(c_m(d)\).

Two qualifications concern the exposition: the “eigenvectors” terminology needs correction, and the nonexistence argument in line 144 needs a precise formulation and a short repair. Neither affects the trace formula.

All line references below refer to the frozen `NOTE40.md`, unless explicitly identified as references to `paper.md`.

| Requested item | Verdict | Finding |
|---|---|---|
| 1. Stack trace, Lemma 1 | **PROVED** | Periodic stack trajectories correspond bijectively to admissible starting words, with the correct weights. |
| 2. Oldest good place, Lemma 2 | **PROVED** | The cut separates the prefix from the suffix. The triangular diagonal is \(c_{nn}(r)=r^n\). |
| 3. Recurrence and functional equation, Lemmas 3–4 | **PROVED** | The repaired minus-sign case is correct, including its strict inequality. Both formal expansions are valid. |
| 4. Inverse and Hermite formulas, Lemmas 5–6 | **PROVED** | The displayed identities hold. “Eigenvectors of \(V\)” is false literally for generic \(p\ne q\); these are two polynomial systems intertwined diagonally. |
| 5. Analytic trace comparison, Section 6 | **PROVED** | The required complete continuity and trace conditions hold. The spectral projections in (d) should explicitly be taken on the quotient and on \(O\). |
| 6. Agreement with 067 v2, Theorem 10.1 | **PROVED** | Grouping transitions by runs gives exactly its \(u=1\) specialization, for every mixed labelled final word. |
| 7. Checks, controls, and nonexistence claim | **NUMERICAL checks reproduced; local GAP repaired** | The tests do not prove the analytic argument or the weighted extension. The normalized reverse-intertwiner obstruction is proved below without exchanging an infinite sum with an arbitrary linear map. |

**1. Lemma 1: the stack trace — PROVED.**

The bottom-sign observation in lines 13–17 is correct. On meeting an opposite unit, a token takes that unit’s sign. Consequently it exits every nonempty stack with its bottom sign. A token removes exactly one unit from every run after the top run, and either zero or one from the top run.

The reordering in line 27 respects the two dependencies of each meeting: the preceding token at that place and the preceding place visited by that token. For an admissible starting word, Lemma 2.1 of 067 supplies a uniform finite time after which excess has disappeared. Thus only finitely many earlier places contribute to each stack cut; the infinite periodic description causes no additional boundary choice.

Conversely, in a periodic stack trajectory with mixed periodic outputs, repeated changes of output sign exhaust every inherited bottom run. Every unit in a stack therefore has finite lifetime. By periodicity, every such unit also originated at a place in the periodic starting word. This excludes both an unaccounted reservoir at the bottom and multiple periodic stack trajectories for the same starting data.

The conservation assertion can be written explicitly. A conversion using a unit of sign \(s\) changes a token’s sign by \(2s\). Since all units are used, summing over a period gives
\[
\sum_{i=1}^{\ell}w_i
=\sum_{i=1}^{\ell}s_i+2(J_+-J_-)
=\sigma.
\]
The mixed output word therefore implies \(|\sigma|<\ell\).

The trace counts labelled starting words. It introduces neither a division by \(\ell\) nor a quotient by rotation. Its formal coefficients are finite: for fixed \(J_+,J_-\), there are finitely many starting words, and each has at most one periodic stack trajectory.

**2. Lemma 2: the oldest good place — PROVED.**

For part (ii), lines 35–39 contain the necessary separation argument.

If the stack before token \(n+1\) is nonempty, its bottom unit must be minus. Let \(i\) be the place supplying that unit. Since the unit has survived until this point, it was present whenever a later token passed the substack of places at least \(i\). The bottom-sign property makes all those exits minus, so \(i\) is good. If the stack is empty, token \(n+1\) starts minus, making place \(n+1\) good.

Now choose the smallest good place \(i\). If any older units remained before the last token, the bottom one would also have sign minus and would supply a smaller good place. Hence the older stack is empty.

Every token from \(i\) onward enters the older prefix as minus. The prefix constraints therefore depend only on that prefix. The suffix contributes exactly
\[
M_-^{\,n+1-i}Z_-.
\]
This establishes the factorization; choosing the *smallest* good place is essential.

For part (i), each change of output sign exhausts a bottom run. With at least \(r(v)\) changes, all inherited units have disappeared before the last change. Applying the same cut there leaves a finite combination of
\[
M_c^{\,n-i}Z_c.
\]
The prefix coefficients are finite sums because every unit placed in the discarded prefix must be consumed by finitely many tokens.

Finally, in Lemma 3’s notation, the diagonal case \(j=n\) has \(M=0\). All first \(n\) token signs entering place \(0\) are minus, giving
\[
c_{nn}(r)=r^n.
\]
Every nonempty prefix has \(j<n\). Thus \(T_r\) is triangular, and \(T_p\) has diagonal \(p^n\); exchanging signs gives \(q^n\).

**3. Lemmas 3–4 — PROVED.**

The delicate case in line 47 is correct.

After removing place \(1\), let \(k'\) count the minus exits among tokens \(2,\dots,n\).

For \(s_1=+\), the last incoming sign must already be minus, and the allowed excess is
\[
0\le e_1\le k'.
\]
Its contribution is
\[
\sum_{e=0}^{k'}p^e r^{k'-e}
=\frac{p^{k'+1}-r^{k'+1}}{p-r}.
\]

For \(s_1=-\), suppose the last incoming sign were plus and were converted there. Since the place converts the first incoming plus signs, every earlier incoming plus would also have been converted. Place \(1\) would then be good, which is excluded. Thus the last incoming sign is already minus.

There are \(n-1-k'\) incoming plus signs before it. To avoid being good, place \(1\) must leave at least one unconverted:
\[
0\le e_1<n-1-k'.
\]
The contribution is therefore
\[
\sum_{e=0}^{n-2-k'}q^e r^{1+k'+e}
=\frac{r\bigl(r^{k'}-(rq)^{n-1}q^{-k'}\bigr)}{1-rq}.
\]
When \(n-1-k'=0\), this is the empty sum. In particular, replacing the strict inequality by a weak one would be wrong.

These contributions, together with the empty-prefix term \(r^nz^n\), give equation (1). Its apparent denominators cancel polynomially before specializing \(r=p\) or \(r=1/q\).

For Lemma 4, the substitutions in lines 65–75 give
\[
z_r=w(\sigma),\qquad z_r/r=\omega(\sigma),\qquad
\omega(\sigma)(1-rq)=1-\sigma.
\]
The resulting equation is
\[
pR(\sigma)
=\frac1{\omega(\sigma)-z}
+\frac{G(\omega(\sigma))}{\sigma},
\]
where explicitly
\[
G(\omega)
=\sum_{n\ge0}
\bigl(q^nT_{1/q}z^n-z^n\bigr)\omega^{-n-1}.
\]
The \(n=0\) coefficient vanishes. The substitutions are valid coefficientwise at both ends: \(r\to p\) at infinity and \(r\to1/q\) at zero, while \(w^{-1}\) and \(\omega^{-1}\) vanish in both expansions. No analytic convergence assumption is needed here.

**4. Lemmas 5–6 — PROVED, with a terminology correction.**

In lines 81–85, the numerator defining \(Vh\) is anti-invariant under
\[
\sigma\longmapsto\bar\sigma=\frac1{p\sigma}.
\]
Its quotient by \(\sigma-\bar\sigma\) is an invariant Laurent polynomial. The invariant Laurent-polynomial ring is generated by \(p\sigma+\sigma^{-1}\), so the quotient is a polynomial in \(w\), of degree at most \(\deg h\).

The coefficient transformations in lines 89–95 are correct. For
\[
f(\omega)=\frac{h(\omega)}{\omega-z},
\]
the involution \(\sigma\mapsto q/\sigma\) gives
\[
[\sigma^{-1}]_0f=q[\sigma^1]_\infty f.
\]
Together with
\[
\omega'(\sigma)
=-\frac{1-q\sigma^{-2}}{1-t},
\]
this yields
\[
\bigl([\sigma^{-1}]_\infty-[\sigma^{-1}]_0\bigr)f
=-(1-t)h(z).
\]
The \(G\)-term cancels because its relevant constant coefficients agree in the two expansions. Hence \(T_pVh=h\). Restricting to each finite-dimensional polynomial space proves mutual invertibility.

The generating-function calculation in lines 105–107 also gives exactly
\[
VE^-(a)=E^+(a/p),
\]
and therefore
\[
VP_n^-=p^{-n}P_n^+,\qquad
T_pP_n^+=p^nP_n^-.
\]
Equation (4) follows.

The phrase “\(q\)-Hermite polynomials are eigenvectors” in line 141 should be replaced by “the two \(q\)-Hermite polynomial systems diagonalize the sign-change map between them.” They are generally not eigenvectors of \(V\) on one fixed polynomial space. Already
\[
P_1^\pm=(1-t)z-1-\theta_\pm
\]
gives
\[
VP_1^- -p^{-1}P_1^-=\frac{q-p}{p},
\]
which is nonzero for generic \(p\ne q\). The displayed statement of Lemma 6 is correct.

**5. Section 6: topology, complete continuity, and traces — PROVED.**

Here “compact” must mean **completely continuous**, namely an operator-norm limit of continuous finite-rank operators. This is Serre’s definition. His framework allows complete non-Archimedean fields such as the present Laurent-series field; the trace and spectral decomposition used here do not require local compactness. See §§1, 3, 5 and 7 of [Serre’s cited paper](https://www.numdam.org/item/PMIHES_1962__12__69_0.pdf).

The comparison is not merely invariance of trace under a change of basis: the stack vectors and the \(e_n\) are not asserted to be two bases of the same Banach space. The intertwiner and the eventual-capture argument are needed.

**The Banach spaces and bounded maps.** Take the \(\delta\)-adic absolute value, trivial on \(\mathbb Q(x,y)\). Then
\[
|p|=|q|=|\delta|^2,\qquad \tau=|\delta|^{-1}.
\]
The substitution is injective because the coefficient of \(\delta^{2d}\) is the homogeneous polynomial
\[
\sum_{i+j=d}a_{ij}x^iy^j.
\]

For each stack \(v\), put \(b_v=\delta^{|v|}v\). These vectors form an orthonormal basis of \(E\), identifying it isometrically with a \(c_0\)-space.

A transition removing \(d\) units and pushing \(e\) units has weighted norm ratio
\[
|\theta_s|^e\tau^{e-d}=\tau^{-e-d}.
\]
Its infinite push sum converges, and \(\|M_c\|\le1\). The recurrence defining \(P_n^c\) consequently gives
\[
\|\Lambda_c(e_n)\|\le1.
\]
Thus \(\Lambda_c:O\to E\) extends continuously.

On \(O\), the operators \(A,B,X_{c\to c}\) are bounded. The diagonal operator \(T_c\) is completely continuous because its diagonal tends to zero. Since the cyclic word is mixed, \(X_w\) contains such a factor and is completely continuous. No bounded inverse of \(T_c\) on \(O\) is required.

**Part (a): injectivity.** The kernel of \(\Lambda_c\) is closed and invariant under
\[
T_{-c}T_c=\operatorname{diag}(t^n).
\]
For a nonzero kernel vector, let \(n\) be its first nonzero coordinate. Normalized iteration of this diagonal operator converges to a nonzero multiple of \(e_n\). Hence the kernel would contain \(e_n\).

The contradiction excluding \(\Lambda_c(e_n)=0\) is correct. At the least such \(n\ge1\), the two recurrences and the cross-intertwining relation give
\[
p^n(1-t^n)(1-t)\Lambda_-(e_{n-1})=0.
\]
All scalar factors are nonzero in \(K\), contradicting minimality.

**Part (b): the dead subspace.** Positivity implies that every stack occurring in the image of a dead stack is dead. Thus \(\bar D\) is a closed coordinate subspace invariant under \(M_w\).

A dead stack has zero diagonal entry: a nonzero diagonal transition could be repeated, contradicting eventual annihilation.

The estimate in line 119 is sufficient. In \(k\) periods there are at least \(2k-1\) output changes. If a surviving dead stack had fewer than \(k\) runs, Lemma 2(i) would put its image in a nonzero positive combination of \(M_c^jZ_c\), which can survive every subsequent prescribed output sequence. This is impossible.

Along a branch surviving \(k\) periods, the stack after \(j\) periods therefore has at least \(k-j\) runs. The first token of the next period removes at least \(k-j-1\) units. Summing gives
\[
\bigl\|(M_w|_{\bar D})^k\bigr\|
\le\tau^{-k(k-1)/2}.
\]
In particular, for every \(\lambda\ne0\),
\[
(\lambda-M_w|_{\bar D})^{-1}
=\sum_{k\ge0}\lambda^{-k-1}(M_w|_{\bar D})^k
\]
converges. This proves the claimed absence of nonzero generalized eigenvalues on \(\bar D\).

**Part (c): complete continuity on the quotient.** Write
\[
Q=E/\bar D,\qquad U=\overline{M_w}.
\]
Since \(\bar D\) is a coordinate subspace, \(Q\) is the \(c_0\)-space on the nondead stacks, using their normalized classes.

For a nondead stack, its \(i\)-th initial run from below must disappear by the \(i\)-th output change, hence within \(i\ell\) tokens. At most one unit of that initial run is removed by each token. Therefore its length is at most \(i\ell\). There are consequently only finitely many nondead stacks with at most \(R\) runs.

Let \(P_R\) project onto those finitely many coordinates. The first-token removal estimate gives
\[
\|U-UP_R\|\le\tau^{-R}.
\]
Each \(UP_R\) has finite rank, proving complete continuity.

The quotient trace is the sum of its diagonal entries. Those entries are the original stack diagonal entries, while the omitted dead entries vanish. Thus
\[
\operatorname{tr}_Q U
=\sum_v\langle v|M_w|v\rangle.
\]
The diagonal sum converges. Complete continuity also provides the Fredholm determinant and the finite-dimensional generalized eigenspaces. Its nonzero eigenvalues, with algebraic multiplicity, give the spectral trace.

**Part (d): equality of multiplicities.** This paragraph should explicitly distinguish the quotient projection from spectral projections. Let
\[
q_E:E\to Q,\qquad L=q_E\Lambda_c,\qquad c=w_\ell.
\]
Then \(UL=LX_w\).

For \(\lambda\ne0\), let \(O_\lambda,Q_\lambda\) be the generalized eigenspaces of \(X_w,U\). Their continuous spectral projections satisfy
\[
\Pi_Q L=L\Pi_O.
\]
Only these two completely continuous operators need spectral projections; none on the full stack space is required.

The map \(L:O_\lambda\to Q_\lambda\) is injective. Indeed, \(\Lambda_c\) is injective, and a vector in \(\Lambda_c(O_\lambda)\cap\bar D\) would be a nonzero generalized eigenvector on the dead subspace.

For surjectivity, fix a stack \(v\). Enough repetitions of the mixed word provide the changes required by Lemma 2(i), so for some \(k\),
\[
M_w^kv=\Lambda_c z
\]
with \(z\) finitely supported. Hence
\[
U^k\Pi_Qq_Ev=L\Pi_Oz.
\]
Both \(U\) on \(Q_\lambda\) and its restriction to \(L(O_\lambda)\) are invertible. It follows that
\[
\Pi_Qq_Ev\in L(O_\lambda).
\]
The stack classes span a dense subspace of \(Q\), while \(L(O_\lambda)\) is finite-dimensional and closed. Therefore \(L(O_\lambda)=Q_\lambda\).

The nonzero spectral multiplicities agree, proving
\[
\operatorname{tr}_Q U=\operatorname{tr}_O X_w.
\]
Combined with Lemma 1, this establishes the theorem. These arguments supply the topology and trace conditions left compressed in lines 115–123.

**6. Final assembly and parameter scope — PROVED.**

Put
\[
S_k=\frac{1+\theta_k+A+\theta_kB}{1-t}.
\]
For a run of length \(\kappa_k\), the tokenwise product contains \(\kappa_k-1\) factors \(S_k\), followed by the sign-change factor \(T_k\). Choosing a cut at a run boundary and using cyclicity of the trace gives
\[
\Gamma(w)=
\frac1{(1-t)^{\ell-2\rho}}
\operatorname{tr}\!\left(
T_{2\rho}(1+\theta_{2\rho}+A+\theta_{2\rho}B)^{\kappa_{2\rho}-1}
\cdots
T_1(1+\theta_1+A+\theta_1B)^{\kappa_1-1}
\right).
\]
This is exactly `paper.md`, lines 492–504, with \(u=1\).

The scope agrees: every \(\ell\ge2\), every mixed labelled final word, and the generating function over every admissible excess pair. The identity is in \(\mathbb Z[[p,q]]\). Although the intermediate polynomial argument uses \(p^{-1}\) and \(q^{-1}\), the injective generic substitution proves the formal identity without imposing nonzero numerical specializations on the final statement.

No proof for general \(u\), or for separate lost-pair counts, follows from NOTE40.

**7. Computations, controls, and the reverse-map obstruction.**

**NUMERICAL.** I reran `run_all.sh`. All five generated logs were byte-for-byte identical to the frozen logs. This reproduces the stated finite tests and the rejection of the altered controls.

I also wrote `independent_checks.py` from the token and synchronous-update definitions, without importing the author’s programs. It verified:

- Lemma 3’s prefix definition against the recurrence, coefficientwise in \(p,q,r,z\), for \(0\le n\le4\), including \(c_{nn}(r)=r^n\).
- Agreement of synchronous final words with stabilized stack outputs for **8,584 admissible starting words**, with \(2\le\ell\le6\) and total excess at most \(4\).
- Agreement of the trace coefficients through total degree \(4\) for **all 114 mixed labelled final words** of those lengths.
- Rejection of the control replacing every sign-change diagonal \(\theta_c^n\) by \(\theta_c^{n+1}\).

The trace-height cutoff was exhaustive for that degree range: a path can descend at most \(\ell\) levels, so a change factor excludes every initial height greater than \(4+\ell\).

These tests support the finite identities. They do not establish Section 6, exhaust all periodic stacks computationally, or prove the weighted extension. The rank tests in `steps2.py` concern truncated coordinates; the below-threshold examples do not contradict Lemma 2’s sufficient hypothesis.

**Line 144: GAP in the abbreviated justification; the qualified statement is repairable and true.** Ordinary algebraic linearity alone does not justify applying a map termwise to an infinite sum. Also, “with the relations (4)” should explicitly mean reverse intertwining.

Here is a proof avoiding that issue. Suppose maps \(R_c\) on the completed stack space satisfy
\[
R_cM_c=X_{c\to c}R_c,\qquad
R_{-c}M_{-c}=T_cR_c,
\qquad R_c\emptyset=e_0.
\]
Let
\[
H=Z_- -\emptyset.
\]
Every stack in \(H\) is nonempty and entirely minus, so \(M_+H=0\). Therefore
\[
T_-R_-H=R_+M_+H=0.
\]
Injectivity of \(T_-\) gives \(R_-H=0\), hence \(R_-Z_-=e_0\). But the same-sign relation gives
\[
R_-Z_-=R_-M_-\emptyset=X_{-\to-}e_0.
\]
This would force
\[
(1+q+A+qB)e_0=(1-t)e_0,
\]
which is impossible because the left side has \(e_1\)-coefficient \(1\).

Thus the normalized reverse intertwiner does not exist. This obstruction does not rule out every conceivable combinatorial interpretation, weaker map, or alternative state space.

No novelty claim is made. The external source check concerned Serre’s cited analytic framework; I did not conduct a general prior-art search for the stack model or the difference operator.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in English, NOTE40, from which Sections 2 to 6 of [AMR-2026-071](../papers/signed-cyclic-words-trace-proof/paper.md) are made, there for all u. The note has only u = 1. It is not included, and the line numbers refer to it. "067" is [AMR-2026-067](../papers/signed-cyclic-words/paper.md), version 2. Lemma 1 of NOTE40 is Lemma 2.1 of the paper for u = 1, Lemma 2 is Lemma 3.1, Lemma 3 is Lemma 4.1, Lemma 4 is Lemma 4.2, Lemma 5 is Lemma 5.1, Lemma 6 is Lemma 5.2, and Section 6 is Section 6. The word "eigenvectors" and the spaces of the projections in Section 6 are corrected, which was confirmed in [ANS-657](ANS-657-codex-signed-words-5.md). The remark in line 144 is not in the paper. The tests of the programs `strace.py`, `trec.py`, `steps.py`, `steps2.py` and `vac.py` are now, for all u where u occurs, in `check_stacks.py`, `check_recursion.py`, `check_inverse.py`, `check_cut.py` and `check_states.py`. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `96cb2fbd17a220a7bdd1119251d0557a33c597b9bcc9c49d4e543cf8e8e1e186`.
