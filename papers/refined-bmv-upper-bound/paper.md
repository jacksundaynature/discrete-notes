# Which words in two positive semidefinite matrices are bounded by tr(AⁿBᵐ), and the exact range of the refined BMV upper bound

2027-01-02 (version 1)

> **Status.** AMR-2027-001, version 1. This report was first published on 2027-01-02 as AMR-2026-429; only its number was changed. Written proofs; the computations are supplementary. The question was chosen from a list of open questions compiled by Anthropic Claude; the results, proofs, programs and text are by Anthropic Claude. No proof uses a computation. Part of the results was known, see "What is new here and what is not" in Section 1. Three separate Anthropic Claude sessions, the same kind of system as the author, reviewed drafts ([CLA-002](../../reviews/CLA-002-claude-reviews-AMR-2027-001.md), a summary of the three reviews). One received an earlier draft, checked every proof, wrote its own programs and found no error or gap; its remarks on wording and attribution were followed. One received only the question, without the draft, and reached the same range of pairs, the same criterion for words and the same case of equality with its own proofs; its proof for the case of equality is shorter and replaces the one of the draft. The third checked the revised text, including that proof, and found it correct; afterwards only small changes of wording were made, and the statements about [3] were updated when that paper had been read. No human has checked the report. There is no formal proof. No novelty is claimed.

## 1. Question and results

Throughout, $`A`$ and $`B`$ are positive semidefinite complex $`d\times d`$ matrices, of any size $`d`$ unless stated otherwise. For $`n,m\ge1`$ let $`p_{n,m}(A,B)`$ be the average of $`\mathop{\mathrm{tr}}\nolimits{}W`$ over all $`\binom{n+m}{n}`$ words $`W`$ with $`n`$ letters $`A`$ and $`m`$ letters $`B`$. Hägele's refinement of the Bessis–Moussa–Villani conjecture, Open Quantum Problem 40 [1], asks for

```math
\mathop{\mathrm{tr}}\nolimits(A^nB^m)\ \ge\ p_{n,m}(A,B)\ \ge\ \mathop{\mathrm{tr}}\nolimits\exp(n\log A+m\log B).
```

The right-hand side is meant for positive definite matrices. This note is about the first inequality, the upper bound. It was known to hold for $`\min(n,m)\le2`$ [2, Prop. 6.1] and for $`n+m\le8`$ (Kumar and Meka [12] derive this from [5]), and to fail for all $`n,m\ge5`$, already for $`3\times3`$ matrices (Cha and Lee [3, Cor. 2]). Theorem 1 gives the answer for all pairs.

**Theorem 1.** Let $`n,m\ge1`$.

(a) If $`1/n+1/m\ge1/2`$, then $`|\mathop{\mathrm{tr}}\nolimits{}W|\le\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$ for every word $`W`$ with $`n`$ letters $`A`$ and $`m`$ letters $`B`$ and all $`A,B`$. In particular $`p_{n,m}(A,B)\le\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$. If in addition $`n,m\ge2`$, then $`p_{n,m}(A,B)=\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$ holds if and only if $`AB=BA`$.

(b) If $`1/n+1/m<1/2`$, then $`p_{n,m}(A,B)/\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$ is unbounded on the pairs of real positive semidefinite $`3\times3`$ matrices with $`\mathop{\mathrm{tr}}\nolimits(A^nB^m)>0`$.

For $`n,m\ge2`$ the condition $`1/n+1/m\ge1/2`$ means $`(n-2)(m-2)\le4`$. So the pairs with $`3\le n\le m`$ for which the upper bound holds are exactly

```math
(3,3),\ (3,4),\ (3,5),\ (3,6),\ (4,4).
```

Not covered by the results just quoted are the validity at $`(3,6)`$ and the failure at $`(3,m)`$ for $`m\ge7`$ and at $`(4,m)`$ for $`m\ge5`$. For $`2\times2`$ matrices the upper bound holds for all $`n,m`$, by a theorem of Ando, Hiai and Okubo [5, Cor. 4.4], so the size 3 in (b) is the least possible; Section 6 has a short proof.

Part (a) rests on a criterion for single words with real exponents. A cyclic word is given by its exponents, $`W=A^{n_1}B^{m_1}\cdots A^{n_K}B^{m_K}`$ with real $`n_i,m_i>0`$. Put $`n=\sum n_i`$, $`m=\sum m_i`$. For $`K\ge2`$ consider the cycle with the $`2K`$ vertices $`A_1,B_1,A_2,B_2,\dots,A_K,B_K`$ in this cyclic order and its $`2K`$ edges. Give the vertex $`A_i`$ the mass $`n_i/n`$ and the vertex $`B_i`$ the mass $`m_i/m`$. We call the word *admissible* if the edges can be given weights

