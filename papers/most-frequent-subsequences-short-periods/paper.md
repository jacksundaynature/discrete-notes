# When is the most frequent subsequence of a periodic word itself periodic? Fang's Conjecture 5.5 for short periods

2026-12-24 (version 1)

> **Status.** AMR-2026-026. Sequel to AMR-2026-021 [0]. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed it in four reports: [ANS-438](../../reviews/ANS-438-codex-mu-weak55.md), [ANS-445](../../reviews/ANS-445-codex-mu-period7.md) and [ANS-448](../../reviews/ANS-448-codex-mu-multi.md) on the notes from which it was made, and [ANS-455](../../reviews/ANS-455-codex-mu-sequel-confirm.md) on the text, mainly Section 8.2, Lemma 4a and Corollary H. The last one found the mathematics correct and asked for editorial changes, which have been made; Section 12 lists all changes made after it. The results are computer-assisted. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 11 says what was searched.

| Result | Review by Codex |
|---|---|
| Theorem A (boundedly many periodic pieces) | [ANS-438](../../reviews/ANS-438-codex-mu-weak55.md): correct |
| Theorem B (one critical cycle: the conjecture holds) | [ANS-438](../../reviews/ANS-438-codex-mu-weak55.md): correct with the local limit argument that Codex supplied (Lemma 4) |
| Census: 455 classes of length at most 13 | [ANS-438](../../reviews/ANS-438-codex-mu-weak55.md): all certified by Codex's corrected checker, not by Claude's original one |
| $`\mu_3\le1.3730`$, $`\mu_4\le1.2915`$ | [ANS-438](../../reviews/ANS-438-codex-mu-weak55.md): correct, independent integer check |
| Theorem D (several critical cycles) | [ANS-448](../../reviews/ANS-448-codex-mu-multi.md): correct; Codex supplied the insertion estimate for several cycles (Lemma 4a) |
| Proposition G (the period-12 word) | [ANS-448](../../reviews/ANS-448-codex-mu-multi.md): correct, independent exact verification |
| Theorem E (the period-7 word) | [ANS-445](../../reviews/ANS-445-codex-mu-period7.md): correct, independent exact recomputation |
| Lengths 14 and 15 (Section 8.2) | [ANS-455](../../reviews/ANS-455-codex-mu-sequel-confirm.md): class counts and the exceptional word of length 14 confirmed by separate programs; 129 of the 958 certificates checked again |
| Corollary H (summary for length at most 15) | [ANS-448](../../reviews/ANS-448-codex-mu-multi.md) for length at most 13, [ANS-455](../../reviews/ANS-455-codex-mu-sequel-confirm.md) for length at most 15: correct |

## Abstract

Let $`M(w)`$ be the largest number of occurrences of a single word in $`w`$ as a scattered subsequence. Fang conjectured that for every $`w`$ there is a fixed $`v`$ such that for all large $`m`$ some most frequent
subsequence of $`w^m`$ is $`u\,v^r\,u'`$ with $`|u|,|u'|\le|v|`$. In [0] this was refuted by a word of period 16. Here we ask when it holds. If a word has a finite certificate at its critical point, every most frequent subsequence of $`w^m`$ is a
concatenation of boundedly many periodic pieces (Theorem A). If the certificate has a single cycle, the conjecture holds for $`w`$ (Theorem B). With several cycles, the answer is decided by explicit constants, except in case of ties (Theorem D). We apply this to all binary words of
length at most 15. Up to cyclic shift, reversal and exchange of letters there are 1416 primitive ones of length 2 to 15, and the conjecture fails for exactly one, $`0001011`$ (Theorem E). There it fails for a set of $`m`$ of positive density, for a reason that is visible only in the
term of relative order $`1/m`$. We also record the bounds $`\mu_3\le1.3730`$ and $`\mu_4\le1.2915`$ for the growth constants of [1].

## 1. Notation

$`\mathop{\mathrm{occ}}\nolimits(u,W)`$ is the number of occurrences of $`u`$ in $`W`$ as a subsequence. Fix $`w=w_1\cdots w_p`$. As in [0], for $`0<t<1`$ let

```math
\widetilde A_a(t)[r,s]=\mathbf 1[w_r=a]\,\frac{t^{\mathbf 1[r\le s]}}{1-t},\qquad \widetilde A_u=\widetilde A_{u_L}\cdots\widetilde A_{u_1},\qquad
\sum_{m\ge0}\mathop{\mathrm{occ}}\nolimits(u,w^m)t^m=\frac{\mathbf 1^{\mathsf T}\widetilde A_u(t)e_p}{1-t}.\qquad\text{(1)}
```

With $`t=x^p`$ these are conjugate, by $`\mathop{\mathrm{diag}}\nolimits(x,\dots,x^p)`$, to the matrices with entries $`\mathbf 1[w_r=a]x^{d(r,s)}/(1-x^p)`$ of [0]. Let $`\tau`$ be the critical point: the largest $`t`$ at which the joint spectral radius is at most $`1`$. By [0],
$`M(w^m)^{1/m}\to1/\tau`$. Matrices without argument are taken at $`\tau`$.