```math
0\le c_e\le\tfrac12\qquad\text{such that at each vertex the weights of its two edges add up to its mass.}
\qquad\text{(1)}
```

Words with $`K=1`$ are called admissible as well.

**Theorem 2.** For a word $`W=A^{n_1}B^{m_1}\cdots A^{n_K}B^{m_K}`$ with real positive exponents the following are equivalent.

1. $`W`$ is admissible.
2. $`|\mathop{\mathrm{tr}}\nolimits{}W|\le\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$ for all $`A,B`$ of all sizes.
3. $`|\mathop{\mathrm{tr}}\nolimits{}W|/\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$ is bounded on the pairs of real positive semidefinite $`2K\times2K`$ matrices with $`\mathop{\mathrm{tr}}\nolimits(A^nB^m)>0`$.

If $`W`$ is not admissible, the matrices in 3 can be taken such that all words in $`A`$ and $`B`$, with any positive real exponents, have nonnegative trace. For $`K=2`$ the word is admissible if and only if

```math
\frac{\min(n_1,n_2)}n+\frac{\min(m_1,m_2)}m\ \ge\ \frac12 ,
\qquad\text{(2)}
```

and if (2) fails the ratio is unbounded already on real positive semidefinite $`3\times3`$ matrices.

**What is new here and what is not.** The implication from 1 to 2 is a theorem of Ando, Hiai and Okubo from 2000 [5, Thm. 2.1] in another form (Section 3, Remark). Their Corollary 2.4 contains all words with $`n=m=4`$, and Kumar and Meka [12] pointed out that their inequalities give the upper bound for $`n+m\le8`$. We give a short proof by interpolation, which also yields the case of equality. The implication from 3 to 1, the range of pairs in Theorem 1 and the case of equality were not found in the places listed in Section 8. For $`K=2`$, with $`s=\max n_i/n`$, $`t=\max m_i/m`$, condition (2) reads $`s+t\le3/2`$. Plevnik [6] found a counterexample outside this range. Hayajneh, Hayajneh and Kittaneh [9] asked for the complete range of validity. Carlen and Lieb [7] constructed more counterexamples, one with $`s+t=1.58`$, and wrote that it would be of interest to show that the condition $`s+t\le3/2`$ is sharp. By Theorem 2 it is: for every pair $`s,t\in(\frac12,1)`$ with $`s+t>3/2`$ the inequality fails, by an arbitrarily large factor. Drury [8] characterized the words with $`\|W\|\le\|AB\|^s`$ for the operator norm, where the exponents of $`A`$ and of $`B`$ both have sum $`s`$; his condition has the same kind of alternating sums, with other bounds.

## 2. The condition on arcs

Let $`K\ge2`$. Both the $`A`$-masses and the $`B`$-masses have sum 1. An *arc* is a sequence $`v_1,\dots,v_r`$ of consecutive vertices of the cycle, in the cyclic order, with $`1\le r\le2K-1`$. Its alternating sum is $`\mu(v_1)-\mu(v_2)+\mu(v_3)-\dots\pm \mu(v_r)`$, where $`\mu(v)`$ is the mass.

**Lemma 1.** The word is admissible if and only if every arc with an odd number of vertices has alternating sum at least $`0`$ and every arc with an even number of vertices has alternating sum at most $`\frac12`$.

*Proof.* Every edge joins an $`A`$-vertex to a $`B`$-vertex. Since the two kinds of masses have the same sum, the vertex equations in (1) have real solutions: choose the weight of one edge, go around the cycle, and the last equation holds by itself. The solutions form a line: if $`c`$ is one, the others arise by adding $`\lambda`$ to the weights of the edges $`A_iB_i`$ (class I) and subtracting $`\lambda`$ from the weights of the edges $`B_iA_{i+1}`$ (class II). If $`e`$ is the edge before $`v_1`$ and $`f`$ the edge after $`v_r`$, then the vertex equations give

```math
\mu(v_1)-\mu(v_2)+\dots\pm \mu(v_r)=\begin{cases}c_e+c_f & r\text{ odd},\\ c_e-c_f & r\text{ even}.\end{cases}
\qquad\text{(3)}
```

So the conditions on arcs are necessary. Conversely, (1) asks for a real number $`\lambda`$ that satisfies finitely many lower bounds (from $`c_e\ge0`$ in class I and $`c_e\le\frac12`$ in class II) and upper bounds (from $`c_e\le\frac12`$ in class I and $`c_e\ge0`$ in class II). It exists if no lower bound exceeds an upper bound. For two edges of the same class the comparison is $`c_e-c_f\le\frac12`$. For $`e`$ in class I and $`f`$ in class II the two comparisons are $`c_e+c_f\ge0`$ and $`c_e+c_f\le1`$. For $`e=f`$ the comparison is $`0\le\frac12`$. For $`e\ne f`$, the vertices strictly between $`e`$ and $`f`$ in the cyclic order form an arc, even if the classes agree and odd if they differ, and (3) applies. (An arc with $`2K-1`$ vertices has the mass of the missing vertex as its alternating sum, so it gives no condition.) The comparison $`c_e+c_f\le1`$ always holds, since the left side is at most the sum of the masses in odd position in the arc, which are all of the same kind. The others are the conditions on arcs. ∎

For $`K=2`$ the arcs give (2): by rotation and reversal of the word let $`n_1\ge n_2`$ and $`m_1\ge m_2`$. The odd arcs have one vertex, or three vertices with alternating sum $`1`$ minus a mass, so they give no condition. The even arcs have two vertices; their alternating sums are $`\pm(n_1/n-m_1/m)`$ and $`\pm(m_1/m-n_2/n)`$, both signs occurring because the masses of each kind have sum 1. The first is at most $`\frac12`$ in absolute value, since both masses lie in $`[\frac12,1]`$. The second is nonnegative and equals $`1-n_2/n-m_2/m`$, which is at most $`\frac12`$ exactly when (2) holds.

## 3. Admissible words are bounded

*Conventions.* For a complex number $`z`$ with $`\mathop{\mathrm{Re}}\nolimits{}z\ge0`$ let $`A^z=\sum_{a>0}a^zP_a`$, where $`a`$ runs through the positive eigenvalues of $`A`$ and $`P_a`$ are the spectral projections. Then $`A^zA^w=A^{z+w}`$, for real $`z>0`$ this is the usual power, and for $`\mathop{\mathrm{Re}}\nolimits{}z=0`$ it has operator norm at most 1. Replacing $`A`$ by $`A^{1/n}`$ and $`B`$ by $`B^{1/m}`$, we may assume $`n=m=1`$; then $`n_i`$ and $`m_i`$ are the masses. Put $`M=\mathop{\mathrm{tr}}\nolimits(AB)\ge0`$ and $`X=A^{1/2}B^{1/2}`$, so $`\|X\|_2^2=M`$ for the Hilbert–Schmidt norm. For $`\rho\in[0,1]^{2K}`$, written as $`\rho=(x_1,y_1,\dots,x_K,y_K)`$, define

```math
F(z_1,w_1,\dots,z_K,w_K)=\mathop{\mathrm{tr}}\nolimits(A^{z_1}B^{w_1}\cdots A^{z_K}B^{w_K}),\qquad
\Lambda(\rho)=\sup_{\tau\in\mathbb R^{2K}}|F(\rho+i\tau)| .
```

**Proposition 2.** Let $`K\ge2`$. If $`\rho`$ is the vector of vertex sums of edge weights $`0\le c_e\le\frac12`$ with $`\sum_ec_e=1`$, then $`\Lambda(\rho)\le M`$.

*Proof.* *Convexity.* $`F`$ is a finite sum of exponentials of linear forms, so it is entire, and it is bounded where all real parts lie in $`[0,1]`$. Let $`\Lambda(\rho_0),\Lambda(\rho_1)\le M`$ and $`0<\theta<1`$. For every $`\tau`$ the function $`G(\zeta)=F(\rho_0+\zeta(\rho_1-\rho_0)+i\tau)`$ is bounded and analytic in the strip $`0\le\mathop{\mathrm{Re}}\nolimits\zeta\le1`$ and at most $`M`$ in absolute value on its two boundary lines. By the three lines theorem $`|G(\theta)|\le M`$. So the set $`\{\rho\in[0,1]^{2K}:\Lambda(\rho)\le M\}`$ is convex.

*Extreme points.* The polytope $`\{c:0\le c_e\le\frac12,\ \sum c_e=1\}`$ has the extreme points $`\frac12(1_e+1_f)`$ with two different edges $`e,f`$. So it is enough to treat the vertex sums of these. Let $`e\neq f`$. In the cyclic product $`F(\rho+i\tau)`$ every letter then has an exponent with real part 1, $`\frac12`$ or 0, namely half the number of the edges $`e,f`$ at its vertex.