**Certificate (P).** It consists of primitive words $`v_1,\dots,v_h`$, no two of them cyclic shifts of each other, a finite set of *labelled states*, each carrying a nonnegative vector, and $`\theta<1`$. The states include, for each $`j`$, cycle states $`(j,i)`$, $`i`$ mod $`|v_j|`$, with nonzero vectors $`y_{j,i}`$ such that
$`\widetilde A_a\,y_{j,i}=y_{j,i+1}`$ for $`a=v_j[i]`$. These are the *cycle steps*. For every other pair of a state with vector $`z`$ and a letter $`a`$ there are $`\mu\ge0`$ with $`\widetilde A_az\le\sum\mu_cz_c`$ and $`\sum\mu_c\le\theta`$. This is required separately for each label, even if two labels carry the same vector. The sum of all vectors is strictly positive.

(The explicit labelling was requested by Codex's review. In all applications below the cycle vectors are in fact distinct.) A dual certificate, with row vectors and words read backwards, serves equally well.

## 2. Boundedly many periodic pieces

Let $`\kappa(u)`$ be the least number of steps that are not cycle steps on a path that reads $`u`$, starting at any state. If $`\kappa(u)=K`$, then $`u`$ is a concatenation of at most $`K+1`$ factors of the words $`v_j^\infty`$ and $`K`$ single letters.

**Lemma 1.** $`\widetilde A_ue_p\le C\theta^{\kappa(u)}\sum_cz_c`$. *Proof.* Induction on $`|u|`$: a cycle step preserves the total coefficient, any other step multiplies it by at most $`\theta`$. $`\square`$

**Lemma 2.** $`\mathop{\mathrm{occ}}\nolimits(u,w^m)\le C\,\tau^{-m}\,\theta^{\kappa(u)}|u|^{-1/2}`$ for all $`m`$ and all nonempty $`u`$.

*Proof.* Let $`L=|u|`$ and let $`q_1<\dots<q_L`$ be the positions of an occurrence, $`q_0=0`$. Then $`q_i-q_{i-1}=d_i+pg_i`$ with $`1\le d_i\le p`$ determined by the residues and $`g_i\ge0`$ arbitrary. For a fixed residue sequence with $`D=\sum d_i`$, the occurrences ending at $`n'`$ contribute, with $`x^p=\tau`$,
$`x^{n'}\binom{k+L-1}{L-1}=x^D(1-\tau)^{-L}\Pr(G_1+\dots+G_L=k)`$, where $`k=(n'-D)/p`$ and the $`G_i`$ are independent geometric variables, $`\Pr(G_i=g)=(1-\tau)\tau^g`$. The probability is at most $`CL^{-1/2}`$. The sum over residue sequences is bounded by Lemma 1, and the sum over $`n'\le pm`$ is geometric. $`\square`$

**Lemma 3.** $`M(w^m)\ge c\,\tau^{-m}m^{-1/2}`$ for large $`m`$. *Proof.* Take $`u=v_1^r`$ in the preceding decomposition. The restriction of $`\widetilde A_{v_1}`$ to the positions of its last letter is a positive matrix, so the total weight stays bounded below, and $`D`$ has mean linear in $`r`$ up to $`O(1)`$ and variance $`O(r)`$. Choose $`r`$ so that the mean end position is $`pm+O(1)`$. With
probability at least $`1/2`$ the required $`k`$ is within $`O(\sqrt r)`$ of the mean of $`\sum G_i`$, where the probability is at least $`cr^{-1/2}`$. $`\square`$

**Theorem A.** *Suppose $`w`$ has a certificate (P). For every $`\eta>0`$ there is $`K`$ such that, for all $`m`$, $`\mathop{\mathrm{occ}}\nolimits(u,w^m)\ge\eta M(w^m)`$ implies $`\kappa(u)\le K`$. In particular the most frequent subsequences of $`w^m`$ are concatenations of at most $`K+1`$ factors of the words $`v_j^\infty`$ and $`K`$ letters.*

*Proof.* By Lemma 3 the count is exponentially large, and it is at most $`\binom{pm}{|u|}`$, so $`|u|\ge c_0m`$. Lemmas 2 and 3 then bound $`\theta^{\kappa(u)}`$ from below. $`\square`$

The word $`0010110110110100`$ of [0] satisfies the hypothesis: Codex converted its dual certificate into a certificate (P) with at most 63 vectors and two cycles.

## 3. The local limit

For each $`j`$ let $`\lambda_j(t)`$ be the Perron root of $`\widetilde A_{v_j}(t)`$ near $`\tau`$, with $`\lambda_j(\tau)=1`$, and let $`\nu_j>0`$ and $`\sigma_j^2`$ be the first two derivatives of $`\log\lambda_j(\tau e^s)`$ at $`s=0`$. Let $`y_j,\ell_j`$ be right and left eigenvectors with $`\ell_jy_j=1`$. Put

```math
\alpha_j(u)=\ell_j\widetilde A_ue_p,\qquad\beta_j(u)=\frac{\mathbf 1^{\mathsf T}\widetilde A_uy_j}{1-\tau},\qquad g_{ij}(u)=\ell_j\widetilde A_uy_i .
```

**Lemma 4** (uniform argument by Codex; the version for several cycles was checked in its second review). Fix $`u_0,\dots,u_k`$ and cycles $`j_1,\dots,j_k`$, and let $`U=u_0v_{j_1}^{r_1}u_1\cdots v_{j_k}^{r_k}u_k`$ with all $`r_i\to\infty`$, $`R=\sum r_i`$. Then, uniformly over integers $`m`$,

```math
\tau^m\mathop{\mathrm{occ}}\nolimits(U,w^m)=\frac{a_0}{\sqrt{2\pi\Sigma}}\exp\Bigl(-\frac{(m-N)^2}{2\Sigma}\Bigr)+o(R^{-1/2}),\qquad N=\sum r_i\nu_{j_i},\quad\Sigma=\sum r_i\sigma_{j_i}^2,\qquad\text{(2)}
```

```math
a_0=\alpha_{j_1}(u_0)\,g_{j_1j_2}(u_1)\cdots g_{j_{k-1}j_k}(u_{k-1})\,\beta_{j_k}(u_k).
```

If $`|m-N|/\sqrt m\to\infty`$, then $`\sqrt m\,\tau^m\mathop{\mathrm{occ}}\nolimits(U,w^m)\to0`$.

*Proof.* Write $`\widetilde A_{v_j}(t)=H_j(t)(1-t)^{-|v_j|}`$ with a polynomial matrix $`H_j`$ with nonnegative coefficients. By Hölder's inequality $`\log\rho(H_j(\tau e^s))`$ is convex, so $`\nu_j>0`$ and $`\sigma_j^2\ge|v_j|\tau/(1-\tau)^2>0`$. On the circle $`t=\tau e^{i\varphi}`$, entrywise $`|\widetilde A_a(t)|=\frac{1-\tau}{|1-t|}\widetilde A_a(\tau)`$.
Applied to the whole word $`U`$, this bounds the integrand of the coefficient integral of (1) by a Gaussian in $`z=\varphi\sqrt R`$ near $`0`$ and makes it exponentially small elsewhere. For fixed $`z`$ the analytic Perron projections give the limit: each block contributes $`\lambda_{j_i}(t)^{r_i}=\exp(i\nu_{j_i}r_i\varphi-\sigma_{j_i}^2r_i\varphi^2/2+O(r_i|\varphi|^3))`$, the other eigenvalues contribute an error that tends to $`0`$ because $`r_i\to\infty`$,
and no lower bound on $`r_i/R`$ is needed. After removal of the phase $`e^{iN\varphi}`$ the integrands converge in $`L^1`$, and the remaining factor has modulus $`1`$ for every $`m`$. This gives (2). If $`R\asymp m`$, the last statement follows from (2). If $`R=o(m)`$, evaluate (1) at a fixed $`t_+>\tau`$ close to $`\tau`$: the count is at most $`Ct_+^{-m}\prod\lambda_{j_i}(t_+)^{r_i}`$, exponentially smaller than $`\tau^{-m}`$. If $`R/m\to\infty`$ there are no occurrences. $`\square`$

## 4. One critical cycle

**Theorem B.** *Suppose $`w`$ has a certificate (P) with a single cycle $`v`$. Then there is $`B`$ such that for all large $`m`$ every most frequent subsequence of $`w^m`$ is $`u\,v^r\,u'`$ with $`|u|,|u'|\le B`$. In particular Conjecture 5.5 of [1] holds for $`w`$, in its original form.*

*Proof.* *Step 1: $`g(u)=\ell\widetilde A_uy\le\theta`$ whenever $`u`$ is not a power of $`v`$.* As $`v`$ is primitive, $`vuv`$ is not a factor of $`v^\infty`$. So $`(v^{2R}u)^j`$ contains $`j-1`$ disjoint factors $`v^Ruv^R`$, each costing a step that is not a cycle step. With $`P=\widetilde A_v`$ this gives $`\rho(\widetilde A_uP^{2R})\le\theta`$, and $`P^{2R}\to y\ell`$.

*Step 2.* If the claim fails, there are $`m_i\to\infty`$ and most frequent $`U_i`$ not of the form with bounds $`i`$. By Theorem A, after passing to a subsequence, $`U_i=u_0v^{r_1}u_1\cdots v^{r_k}u_k`$ with fixed $`u_0,\dots,u_k`$, all $`r\to\infty`$, and no interior $`u_t`$ a power of $`v`$. By assumption $`k\ge2`$. By Lemmas 3 and 4, $`|m_i-N|=O(\sqrt{m_i})`$. Deleting the interior $`u_t`$ multiplies the count by
$`1/\prod g(u_t)+o(1)\ge1/\theta+o(1)`$, a contradiction.

*Step 3.* For the original form let $`N_0\ge2B/|v|`$, replace $`v`$ by $`v^{N_0}`$, and distribute the remaining fewer than $`N_0`$ copies of $`v`$ evenly over the two ends. $`\square`$

## 5. Several critical cycles

**Lemma 4a** (Codex). *If $`w`$ has a certificate (P), then $`g_{jj}(u)=\ell_j\widetilde A_uy_j\le\theta`$ for every $`j`$ and every $`u`$ that is not a power of $`v_j`$.*

*Proof.* As $`v_j`$ is primitive, $`v_juv_j`$ is not a factor of $`v_j^\infty`$. For $`i\ne j`$ the words $`v_i,v_j`$ are primitive and not cyclic shifts of each other, so by the theorem of Fine and Wilf $`v_j^R`$ is not a factor of $`v_i^\infty`$ if $`R`$ is large. Hence $`v_j^Ruv_j^R`$ is not a factor of any $`v_i^\infty`$, and reading it costs a step that is not a cycle step.
The word $`(v_j^{2R}u)^s`$ contains $`s-1`$ disjoint factors of this kind, so $`\rho(\widetilde A_u\widetilde A_{v_j}^{2R})\le\theta`$. Let $`R\to\infty`$. $`\square`$

**Theorem D.** *Suppose $`w`$ has a certificate (P) with cycles $`v_1,\dots,v_h`$. Let $`A_j=\sup_u\alpha_j(u)`$, $`B_j=\sup_u\beta_j(u)`$, $`G_{ij}=\sup_ug_{ij}(u)`$ for $`i\ne j`$, over all finite words $`u`$, and $`V_j=\sigma_j^2/\nu_j`$, $`C_j=A_jB_j/\sqrt{V_j}`$, $`C=\max C_j`$, $`J=\lbrace j:C_j=C\rbrace`$.*

1. $`\sqrt{2\pi m}\,\tau^mM(w^m)\to C`$.
2. *If $`J=\lbrace j\rbrace`$ and $`A_iG_{ij}<A_j`$, $`G_{ji}B_i<B_j`$ for all $`i\ne j`$, then for large $`m`$ every most frequent subsequence of $`w^m`$ is $`u\,v_j^r\,u'`$ with bounded $`u,u'`$, and Conjecture 5.5 holds for $`w`$.*
3. *If for every $`j\in J`$ at least one of $`A_j,B_j`$ is not attained by a finite word, then for all $`v`$ and $`B`$ and all large $`m`$ no most frequent subsequence of $`w^m`$ is $`u\,v^r\,u'`$ with $`|u|,|u'|\le B`$.*

*Proof.* The suprema are finite because all products are bounded. By Theorem A a sequence of most frequent words has a subsequence of the form in Lemma 4, powers of the same $`v_j`$ separated by a power of $`v_j`$ being merged. By (2), along it $`\sqrt{2\pi m}\,\tau^m\mathop{\mathrm{occ}}\nolimits\le a_0\sqrt{m/\Sigma}+o(1)`$ with $`N=m+O(\sqrt m)`$, and $`\Sigma=\sum r_i\nu_{j_i}V_{j_i}\ge V_jN`$, where $`j`$ is a cycle of the chain with least $`V_j`$.
The product of the factors of $`a_0`$ before that block is a limit of values $`\alpha_j(u)`$ at finite words, hence at most $`A_j`$, and the product after it is at most $`B_j`$. So the limit is at most $`C_j\le C`$. Words $`u\,v_j^r\,u'`$ with $`\alpha_j(u)\beta_j(u')`$ close to $`A_jB_j`$ show that $`C`$ is reached. This proves 1.

For 2, equality must hold throughout, so the cycle $`j`$ above lies in $`J`$. If the chain visited another cycle $`i`$ before it, the product before would be at most $`A_iG_{ij}<A_j`$; similarly after it. A return from $`v_j`$ to $`v_j`$ through a word that is not a power of $`v_j`$ costs a factor at most $`\theta`$ by Lemma 4a. So the chain has one block, and Step 3 applies.

For 3, let $`q`$ be the primitive root of $`v`$. If $`q`$ is a cyclic shift of $`v_j`$ with $`j\in J`$, the finitely many pairs $`(u,u')`$ have $`\alpha_j(u)\beta_j(u')<A_jB_j`$. If $`j\notin J`$, $`C_j<C`$. In all other cases every long power of $`q`$ costs steps that are not cycle steps, and the count is exponentially smaller. $`\square`$

The period-16 word of [0] is in case 3. If the maximum is reached in several ways by finite words, terms of lower order decide; the next section shows that this matters.

## 6. The word 0001011

**Theorem E** (computer-assisted). *Let $`w=0001011`$. There is a set $`\mathcal M`$ of positive lower density such that for all $`v`$ and $`B`$ and all large $`m\in\mathcal M`$ no most frequent subsequence of $`w^m`$ is $`u\,v^r\,u'`$ with $`|u|,|u'|\le B`$. In particular Conjecture 5.5 fails for $`w`$. The same holds for all words obtained from $`w`$ by cyclic shift, reversal and exchange of letters.*

Here $`v_0=001`$, and $`\tau`$ is the root in $`(0,1)`$ of the irreducible polynomial $`t^3+15t^2+21t-1`$. The matrix $`P=\widetilde A_{001}`$ has eigenvalues $`1`$, $`\lambda_2=12\tau^2/(1-\tau)^3=0.0293\ldots`$ and $`0`$. The special feature is that inserting $`01`$ costs nothing at leading order: $`\ell\widetilde A_{01}y=\ell y`$ exactly, because $`\ell\widetilde A_1\widetilde A_0`$ is the next vector on the left cycle. By Step 1 of Theorem B no certificate (P)
with the single cycle $`001`$ can exist.

### 6.1 Certificates with splitting steps

The following was verified by exact arithmetic in $`\mathbb Q(\tau)`$ (`period7/verify7.py`).

- **Left.** Let $`d_0=\ell`$, $`d_1=d_0\widetilde A_1`$, $`d_2=d_1\widetilde A_0`$, $`d_3=d_2\widetilde A_1`$, $`d_4=d_3\widetilde A_0`$, $`d_5=d_4\widetilde A_0`$, $`d_6=d_5\widetilde A_1`$, $`d_7=d_6\widetilde A_0`$. Then $`d_2\widetilde A_0=d_0`$ and $`d_7\widetilde A_0=(1-\lambda_2)d_0+\lambda_2d_5`$. The other seven products $`d_i\widetilde A_a`$ are at most combinations of the $`d_j`$ with coefficient sum below $`0.9975`$.
- **Right.** Let $`z_0=y`$, $`z_1=\widetilde A_0z_0`$, $`z_2=\widetilde A_0z_1`$, $`z_3=\widetilde A_1z_1`$, $`z_4=\widetilde A_0z_3`$, $`z_5=\widetilde A_0z_4`$, $`z_6=\widetilde A_1z_5`$, $`z_7=\widetilde A_0z_6`$, $`z_8=\widetilde A_0z_7`$. Then $`\widetilde A_1z_2=z_0`$ and $`\widetilde A_1z_8=(1-\lambda_2)z_0+\lambda_2z_6`$. With four further rational vectors, the other sixteen products have coefficient sum below $`0.9996`$.
- **Ends.** $`d_ie_7`$ is largest for $`i=0`$ only, and $`\mathbf 1^{\mathsf T}z`$ over the 13 vectors is largest for $`z_3`$ only.

Call the products given by equalities *free*. Following a word, the total coefficient ("mass") does not increase, and it drops as soon as positive mass meets a product that is not free.

**Lemma 5.** If $`q`$ is primitive and not a cyclic shift of $`001`$, then $`\rho(\widetilde A_q(\tau))<1`$. *Proof.* Read $`q^N`$ backwards from any $`d_i`$. If no mass is ever lost, the mass stays on the cycle $`d_0,d_1,d_2`$ or reaches $`d_5`$. From $`d_5`$ the free letters are forced to be $`1,0,0`$, after which there is mass on both $`d_0`$ and $`d_5`$, and $`d_5`$ forces $`1,0,0`$ again. In both cases the letters are eventually
$`(100)^\infty`$, so $`q`$ is a cyclic shift of $`001`$. Otherwise the mass from every $`d_i`$ is below a constant less than $`1`$ for some $`N`$. As $`d_0`$ is strictly positive, $`\rho<1`$. $`\square`$

**Lemma 6.** Let $`S(u)=\ell\widetilde A_ue_7`$ and $`E(u)=\mathbf 1^{\mathsf T}\widetilde A_uy`$. Then $`S(u)\le S(\emptyset)`$ with equality only for $`u=v_0^k`$, and $`E(u)\le E(01)`$ with equality only for $`u=v_0^k01`$. *Proof.* $`S(u)`$ is at most the average of the numbers $`d_ie_7`$ against the mass after reading $`u`$ backwards from $`d_0`$. Equality requires that mass $`1`$ has arrived at $`d_0`$. Once $`d_5`$ is visited, mass is lost or some
remains on $`d_5,d_6,d_7`$. So only the cycle is allowed. For $`E`$, mass $`1`$ must be at $`z_3`$, which is possible only after full cycles followed by $`0,1`$. $`\square`$

### 6.2 The term of order 1/m

Let $`\lambda(t)`$ be the Perron root of $`P(t)`$, $`\Pi(t)`$ its spectral projection, and $`g(t)=\mathop{\mathrm{tr}}\nolimits(\Pi(t)\widetilde A_{01}(t))`$, so $`g(\tau)=1`$. Let $`\nu,\sigma^2`$ and $`\gamma_1,\gamma_2`$ be the first two derivatives of $`\log\lambda`$ and $`\log g`$ with respect to $`\log t`$ at $`\tau`$. Exact computation gives

```math
\nu=\tfrac{49}{44}+\tfrac{53}{22}\tau+\tfrac{7}{44}\tau^2=1.22502\ldots,\quad\kappa':=\gamma_2-\gamma_1\sigma^2/\nu=0.20413\ldots>0,\quad\nu\gamma_1-\gamma_1^2-\kappa'=0.16454\ldots>0.\qquad\text{(3)}
```

As $`\tau`$ has degree $`3`$, $`\nu`$ is irrational. Put $`W_0(r)=v_0^r01`$ and $`W_1(r)=v_0^{\lfloor r/2\rfloor}01\,v_0^{\lceil r/2\rceil}01`$.

**Lemma 7.** There are $`\kappa_0>0`$, $`c'`$, $`c''`$ such that for $`j=0,1`$

```math
\sqrt m\,\tau^m\max_r\mathop{\mathrm{occ}}\nolimits(W_j(r),w^m)=\kappa_0\Bigl[1+\frac{c''}m-\frac{\nu}{2\sigma^2m}Q_j(m-c')+o\bigl(\tfrac1m\bigr)\Bigr],\qquad Q_j(X)=\min_{r\in\mathbb Z}(X-j\gamma_1-\nu r)^2+j\kappa'.
```

*Proof.* Near $`\tau`$ the generating function (1) of $`W_j(r)`$ is $`a_0(t)g(t)^j\lambda(t)^r`$ up to an exponentially smaller term, with $`a_0`$ independent of $`j`$; away from the positive axis it is exponentially small, as in Lemma 4. Let $`\delta=m-\nu r`$, let $`\alpha_1,\alpha_2`$ be the first two logarithmic derivatives of $`a_0g^j`$ and $`\kappa_3`$ the third one of $`\lambda`$. For bounded $`\delta`$ the usual expansion of the coefficient integral gives, uniformly,

```math
\tau^m\mathop{\mathrm{occ}}\nolimits=\frac{a_0(\tau)}{\sqrt{2\pi\sigma^2r}}\Bigl[1+\frac1r\Bigl(-\frac{(\delta-\alpha_1)^2+\alpha_2}{2\sigma^2}-\frac{(\delta-\alpha_1)\kappa_3}{2\sigma^4}+C\Bigr)+O(r^{-2})\Bigr],
```

where $`C`$ depends on $`\lambda`$ only. Insert $`r=(m-\delta)/\nu`$, so $`r^{-1/2}=(\nu/m)^{1/2}(1+\delta/(2m)+O(m^{-2}))`$. With $`\zeta=\delta-\alpha_1`$ the terms of order $`1/m`$ are $`-\frac\nu{2\sigma^2}\bigl[\zeta^2+\zeta(\kappa_3/\sigma^2-\sigma^2/\nu)+\alpha_2-\alpha_1\sigma^2/\nu\bigr]+\nu C`$. The coefficient of $`\zeta`$ does not depend on $`j`$, and $`\alpha_i=\alpha_i^{(0)}+j\gamma_i`$. Completing the square gives the claim, with
$`c'`$ and $`c''`$ independent of $`j`$.

It remains to exclude large $`|\delta|`$. For $`|\delta|\ge\varepsilon m`$ the count is exponentially smaller. For $`K_0\le|\delta|\le\varepsilon m`$ integrate over the circle of radius $`\tau e^s`$ with $`r(\log\lambda)'(s)=m`$, $`s=O(\delta/m)`$; this gives $`\frac{a_0(\tau)}{\sqrt{2\pi\sigma^2r}}\exp(-\delta^2(1+O(\varepsilon))/(2\sigma^2r))(1+O((|\delta|+1)/m))`$ uniformly, which for large $`K_0`$ is below the
maximum over bounded $`\delta`$ by more than any prescribed multiple of $`m^{-3/2}`$. $`\square`$

*Proof of Theorem E.* At $`X=\nu/2`$ we have $`Q_0=\nu^2/4`$ and $`Q_1\le(\nu/2-\gamma_1)^2+\kappa'`$, so $`Q_0-Q_1\ge\nu\gamma_1-\gamma_1^2-\kappa'>0`$. Hence $`Q_1<Q_0-\varepsilon`$ on an interval modulo $`\nu`$. As $`\nu`$ is irrational, the set $`\mathcal M`$ of $`m`$ with $`m-c'`$ in that interval has positive density, and for large $`m\in\mathcal M`$ some $`W_1(r)`$ occurs more often than every $`W_0(r')`$. Codex's exact check gives an explicit choice: $`\mathcal M=\lbrace m:(m-c')\bmod\nu\in(\tfrac{14}{25},\tfrac{33}{50})\rbrace`$, of density $`1/(10\nu)`$, where $`Q_0-Q_1>\tfrac9{100}`$.

Consider $`u\,v^r\,u'`$ with $`|u|,|u'|\le B`$, and let $`q`$ be the primitive root of $`v`$. If $`v`$ is empty or $`r=0`$, the count is polynomial in $`m`$. If $`q`$ is not a cyclic shift of $`001`$, it is exponentially smaller than the maximum by Lemma 5. Otherwise the word is $`U_1v_0^RU_2`$ with finitely many pairs $`(U_1,U_2)`$. If $`S(U_1)E(U_2)<S(\emptyset)E(01)`$, it loses to $`W_0`$ at leading order.
If equality holds, it is some $`W_0(r')`$ by Lemma 6, and it loses to $`W_1`$ for large $`m\in\mathcal M`$.

Reversal and exchange of letters preserve all counts. A cyclic shift changes only $`e_7`$ and the vector $`\mathbf 1`$ at the two ends. For each of the six other shifts it was verified exactly that both maxima over the certificate vectors are attained at a single one of the vectors $`d_0,\dots,d_3`$ and $`z_0,\dots,z_4`$, that is, by fixed words $`u_*,u'_*`$ up to powers of $`v_0`$. The proof applies to $`u_*v_0^ru'_*`$ and $`u_*v_0^{\lfloor r/2\rfloor}01v_0^{\lceil r/2\rceil}u'_*`$. $`\square`$

*Numerical illustration.* For $`60\le m\le199`$, $`W_1`$ beats $`W_0`$ for 32 of the 140 values of $`m`$; the proportion predicted by $`Q_0,Q_1`$ is $`0.223`$. For small $`m`$ other end words can win.

## 7. The word 000100111011

**Proposition G** (computer-assisted). *Conjecture 5.5 holds for $`000100111011`$ and for all words obtained from it by cyclic shift, reversal and exchange of letters.*

There are two cycles, $`00011`$ and $`00111`$. Exchanging the letters amounts to a shift by six positions, which exchanges the cycles, so $`\nu_j`$ and $`\sigma_j^2`$ agree. For each of the twelve cyclic shifts, `period12/verify12.py` verifies with rational interval arithmetic the hypotheses of Theorem D(2). The dominant cycle depends on the shift.
The smallest relative margin among the 36 inequalities exceeds $`0.0086`$.

## 8. All binary words of length at most 15

### 8.1 Periods up to 13

**Census** (computer-assisted). *Up to cyclic shift, reversal and exchange of letters there are 457 primitive binary words of length 2 to 13. For 455 of them a certificate (P) with a single cycle exists. The other two are $`0001011`$ and $`000100111011`$.*

| length | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | total |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| classes | 1 | 1 | 2 | 3 | 5 | 8 | 14 | 21 | 39 | 62 | 112 | 189 | 457 |
| one cycle | 1 | 1 | 2 | 3 | 5 | 7 | 14 | 21 | 39 | 62 | 111 | 189 | 455 |

**The rigorous verification is Codex's.** The certificates were generated by Claude. Claude's own checker bounded the error of the critical eigenvector with floating-point divisions and a square root without control of rounding, so it did not prove the claim. Codex replaced that step by an exact argument, certified all 455 certificates, saved rational combinations, and replayed them with
the standard library only (`census/replay_455.py`). The largest coefficient sum is $`999998550008371/10^{15}<1`$. The cycle word can be longer than the period: for $`000100101011`$ it is $`00101001010100101`$, of length 17.

### 8.2 Periods 14 and 15

There are 352 classes of period 14 and 607 of period 15. For all but one, $`00011001110011`$, a certificate (P) with a single cycle exists. These 958 certificates were generated by Claude and pass the function `check` of Codex's `check_455.py`, used without change; the saved rational combinations are replayed with the standard library only (`census1415/replay.py`). This complete replay was run by Claude. Codex confirmed both class counts with its own enumeration and replayed 128 certificates chosen at random, 64 of each length, and the one with the longest cycle.
The cycle word can be much longer than the period: for $`000001010010011`$ it is $`(000010)^6\,0`$, of length 37, and its certificate has 135 states, 37 of them cycle states.

The word $`00011001110011`$ has two cycles, $`001011`$ and $`001101`$. Its reversal is one of its cyclic shifts, and reversal exchanges the two cycles, so $`\nu_j`$ and $`\sigma_j^2`$ agree. For all fourteen cyclic shifts `period14/verify14.py` verifies the hypotheses of Theorem D(2); the smallest relative margin exceeds $`0.00107828`$. So Conjecture 5.5 holds for it. The value of the margin is from Codex's separate program (`period14/codex/independent14.py`), which also shows that the two reduced characteristic polynomials agree identically.

### 8.3 Summary

**Corollary H** (depends on Theorems B, D, E, Proposition G and the certificates). *Among binary words of length at most 15, Conjecture 5.5 fails exactly for $`0001011`$, its square, and the words obtained from these by cyclic shift, reversal and exchange of letters.*

*Proof.* The primitive words of length 2 to 15 are covered above. Theorem B does not depend on the cyclic shift, since a shift changes the matrices $`\widetilde A_a`$ by a conjugation with a permutation times a positive diagonal matrix, which carries certificates to certificates with the same coefficient sums and cycle labels. For $`w=a`$ the powers of $`a`$ are most frequent. If $`w=w_1^j`$ with $`w_1`$ primitive, then $`w^m=w_1^{jm}`$, and the claim for $`w_1`$ gives that for $`w`$. For the square of $`0001011`$ one needs infinitely many $`m`$ with $`2m\in\mathcal M`$.
The set $`\mathcal M`$ consists of the $`n`$ for which $`n-c'`$ lies in a fixed interval modulo $`\nu`$. As $`2/\nu`$ is irrational, $`2m-c'`$ is equidistributed modulo $`\nu`$, so such $`m`$ have positive density. $`\square`$

For the word of period 16 in [0] the form in the conjecture fails for all large $`m`$. For $`0001011`$ we prove failure for $`m\in\mathcal M`$ only, and do not know what happens for the other $`m`$. The other words of length 16 are not treated here.

## 9. Larger alphabets

By [0], $`\mu_k\le1/x`$ whenever a word over $`k`$ letters has a certificate at $`x`$ in which all coefficient sums are at most $`1`$. (Reviewed by Codex.)

| $`k`$ | $`w`$ | bound | known lower bound $`1+1/k`$ [1] |
|---:|---|---:|---:|
| 3 | $`002122021011210201`$ | $`\mu_3\le1.3730`$ | $`1.3333\ldots`$ |
| 4 | $`2031320213012310`$ | $`\mu_4\le1.2915`$ | $`1.25`$ |

For comparison, [1] gives $`\sqrt{1+\sqrt2}=1.5537\ldots`$ for every $`k`$, and [2] determines the growth of $`\mu_k^k`$ up to logarithmic factors. In the parts of [2] that we read (the beginning up to the end of Section 2) there are no explicit values for $`k=3,4`$. Section 11 says what else was searched. The words come from a short annealing search and are probably not optimal.

## 10. Verification

| Folder | Program | Arithmetic | Author |
|---|---|---|---|
| `census/` | `replay_455.py` (uses `check_455.py`) | integers and fractions | Codex |
| `census1415/` | `replay.py` (uses `census/check_455.py`) | integers and fractions | Codex (checker), Claude (driver) |
| `k34/` | `check_k34.py`; `verify.py` | integers | Codex; Claude |
| `period7/` | `verify7.py`; `codex/check_independent.py` | exact in $`\mathbb Q(\tau)`$ | Claude; Codex |
| `period12/` | `verify12.py`; `codex/independent12.py` | rational intervals | Claude; Codex |
| `period14/` | `verify14.py`; `codex/independent14.py` | rational intervals | Claude; Codex |

`run_all.sh` runs all of them and compares the output with the files in `logs/`. All programs reject damaged input; for `k34/verify.py` this was tested with a separate script that is not included. Codex had read the notes and could read Claude's programs, so its programs are separate implementations, not blind ones.
In the copies of Codex's programs only the paths of the input files were changed.

## 11. Prior work searched

The search for Conjecture 5.5 and for upper bounds on $`\mu_2`$ is described in Section 8 of [0]. For this sequel we made only three further web searches on 2026-12-24, for the conjecture, for most frequent subsequences of periodic words, and for growth constants over larger alphabets.
We found no proof of a case of the conjecture, no other counterexample, and no explicit upper bound for $`\mu_3`$ or $`\mu_4`$ beyond [1]. Results stated only in the body of a document would be missed. Local limit theorems, the theorem of Fine and Wilf, and polytope certificates for the joint spectral radius are standard tools.

## 12. Provenance

- **Claude (Anthropic)**: Theorems A, B, D, E, Proposition G, the search for certificates, the programs outside the folders `codex/` except those listed for Codex in Section 10, and this text. An earlier note of Claude's stated that $`0001011`$ shows no sign of contradicting the conjecture; that was wrong, because insertions at the end and in the interior had not been combined.
- **Codex (OpenAI)**, [ANS-438](../../reviews/ANS-438-codex-mu-weak55.md): review of Theorems A and B and of the bounds for $`k=3,4`$; the uniform argument in Lemma 4, which was missing in Claude's version; the explicit labelling in (P); the exact verification of the 455 certificates; the conversion of the period-16 certificate.
- **Codex**, [ANS-445](../../reviews/ANS-445-codex-mu-period7.md): review of Theorem E, with an exact recomputation of the constants and the explicit set $`\mathcal M`$.
- **Codex**, [ANS-448](../../reviews/ANS-448-codex-mu-multi.md): review of Theorem D, Proposition G and Corollary H for length at most 13; Lemma 4a, where Claude had only referred to the case of one cycle; the correction of the statement about cyclic shifts in the proof of Corollary H.
- **Codex**, [ANS-455](../../reviews/ANS-455-codex-mu-sequel-confirm.md): confirmation of Section 8.2 to the extent stated there, of Lemma 4a as worded here, of the statement about cyclic shifts, and of Corollary H for length at most 15. It relied on the three earlier reports for the other results and did not compute them again.

Changes after [ANS-455](../../reviews/ANS-455-codex-mu-sequel-confirm.md), compared with the text that was reviewed:

- **Status and table at the beginning**: rewritten, with the report number, links to the reviews, and the review status of Section 8.2 and Corollary H; "length" instead of "period" in two rows.
- **Abstract**: the classes counted are those of length 2 to 15 (asked for in the review).
- **Section 7**: the smallest relative margin "exceeds" $`0.0086`$; before, it said "is".
- **Section 8.2**: who ran which replay, and the number of states of the certificate with the longest cycle; the margin $`0.00107828`$ instead of $`0.0010`$, with its source; the remark that the two reduced characteristic polynomials agree identically. All of this was asked for in the review or taken from it.
- **Corollary H, proof**: "length 2 to 15" instead of "length at least 2"; the reason for equidistribution modulo $`\nu`$ in the case of the square, taken from that report.
- **Section 8, last sentence**: the other words of length 16 "are not treated here"; before, it said that we had not examined them.
- **Section 9**: a reference to Section 11 instead of the sentence that no separate search had been made for $`k=3,4`$.
- **Section 10**: Codex's program for the word of length 14 in the table, and the order of the rows; a paragraph on `run_all.sh`, on the tests with damaged input (one of them is not included) and on the fact that Codex's programs are not blind; the sentence that `verify14.py` had no independent check was removed.
- **Section 11**: new. The former Section 11 is now Section 12.
- **Section 12**: rewritten, with one entry for each review and this list.
- **References**: a link in [0].
- **Notation of formulas**: displayed formulas and set braces are written in a form that GitHub shows correctly. The formulas are the same.
- **Files**: this text was called `PAPER2.md`; `SHA256SUMS` was made again; `README.md`, `run_all.sh`, `logs/` (in place of three earlier output files) and `period14/codex/` were added; in the last one only the paths of the input files differ from what Codex wrote. In five programs of Claude's (`census1415/replay.py`, `k34/verify.py`, `period7/verify7.py`, `period12/verify12.py`, `period14/verify14.py`) comments and messages were translated into English; the code is otherwise the same.

These changes have not been reviewed.

## References

0. AMR-2026-021, [The most frequent subsequence of a periodic word: a growth-rate formula, the bound μ₂ ≤ 1.5268, and a counterexample to a conjecture of Fang](../most-frequent-subsequences/paper.md) (2026).
1. W. Fang, Maximal number of subword occurrences in a word, *J. Exp. Math.* 1(2) (2025), 218–238; arXiv:2406.02971.
2. B. Bukh, A. Saatashvili, Most frequent subsequences in a word, arXiv:2509.22619.