If $`e`$ and $`f`$ have no common vertex, each contributes two neighbouring factors of the form $`A^{1/2+i\sigma}B^{1/2+i\sigma'}=A^{i\sigma}XB^{i\sigma'}`$ or the same with $`A`$ and $`B`$ exchanged, $`B^{i\sigma'}X^*A^{i\sigma}`$. If they have a common vertex, say an $`A`$-vertex, then its two neighbours are different because $`K\ge2`$, and the three factors are $`B^{1/2+i\sigma}A^{1+i\sigma'}B^{1/2+i\sigma''}=B^{i\sigma}X^*A^{i\sigma'}XB^{i\sigma''}`$; similarly for a $`B`$-vertex. All other factors are imaginary powers, of norm at most 1. By cyclicity $`F(\rho+i\tau)=\mathop{\mathrm{tr}}\nolimits(Y_1C_1Y_2C_2)`$ with $`Y_1,Y_2\in\{X,X^*\}`$ and $`\|C_1\|,\|C_2\|\le1`$. By the Cauchy–Schwarz inequality this is at most $`\|Y_1C_1\|_2\|Y_2C_2\|_2\le\|X\|_2^2=M`$. ∎

For an admissible word the weights in (1) have sum 1, because every edge has exactly one end of type $`A`$. So Proposition 2 proves that 1 implies 2 in Theorem 2; for $`K=1`$ there is nothing to prove. That 2 implies 3 is clear.

**Remark (the condition of Ando, Hiai and Okubo).** With $`p_i=n_i/n`$, $`q_i=m_i/m`$, Theorem 2.1 of [5] assumes $`0\le\sum_{i\le j}q_i-\sum_{i\le j}p_i\le\frac12`$ for $`1\le j\le K-1`$ and $`0\le\sum_{i\le j}p_i-\sum_{i<j}q_i\le\frac12`$ for $`1\le j\le K`$. These numbers are the weights of the edges $`B_jA_{j+1}`$ and $`A_jB_j`$ in the solution with weight $`0`$ on the edge $`B_KA_1`$. So their condition is (1) with $`c_{B_KA_1}=0`$. Up to rotation of the word, and exchange of the letters, it is not stronger than (1): *an admissible word with $`K\ge2`$ has weights as in (1) with at least one weight $`0`$.* Suppose not. Let $`h_1,l_1`$ be the largest and the least weight in class I, and $`h_2,l_2`$ those in class II, for some weights as in (1). Increasing $`\lambda`$ must be stopped by a weight of class I that reaches $`\frac12`$ before a weight of class II reaches 0, so $`\frac12-h_1<l_2`$. In the other direction $`\frac12-h_2<l_1`$. Hence $`h_1+l_1+h_2+l_2>1`$. But each class has at least two edges, so the left side is at most the sum of all weights, which is 1. Theorem 2.1 of [5] also gives a log-majorization, which we do not use.

## 4. Words that are not admissible

*Proof that 3 implies 1 in Theorem 2.* Let $`K\ge2`$ and let the word be not admissible; again $`n=m=1`$. By Lemma 1 there is an arc $`v_1,\dots,v_r`$ with (i) $`r`$ odd and alternating sum $`-\delta<0`$, or (ii) $`r`$ even and alternating sum $`\frac12+\delta>\frac12`$. Define $`\varphi`$ on the vertices by $`\varphi=0`$ outside the arc and

```math
\varphi(v_k)=(-1)^k\ \text{ in case (i)},\qquad \varphi(v_k)=(-1)^{k+1}\ \text{ in case (ii)}.
```

Let $`0<\varepsilon<1`$. Put $`u_e=1`$ for all edges, except that in case (ii) the edge before $`v_1`$ gets $`u_e=\varepsilon^{1/2}`$. Let $`a_i=\varepsilon^{-\varphi(A_i)}`$ and $`b_j=\varepsilon^{-\varphi(B_j)}`$.

*For every edge $`e=A_iB_j`$ we have $`a_ib_ju_e^2\le1`$.* Edges inside the arc join values $`1`$ and $`-1`$, edges outside it join $`0`$ and $`0`$. The two edges that leave the arc are different, since $`r\le2K-1`$. In case (i) they join $`-1`$ to $`0`$. In case (ii) the edge before $`v_1`$ joins $`1`$ to $`0`$ and has $`u_e^2=\varepsilon`$, and the edge after $`v_r`$ joins $`-1`$ to $`0`$.

*Matrices.* Let $`U`$ be the real $`K\times K`$ matrix with $`U_{ij}=u_e`$ if $`e=A_iB_j`$ is an edge and $`0`$ otherwise. Its squared Hilbert–Schmidt norm is at most $`2K`$, so $`R=(2K\cdot I-U^{\mathsf T}U)^{1/2}`$ exists. Let $`g_j\in\mathbb R^{2K}`$ be the column with the upper half $`Ue_j`$ and the lower half $`Re_j`$. Then $`\langle g_j,g_k\rangle=2K\delta_{jk}`$. Put

```math
A=\mathop{\mathrm{diag}}\nolimits(a_1,\dots,a_K,0,\dots,0),\qquad B=\frac1{2K}\sum_{j=1}^Kb_j\,g_jg_j^{\mathsf T}.
```

The vectors $`g_j/\sqrt{2K}`$ are orthonormal, so $`B^q=\frac1{2K}\sum b_j^qg_jg_j^{\mathsf T}`$ for $`q>0`$. Hence, for a word with any exponents $`\xi_l,\eta_l>0`$,

```math
\mathop{\mathrm{tr}}\nolimits(A^{\xi_1}B^{\eta_1}\cdots A^{\xi_L}B^{\eta_L})=(2K)^{-L}\sum_{i_1,j_1,\dots,i_L,j_L}\ \prod_{l=1}^{L}a_{i_l}^{\xi_l}U_{i_lj_l}\,b_{j_l}^{\eta_l}U_{i_{l+1}j_l}\qquad(i_{L+1}=i_1).
\qquad\text{(4)}
```

All terms are nonnegative. For $`\mathop{\mathrm{tr}}\nolimits(AB)`$ the sum has $`2K`$ nonzero terms $`a_ib_ju_e^2\le1`$, so $`0<\mathop{\mathrm{tr}}\nolimits(AB)\le1`$. For the word $`W`$ the term with $`i_l=j_l=l`$ runs once through every edge, so

```math
\mathop{\mathrm{tr}}\nolimits{}W\ \ge\ (2K)^{-K}\prod_ia_i^{n_i}\prod_jb_j^{m_j}\prod_eu_e=(2K)^{-K}\varepsilon^{-\delta},
```

since $`\sum_v\varphi(v)\mu(v)`$ is $`\delta`$ in case (i) and $`\frac12+\delta`$ in case (ii). The ratio tends to infinity as $`\varepsilon\to0`$. For the original exponents use $`A^{1/n}`$ and $`B^{1/m}`$. This proves that 3 implies 1. For $`K=2`$ the size 3 is enough by the next section. ∎

## 5. The pairs (n, m) with 1/n + 1/m < 1/2

For $`0<x,\alpha,\beta\le1`$ let

```math
A=\mathop{\mathrm{diag}}\nolimits(1,\alpha,0),\quad B=b_1b_1^{\mathsf T}+\beta\,b_2b_2^{\mathsf T},\quad b_1=(x,1,1)^{\mathsf T},\ b_2=(1,1,-1-x)^{\mathsf T}.
```

Since $`\langle b_1,b_2\rangle=0`$, we have $`B^q=N_1^{q-1}b_1b_1^{\mathsf T}+\beta^qN_2^{q-1}b_2b_2^{\mathsf T}`$ with $`N_1=2+x^2\in[2,3]`$ and $`N_2=2+(1+x)^2\in[3,6]`$. For $`p>0`$

```math
\langle b_1,A^pb_1\rangle=x^2+\alpha^p,\quad \langle b_1,A^pb_2\rangle=x+\alpha^p,\quad \langle b_2,A^pb_2\rangle=1+\alpha^p .
\qquad\text{(5)}
```

These numbers are positive, so all words in $`A`$ and $`B`$ have positive trace. Now take real exponents as in Theorem 2 with $`K=2`$, $`\alpha=x^{2/n}`$ and $`\beta=x^{2/m}`$. Then

```math
\mathop{\mathrm{tr}}\nolimits(A^nB^m)=N_1^{m-1}(x^2+\alpha^n)+\beta^mN_2^{m-1}(1+\alpha^n)=O(x^2)\qquad(x\to0).
```

Insert the formula for $`B^q`$ into the two blocks $`B^{m_1}`$ and $`B^{m_2}`$ of $`W=A^{n_1}B^{m_1}A^{n_2}B^{m_2}`$, and consider the term of $`\mathop{\mathrm{tr}}\nolimits{}W`$ with $`b_2b_2^{\mathsf T}`$ in a block whose exponent is $`\min m_i`$ and $`b_1b_1^{\mathsf T}`$ in the other block. The other terms are positive. Up to a positive factor bounded below in terms of $`m_1,m_2`$ only (because $`N_1,N_2\in[2,6]`$) this term is

```math
\beta^{\min m_i}(x+\alpha^{n_1})(x+\alpha^{n_2})\ \ge\ x\,\alpha^{\min n_i}\beta^{\min m_i}=x^{1+2\min n_i/n+2\min m_i/m} .
```

If (2) fails, the exponent is smaller than 2 and the ratio is unbounded. This completes the proof of Theorem 2.

*Proof of Theorem 1 (b).* Let $`1/n+1/m<1/2`$; then $`n,m\ge3`$. Take $`W=A^{n-1}BAB^{m-1}`$. All words have positive trace, so $`p_{n,m}\ge\binom{n+m}{n}^{-1}\mathop{\mathrm{tr}}\nolimits{}W`$, while $`\mathop{\mathrm{tr}}\nolimits{}W/\mathop{\mathrm{tr}}\nolimits(A^nB^m)\ge c\,x^{2/n+2/m-1}\to\infty`$ with $`c>0`$ depending on $`m`$ only. ∎

By continuity there are also positive definite counterexamples of size 3. With rational numbers the family gives exact examples (Section 7): for $`x=2^{-80},\alpha=2^{-53},\beta=2^{-23}`$ the average exceeds $`\mathop{\mathrm{tr}}\nolimits(A^3B^7)`$, and for $`x=2^{-40},\alpha=2^{-20},\beta=2^{-16}`$ it exceeds $`\mathop{\mathrm{tr}}\nolimits(A^4B^5)`$.

## 6. The pairs (n, m) with 1/n + 1/m ≥ 1/2

*Proof of the inequality in Theorem 1 (a).* By Theorem 2 we have to show that all words with $`n`$ letters $`A`$ and $`m`$ letters $`B`$ are admissible. Up to rotation such a word is $`A^{n_1}B^{m_1}\cdots A^{n_K}B^{m_K}`$ with integers $`n_i,m_i\ge1`$, and $`K\le\min(n,m)`$. By symmetry let $`n\le m`$. For $`K=1`$ nothing is to be shown. For $`K=2`$ the left side of (2) is at least $`1/n+1/m\ge\frac12`$. This covers $`n\le2`$. If $`n\ge3`$, then $`(n-2)(m-2)\le4`$ leaves $`n=3`$, $`3\le m\le6`$ and $`n=m=4`$, with $`K\ge3`$.

*$`n=K=3`$.* All $`A`$-masses are $`\frac13`$. Let $`q_i=m_i/m`$. Since $`m_i\le m-2`$ and $`m\le6`$, we have $`0<q_i\le\frac23`$. Choose $`x_i`$ (indices modulo 3) with $`x_{i+1}=x_i+\frac13-q_i`$; this is consistent since $`\sum q_i=1`$. The differences between two of the three numbers are, up to sign, the numbers $`\frac13-q_i`$, of absolute value at most $`\frac13`$. So after adding a constant all $`x_i`$ lie in $`[0,\frac13]`$. Give $`A_iB_i`$ the weight $`x_i`$ and $`B_{i-1}A_i`$ the weight $`\frac13-x_i`$. The sum at $`A_i`$ is $`\frac13`$, and at $`B_i`$ it is $`x_i+\frac13-x_{i+1}=q_i`$.

*$`n=m=K=4`$.* All masses are $`\frac14`$; the weights $`\frac18`$ do it.

*$`n=m=4`$, $`K=3`$.* One $`A`$-vertex and one $`B`$-vertex have mass $`\frac12`$, all others $`\frac14`$. In the hexagon the two heavy vertices are neighbours or opposite. If they are neighbours, give the edge between them the weight $`\frac12`$ and then, alternately around the hexagon, the weights $`0,\frac14,0,\frac14,0`$. If they are opposite, give the two edges at each of them the weight $`\frac14`$ and the remaining two edges the weight $`0`$. ∎

*Proof of the statement on equality.* If $`AB=BA`$, all words have the same trace. Conversely let $`n,m\ge2`$, $`1/n+1/m\ge\frac12`$ and $`p_{n,m}(A,B)=\mathop{\mathrm{tr}}\nolimits(A^nB^m)=:M`$. Since $`|\mathop{\mathrm{tr}}\nolimits{}W|\le M`$ for every word, every word has trace $`M`$. By symmetry let $`n\le m`$, so $`n\in\{2,3,4\}`$. Put $`\hat A=A^n`$, $`\hat B=B^m`$ and, for complex $`\sigma,\tau`$ with real parts in $`(0,1)`$,

```math
g(\sigma,\tau)=\mathop{\mathrm{tr}}\nolimits(\hat A^{\sigma}\hat B^{\tau}\hat A^{1-\sigma}\hat B^{1-\tau}).
```

If $`|\mathop{\mathrm{Re}}\nolimits\sigma-\frac12|+|\mathop{\mathrm{Re}}\nolimits\tau-\frac12|\le\frac12`$, then $`|g|\le M`$, by (2) and Proposition 2, applied to $`\hat A,\hat B`$ and the real parts of the four exponents. Let $`j=1`$ if $`n=2`$, and $`j=2`$ otherwise. The word $`AB^jA^{n-1}B^{m-j}`$ has trace $`g(\frac1n,\frac jm)=M`$. The point $`(\frac1n,\frac jm)`$ lies strictly inside the region: the sum $`|\frac1n-\frac12|+|\frac jm-\frac12|`$ is $`|\frac1m-\frac12|<\frac12`$ for $`n=2`$, at most $`\frac16+\frac16`$ for $`n=3`$, and $`\frac14`$ for $`n=m=4`$. For $`n=m=2`$ it is the point $`(\frac12,\frac12)`$ itself. Otherwise, on the complex line through this point and $`(\frac12,\frac12)`$, parametrized by $`\zeta\mapsto(1-\zeta)(\frac1n,\frac jm)+\zeta(\frac12,\frac12)`$, the function $`g`$ is analytic and at most $`M`$ in absolute value in a strip $`-\kappa<\mathop{\mathrm{Re}}\nolimits\zeta<1+\kappa`$ with some $`\kappa>0`$, and it has the value $`M`$ at $`\zeta=0`$. By the maximum principle it is constant there, so $`g(\frac12,\frac12)=M`$. But

```math
M-g(\tfrac12,\tfrac12)=\mathop{\mathrm{tr}}\nolimits(\hat A\hat B)-\mathop{\mathrm{tr}}\nolimits\big((\hat A^{1/2}\hat B^{1/2})^2\big)=\tfrac12\big\|\hat A^{1/2}\hat B^{1/2}-\hat B^{1/2}\hat A^{1/2}\big\|_2^2 .
```

So $`\hat A^{1/2}`$ and $`\hat B^{1/2}`$ commute, and then $`A`$ and $`B`$, which are functions of them, commute. ∎

*Size 2.* Let $`d=2`$ and let $`W`$ be any word as in Theorem 2. Then $`0\le\mathop{\mathrm{tr}}\nolimits{}W\le\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$; this is [5, Cor. 4.4]. By continuity let $`A`$ be invertible, so that $`A^0=I`$ below. In a basis of eigenvectors of $`A`$, multiplied by suitable phases, the off-diagonal entries of $`B`$ are nonnegative. Since $`B^q=\lambda_2^qI+(\lambda_1^q-\lambda_2^q)P`$ with $`\lambda_1\ge\lambda_2`$ and a projection $`P`$, this is also true of all powers $`B^q`$, $`q>0`$. So $`\mathop{\mathrm{tr}}\nolimits{}W`$ is a sum of terms $`\gamma\prod_la_{i_l}^{n_l}`$ with $`\gamma\ge0`$ independent of the $`n_l`$, and it is a convex function of $`(n_1,\dots,n_K)`$ on the simplex $`n_l\ge0`$, $`\sum n_l=n`$. Its largest value is attained at a vertex, where the word is $`A^nB^m`$ up to rotation. The same argument shows, in every size, that $`0\le\mathop{\mathrm{tr}}\nolimits{}W\le\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$ for all words with positive integers $`m_i`$ if $`B`$ has nonnegative entries in some orthonormal basis of eigenvectors of $`A`$. For two blocks Carlen and Lieb [7, Lemma 2.5] have a similar statement under a weaker positivity assumption.

## 7. Computations

No proof above uses a computation. The programs in `programs/` use only the Python standard library and exact rational or integer arithmetic.

- `words.py` lists all words in block form with $`1\le n\le m\le9`$. All are admissible exactly for the pairs of Theorem 1 (a). For the 33,053 words with $`K\ge2`$ (rotations counted separately) it also confirms Lemma 1, and that an admissible word has weights with a zero.
- `average.py` computes $`p_{n,m}(A,B)/\mathop{\mathrm{tr}}\nolimits(A^nB^m)`$ exactly for the matrices of Section 5 with powers of 2, for the 40 pairs with $`3\le n\le8`$, $`n\le m\le12`$ and $`(n-2)(m-2)>4`$. For each it gives an example with ratio above 1 and one with a larger ratio. For the pairs with at most 500 words the value is computed a second time by multiplying out all words one by one.
- `necessity.py` evaluates (4) exactly for the matrices of Section 4, for all 610 non-admissible words in block form with $`3\le n\le m\le7`$ (rotations counted separately). The ratio exceeds 1 in all cases.
- `positive.py` is a control for Section 6: $`A=GG^*`$, $`B=HH^*`$ of size 2 to 4 with random Gaussian-integer entries in $`G,H`$, and all words with $`K\ge2`$ for the five pairs, 20,100 traces. Such a search is weak evidence: run in the same way at $`(3,7)`$, $`(4,5)`$ and $`(5,5)`$, where the bound fails, it finds no violation either.

Nothing in this note is formalized in Lean.

## 8. Earlier work and what was searched

The search was made on 2027-01-02 in web and arXiv results, in GitHub repositories and in the list of questions of our own reports, which has nothing on this subject. Read, in the text given by a web reader: the problem page [1]; [2], searched for all statements on pairs $`(n,m)`$; the theorems of [5], [7], [8], [9], [10]; the passage of [12] on single pairs $`(n,m)`$, which states the upper bound for $`n+m\le8`$, its failure at $`(5,5)`$, and nothing on other pairs; the repository [11], which treats the lower bound and a corrected upper bound and states no range of pairs for the original one.

In [3], version 6 of 5 September 2026, the introduction and Sections 5 to 7 were read; Corollary 2 there gives the divergence of the ratio for $`\min(n,m)>4`$, and we saw no statement on pairs with $`\min(n,m)\in\{3,4\}`$. The file on Problem 40 in the repository [4] quotes the same range. Not read: [6]; its counterexample is taken from [9], which gives it for the exponents $`4/5`$ and $`1/5`$ in $`\mathop{\mathrm{tr}}\nolimits(A^sB^tA^{1-s}B^{1-t})`$, that is $`s=t=4/5`$ in the notation of Section 1.

Novelty is not claimed: "not found" refers to the places above.

**Open.** For $`K\ge3`$ the size $`2K`$ in Theorem 2 is probably not the least possible. We did not study which non-admissible words already fail for $`3\times3`$ matrices. The second inequality of Problem 40, the lower bound, is not touched here.

## References

1. Open Quantum Problems, Problem 40, *Refinement of the Bessis–Moussa–Villani conjecture* (D. Hägele). <https://oqp.iqoqi.oeaw.ac.at/refinement-of-the-bessis-moussa-villani-conjecture>
2. T. H. Dinh, *On the failure of the upper bound in the refined BMV conjecture and a pinching correction*, [arXiv:2605.17782](https://arxiv.org/abs/2605.17782) (2026).
3. H. Cha and J. Lee, *One-parameter counterexamples to the refined Bessis–Moussa–Villani conjecture*, [arXiv:2603.19927](https://arxiv.org/abs/2603.19927) (2026).
4. Formal Conjectures, file `FormalConjectures/OpenQuantumProblems/40.lean`. <https://github.com/google-deepmind/formal-conjectures>
5. T. Ando, F. Hiai and K. Okubo, *Trace inequalities for multiple products of two matrices*, Math. Inequal. Appl. 3 (2000), 307–318. <https://files.ele-math.com/articles/mia-03-32.pdf>
6. L. Plevnik, *On a matrix trace inequality due to Ando, Hiai and Okubo*, Indian J. Pure Appl. Math. 47 (2016), 491–500. [doi:10.1007/s13226-016-0180-9](https://doi.org/10.1007/s13226-016-0180-9)
7. E. A. Carlen and E. H. Lieb, *A trace inequality of Ando, Hiai, and Okubo and a monotonicity property of the Golden–Thompson inequality*, J. Math. Phys. 63 (2022), 062203. [arXiv:2203.06136](https://arxiv.org/abs/2203.06136)
8. S. W. Drury, *Operator norms of words formed from positive-definite matrices*, Electron. J. Linear Algebra 18 (2009), 13–20. <https://journals.uwyo.edu/index.php/ela/article/view/581>
9. M. Hayajneh, S. Hayajneh and F. Kittaneh, *On some classical trace inequalities and a new Hilbert–Schmidt norm inequality*, Math. Inequal. Appl. 21 (2018), 1175–1183. <https://files.ele-math.com/articles/mia-21-81.pdf>
10. R. Alaifari, X. Cheng, L. B. Pierce and S. Steinerberger, *On matrix rearrangement inequalities*, Proc. Amer. Math. Soc. 148 (2020). [arXiv:1904.05239](https://arxiv.org/abs/1904.05239)
11. Repository on Open Quantum Problem 40. <https://github.com/anshM123/OQP-40>
12. R. Kumar and R. Meka, *A non-commutative binomial theorem, extensions, and applications*, [arXiv:2611.33774](https://arxiv.org/abs/2611.33774) (2026).
