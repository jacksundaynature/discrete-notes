# The diagonal of a real matrix as an average of orthogonal conjugates

2027-01-03 (version 2). The changes are listed at the end.

> **Status.** AMR-2027-018, version 2. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session, which also contributed the proof of Proposition 7 ([CLA-019](../../reviews/CLA-019-claude-review-AMR-2027-018.md), a summary; Section 8); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Bourin and Lee [BL] proved that the diagonal part of every real $`d\times d`$ matrix is an average of $`\omega(d)`$ orthogonal conjugates, where $`\omega(d)`$ is the least power of two with $`\omega(d)\ge d`$, and asked for the least number, both for fixed orthogonal matrices (Question 4.8) and for orthogonal matrices that may depend on the matrix (Question 4.9). We found no published answer to either question. Theorem 1 answers both, in terms of orthogonal vectors with entries $`\pm1`$; the value is explicit wherever the relevant Hadamard matrix is known. The proof is short. Theorem 3 is a quick consequence of a published theorem (Fulton's real form of the Horn problem). Section 7 says what was searched and what was read only through summaries.
>
> **What rests on what.** Theorems 1 and 4 and Proposition 7 have complete elementary proofs here. Theorem 3 uses Horn's theorem and [Fu, Theorem 20]. The explicit values of $`h(d)`$ use known Hadamard matrices. No proof depends on a computation. In version 2, OpenAI Codex added a [Lean 4 proof](lean/Average.lean) covering the equivalence of (a)–(d) in Theorem 1. For each positive N the proof relates orthogonal sign vectors, fixed and matrix-dependent averages of orthogonal conjugates, and the single test matrix. It excludes the assertion about open sets, the least-number conclusion and all later results.

## Abstract

Let $`\Delta(X)`$ be the diagonal part of a real $`d\times d`$ matrix $`X`$. Bourin and Lee asked for the least number of orthogonal conjugates of $`X`$ whose average is $`\Delta(X)`$, and whether it is $`d`$ or the next power of two. We show that in the worst case it is the least $`N`$ for which there are $`d`$ mutually orthogonal vectors with entries $`\pm1`$ in $`\mathbb R^N`$, whether or not the orthogonal matrices may depend on $`X`$. So for $`d\ge3`$ it is a multiple of 4, it equals $`4\lceil d/4\rceil`$ whenever a Hadamard matrix of that order exists, and it is in general neither $`d`$ nor the next power of two: for $`d=9`$ it is 12. One explicit matrix for each $`d`$ is already a worst case, and for each smaller number the matrices that need more form a nonempty open set. The same numbers are needed if unequal weights are allowed, at least where the Hadamard matrix exists. In contrast, $`d`$ conjugates always suffice for real symmetric matrices, so that $`\omega(d)`$ can be replaced by $`d`$ in the results on majorization of [BL]; and for $`d\ne3`$ they suffice for all real matrices with constant diagonal. For $`d=3`$ the cyclic permutation matrix needs four.

## 1. Results

All matrices are real unless we say otherwise. An *orthogonal conjugate* of $`X`$ is $`UXU^{T}`$ with $`U`$ orthogonal. *Average* means the arithmetic mean, with equal weights. $`I`$ is the identity and $`J`$ the matrix with all entries 1.

For $`d\ge1`$ let $`h(d)`$ be the least $`N`$ such that there are $`d`$ mutually orthogonal vectors in $`\{1,-1\}^N`$; equivalently, the least number of rows of a matrix with entries $`\pm1`$ and $`d`$ orthogonal columns. Let
```math
X^*=\mathop{\mathrm{diag}}\nolimits(1,2,\dots,d)+K^*,\qquad K^*_{jk}=1\ (j<{}k),\quad K^*_{jk}=-1\ (j>k),\quad K^*_{jj}=0 .
```

**Theorem 1.** For $`d,N\ge1`$ the following are equivalent.

* (a) There are $`d`$ mutually orthogonal vectors in $`\{1,-1\}^N`$.
* (b) There are orthogonal $`U_1,\dots,U_N`$ with $`\Delta(X)=\frac1N\sum_iU_iXU_i^{T}`$ for every real $`d\times d`$ matrix $`X`$.
* (c) For every real $`d\times d`$ matrix $`X`$ there are orthogonal $`U_1,\dots,U_N`$, which may depend on $`X`$, with $`\Delta(X)=\frac1N\sum_iU_iXU_i^{T}`$.
* (d) There are orthogonal $`U_1,\dots,U_N`$ with $`\Delta(X^*)=\frac1N\sum_iU_iX^*U_i^{T}`$.

Hence the least number is $`h(d)`$ in Question 4.8 and also in Question 4.9 of [BL].

If (a) fails for $`N`$, the set of all $`X`$ for which $`\Delta(X)`$ is not an average of $`N`$ orthogonal conjugates of $`X`$ is open, and it contains $`X^*`$. So the exceptions are not confined to special matrices.

**Proposition 2.** $`h(1)=1`$ and $`h(2)=2`$. Let $`d\ge3`$. Then

* (a) $`h(d)`$ is a multiple of 4 and $`4\lceil d/4\rceil\le h(d)\le\omega(d)`$;
* (b) $`h(d)=4\lceil d/4\rceil`$ if there is a Hadamard matrix of order $`4\lceil d/4\rceil`$, and for $`4\mid d`$ only then; the equality holds for all $`d\ge3`$ if and only if the Hadamard conjecture is true;
* (c) $`h(d)/d\to1`$ for $`d\to\infty`$.

So $`h(d)=4,4,8,8,8,8,12,12,12,12,16,\dots`$ for $`d=3,4,5,\dots`$ In particular the least number is $`d`$ if and only if $`d\le2`$ or a Hadamard matrix of order $`d`$ exists; the first case in which it is not $`d`$ is $`d=3`$, and the first in which it is not $`\omega(d)`$ is $`d=9`$, with $`h(9)=12<16`$. By (c) the ratio to $`\omega(d)`$ comes close to 1/2 infinitely often. Hadamard matrices are known for all orders $`4k\le664`$ since 2005, and recent work has gone much further (Section 7): for all orders up to 2392 according to [EKLO]. In this range $`h(d)=4\lceil d/4\rceil`$.

The upper bound $`\omega(d)`$ of [BL] comes from a statement on symmetric matrices, and there the answer is different.

**Theorem 3.** Let $`A,B`$ be real symmetric $`d\times d`$ matrices such that $`A`$ is majorized by $`B`$. Then for every $`N\ge d`$ the matrix $`A`$ is an average of $`N`$ orthogonal conjugates of $`B`$. In particular $`\Delta(S)`$ is an average of $`d`$ orthogonal conjugates of $`S`$ for every real symmetric $`S`$. The number $`d`$ is optimal for each $`d`$.

Consequently $`\omega(d)`$ may be replaced by $`d`$ in Lemmas 4.2 and 4.3 and Corollaries 4.4, 4.5 and 4.6 of [BL] (Section 4).

**Theorem 4.** (a) Let $`d\ne3`$. For every real $`d\times d`$ matrix $`X`$ the matrix $`\frac{\mathop{\mathrm{tr}}\nolimits{}X}{d}I`$ is an average of $`d`$ orthogonal conjugates of $`X`$. In particular this holds for $`\Delta(X)`$ if $`X`$ has constant diagonal. The number $`d`$ is optimal.

(b) For the cyclic permutation matrix $`P`$ of order 3, $`0=\Delta(P)`$ is an average of $`N`$ orthogonal conjugates of $`P`$ if and only if there is a spherical 2-design with $`N`$ points on the sphere $`S^2`$, that is, if and only if $`N=4`$ or $`N\ge6`$.

So for $`d=3`$ there is already a matrix with zero diagonal for which $`d`$ conjugates do not suffice, while for larger $`d`$ every such matrix has a non-constant diagonal. This is why experiments with matrices of zero diagonal, which we made first, suggest wrongly that $`d=3`$ is the only exception.

## 2. Proof of Theorem 1

(a)⇒(b). Let $`\varepsilon`$ be an $`N\times d`$ matrix with entries $`\pm1`$ and orthogonal columns and $`U_i=\mathop{\mathrm{diag}}\nolimits(\varepsilon_{i1},\dots,\varepsilon_{id})`$. The entry $`(j,k)`$ of $`\sum_iU_iXU_i^{T}`$ is $`X_{jk}\sum_i\varepsilon_{ij}\varepsilon_{ik}`$, which is $`NX_{jj}`$ for $`j=k`$ and 0 otherwise. (b)⇒(c)⇒(d) is clear.

(d)⇒(a). Let $`S=\mathop{\mathrm{diag}}\nolimits(1,\dots,d)`$, so $`X^*=S+K^*`$ and $`\Delta(X^*)=S`$. The symmetric part of $`UX^*U^{T}`$ is $`USU^{T}`$ and its skew part is $`UK^*U^{T}`$. So (d) says
```math
\frac1N\sum_{i=1}^NU_iSU_i^{T}=S,\qquad \sum_{i=1}^NU_iK^*U_i^{T}=0. \qquad\text{(1)}
```
Let $`\|\cdot\|`$ be the Frobenius norm. It is strictly convex and $`\|U_iSU_i^{T}\|=\|S\|`$ for every $`i`$. A mean of vectors of norm $`\|S\|`$ has norm $`\|S\|`$ only if all these vectors are equal, so $`U_iSU_i^{T}=S`$ for every $`i`$. Thus $`U_i`$ commutes with $`S`$, which is diagonal with different diagonal entries, and so $`U_i`$ is diagonal. Being orthogonal it is $`\mathop{\mathrm{diag}}\nolimits(\varepsilon_{i1},\dots,\varepsilon_{id})`$ with $`\varepsilon_{ij}=\pm1`$. The entry $`(j,k)`$, $`j\ne k`$, of the second equation in (1) is $`K^*_{jk}\sum_i\varepsilon_{ij}\varepsilon_{ik}=0`$, and $`K^*_{jk}\ne0`$. So the $`d`$ columns of $`(\varepsilon_{ij})`$ are mutually orthogonal vectors in $`\{1,-1\}^N`$. ∎

*Openness.* The set of pairs $`(X,(U_i))`$ with $`\Delta(X)=\frac1N\sum_iU_iXU_i^{T}`$ is closed, and $`(U_i)`$ ranges over the compact set $`O(d)^N`$. So the projection to $`X`$ is closed, and its complement is open. It contains $`X^*`$ if (a) fails. ∎

*Remarks.* 1. The proof uses only that the symmetric part of $`X^*`$ is diagonal with different entries and that no entry of the skew part outside the diagonal is 0.

2. The argument also shows that in (b) and (d) the $`U_i`$ must be diagonal sign matrices. For (b) this is the uniqueness of Kraus operators up to a unitary change, applied to the map $`\Delta`$.

3. For $`d\ge3`$ every $`N`$ that works is a multiple of 4 (Section 3), so a number $`N>h(d)`$ with $`4\nmid N`$ fails for $`X^*`$.

4. For complex $`X`$ and unitary matrices $`d`$ conjugates always suffice, because $`\mathop{\mathrm{diag}}\nolimits(1,\zeta^i,\dots,\zeta^{(d-1)i})`$ with $`\zeta=e^{2\pi i/d}`$ can be used in place of sign matrices. This is known [Bh].

## 3. The numbers $`h(d)`$; arbitrary weights

*Proof of Proposition 2.* The values for $`d\le2`$ are clear. Let $`d\ge3`$ and let $`x,y,z\in\{1,-1\}^N`$ be mutually orthogonal. Then $`\sum_i(x_i+y_i)(x_i+z_i)=N`$, and each term is 0 or 4; so $`4\mid N`$. As $`N\ge d`$, this gives $`h(d)\ge4\lceil d/4\rceil`$. Any $`d`$ columns of a Hadamard matrix of order $`n\ge d`$ show $`h(d)\le n`$. With $`n=\omega(d)`$ (Sylvester) we get the upper bound in (a), and with $`n=4\lceil d/4\rceil`$ the first part of (b). If $`4\mid d`$ and $`h(d)=d`$, then a $`d\times d`$ sign matrix with orthogonal columns exists, which is a Hadamard matrix; this gives the rest of (b). (c) If $`q\equiv3\pmod4`$ is a prime, there is a Hadamard matrix of order $`q+1`$ (Paley). By the prime number theorem for arithmetic progressions, for every $`\eta>0`$ and all large $`d`$ there is such a $`q`$ between $`d`$ and $`(1+\eta)d`$. So $`d\le h(d)\le(1+\eta)d+1`$. ∎

**Weights.** Let $`s(d)`$ be the least $`N`$ such that for every real $`d\times d`$ matrix $`X`$ there are orthogonal $`U_i`$ and weights $`p_1,\dots,p_N>0`$ with sum 1, all depending on $`X`$, with $`\Delta(X)=\sum_ip_iU_iXU_i^{T}`$. The proof of Theorem 1 applies without change and shows that $`s(d)`$ is the least $`N`$ for which there are $`u_1,\dots,u_N\in\{1,-1\}^d`$ and $`p_i>0`$ with
```math
\sum_{i=1}^Np_iu_iu_i^{T}=I . \qquad\text{(2)}
```
(In the passage from $`N`$ to larger numbers a weight can be split, so here every $`N\ge s(d)`$ works.) Clearly $`d\le s(d)\le h(d)`$.

Weights do not help, at least where Hadamard matrices exist:

**Proposition 7.** $`s(d)\ge4\lceil d/4\rceil`$ for all $`d\ge3`$. So $`s(d)=h(d)=4\lceil d/4\rceil`$ if there is a Hadamard matrix of order $`4\lceil d/4\rceil`$.

*Proof.* If (2) holds with $`N=d`$, then the square matrix with rows $`\sqrt{p_i}\,u_i^{T}`$ has orthonormal columns. Then its rows are orthonormal too, so the $`u_i`$ are mutually orthogonal and $`h(d)=d`$. This gives $`s(3)\ge4`$; and $`s(4)\ge4`$ is clear. Deleting coordinates in (2) shows that $`s`$ does not decrease. So it is enough to show $`s(d)\ge d+3`$ for $`d\ge5`$, $`d\equiv1\pmod4`$.

Suppose that (2) holds with at most $`d+2`$ vectors for such a $`d`$. By splitting weights we may assume $`N=d+2`$ (the $`u_i`$ need not be different). Since $`d`$ is odd, we may replace some $`u_i`$ by $`-u_i`$ so that every $`u_i`$ has an even number of entries $`-1`$. Then $`u_i`$ and $`u_j`$ differ in an even number of places and $`u_i^{T}u_j\equiv d\equiv1\pmod4`$.

The $`N\times d`$ matrix with rows $`\sqrt{p_i}\,u_i^{T}`$ has orthonormal columns. We add two columns to get an orthogonal matrix and write the rows of the new part as $`\sqrt{p_i}\,w_i^{T}`$ with $`w_i\in\mathbb R^2`$. Let $`a_i=\|w_i\|^2`$. From the rows and the new columns we get
```math
p_i(d+a_i)=1,\qquad w_i^{T}w_j=-u_i^{T}u_j\in\{\dots,-5,-1,3,7,\dots\}\ (i\ne j),\qquad \sum_jp_jw_jw_j^{T}=I .
```
Hence $`a_i=\sum_jp_j(w_i^{T}w_j)^2\ge p_ia_i^2+1-p_i`$, that is, $`(a_i-1)\bigl(1-p_i(a_i+1)\bigr)\ge0`$. As $`p_i(a_i+1)=(a_i+1)/(a_i+d)<1`$, we get $`a_i\ge1`$ for every $`i`$.

If $`i\ne j`$ and $`a_i,a_j<3`$, then $`|w_i^{T}w_j|<3`$ and so $`w_i^{T}w_j=-1`$. In a plane there are at most three vectors with pairwise negative scalar products. So $`a_i<3`$ for at most three $`i`$, and
```math
1=\sum_ip_i=\sum_i\frac1{d+a_i}\le\frac3{d+1}+\frac{d-1}{d+3}=1+\frac3{d+1}-\frac4{d+3} .
```
This is less than 1 for $`d>5`$, a contradiction. For $`d=5`$ it is 1, so equality holds and three of the $`w_i`$ are unit vectors with pairwise scalar product $`-1`$, which is impossible. ∎

Equation (2) says that the coordinates of a random sign vector, equal to $`u_i`$ with probability $`p_i`$, are uncorrelated. Multiplying the vector by its first coordinate, we see that this is the same as $`d-1`$ pairwise independent fair random bits. So $`s(d)`$ is the least size of a probability space that carries $`d-1`$ pairwise independent fair bits, when its points may have different probabilities. That it is at least $`d`$, with equality (for uniform probabilities) exactly for Hadamard matrices, is known: see Gavinsky and Pudlák [GP], who attribute results of this kind to Lancaster (1965). We did not find the bound $`4\lceil d/4\rceil`$ for arbitrary probabilities, but it may be known. We do not know whether $`s(d)<h(d)`$ can happen if no Hadamard matrix of order $`4\lceil d/4\rceil`$ exists.

## 4. Symmetric matrices: proof of Theorem 3

Write $`\delta`$ and $`\lambda`$ for the vectors of eigenvalues of $`A`$ and $`B`$. Majorization means that $`\delta`$ is majorized by $`\lambda`$. By Horn's theorem [Ho] there is a real symmetric matrix $`B'`$ with eigenvalues $`\lambda`$ and diagonal $`\delta`$. Let $`N\ge d`$, $`\zeta=e^{2\pi i/N}`$ and $`W=\mathop{\mathrm{diag}}\nolimits(1,\zeta,\dots,\zeta^{d-1})`$. The numbers $`\zeta^{j-k}`$, $`0\le j\ne k<d`$, are $`N`$-th roots of unity different from 1, so
```math
\sum_{i=0}^{N-1}W^iB'W^{-i}=N\mathop{\mathrm{diag}}\nolimits(\delta).
```
This is a sum of $`N`$ complex Hermitian matrices, each with eigenvalues $`\lambda`$, and the eigenvalues of the sum are $`N\delta`$. By [Fu, Theorem 20] the eigenvalues that occur for Hermitian matrices $`A(1),\dots,A(m)`$ and their sum are the same as those that occur for real symmetric matrices. So there are real symmetric $`S_1,\dots,S_N`$, each with eigenvalues $`\lambda`$, such that $`C=\sum_iS_i`$ has the eigenvalues $`N\delta`$. (The case $`m=2`$ of the cited theorem is enough. Apply it to the partial sums of the Hermitian matrices, one step after the other, and conjugate each time such that the first summand is the real partial sum already found.) Now $`C=Q(NA)Q^{T}`$ for some orthogonal $`Q`$, and so $`A=\frac1N\sum_iQ^{T}S_iQ`$, where each $`Q^{T}S_iQ`$ is real symmetric with eigenvalues $`\lambda`$, that is, an orthogonal conjugate of $`B`$.

For $`\Delta(S)`$ recall that the diagonal of a symmetric matrix is majorized by its eigenvalues (Schur). For optimality let $`A=I=\Delta(J)`$ and $`B=J`$: an average of $`N`$ matrices of rank 1 has rank at most $`N`$, so $`N\ge d`$. ∎

The theorem that real symmetric matrices suffice also follows from the real convexity theorem of O'Shea and Sjamaar [OS]. The proof is not constructive; we do not know explicit $`S_i`$ in general. For $`\delta`$ constant, Section 5 gives them.

**Consequences for [BL].** Corollary 4.4 of [BL] is the statement of Theorem 3 with $`\omega(d)`$ in place of $`N`$, and Corollary 4.5, on $`\Phi(S)`$ for a positive linear map $`\Phi`$ that is unital and trace preserving, is the special case $`A=\Phi(S)`$ (here $`\Phi(S)`$ has to be real, as in [BL]). Lemmas 4.2 and 4.3 say that $`g(A)\le\frac1{\omega(d)}\sum_iU_ig(B)U_i^{T}`$ for real symmetric $`A,B`$ if $`A\prec_wB`$ and $`g`$ is convex and nondecreasing, or $`A\prec B`$ and $`g`$ is convex and monotone. In both cases $`g(A)\prec_wg(B)`$; for $`A\prec B`$ this holds for every convex $`g`$, monotone or not. If $`x\prec_wy`$ for real vectors, there is $`z`$ with $`x\le z`$ and $`z\prec y`$ [MOA, 5.A.9]. Applying this to the eigenvalues, in an orthonormal basis of eigenvectors of $`g(A)`$, we get a real symmetric $`C`$ with $`g(A)\le C`$ and $`C\prec g(B)`$, and Theorem 3 writes $`C`$ as an average of $`d`$ orthogonal conjugates of $`g(B)`$. In the same way Corollary 4.6, $`\bigvee_kA_k\le\frac1{\omega(d)}\sum_iU_i\{\sum_kA_k\}U_i^{T}`$ for real positive semidefinite $`A_k`$, implies $`\bigvee_kA_k\prec_w\sum_kA_k`$, and with Theorem 3 the number $`\omega(d)`$ becomes $`d`$.

## 5. Constant diagonal: proof of Theorem 4

**Lemma 5.** Let $`N\ge1`$ and let $`\mathbb R^d=E_1\oplus\dots\oplus E_m`$ be an orthogonal sum of lines and planes. Let $`V`$ be an orthogonal matrix that acts on each line as $`1`$ or $`-1`$ and on each plane as a rotation by an angle $`2\pi r/N`$, $`r\in\mathbb Z`$, $`0<r<N/2`$, such that $`V^N=I`$, the numbers $`r`$ of different planes are different, and at most one line has the eigenvalue $`1`$ and at most one $`-1`$. Let $`X`$ be a real $`d\times d`$ matrix such that $`e^{T}Xe=0`$ for a unit vector $`e`$ of each line, and $`e^{T}Xe+f^{T}Xf=0`$, $`e^{T}Xf=f^{T}Xe`$ for an orthonormal basis $`e,f`$ of each plane. Then $`\sum_{i=0}^{N-1}V^iXV^{-i}=0`$.

*Proof.* Let $`M`$ be the sum. As $`V^N=I`$, we have $`VMV^{-1}=M`$. The complexifications of the $`E_j`$ are sums of eigenspaces of $`V`$ for disjoint sets of eigenvalues, so $`M`$ maps each $`E_j`$ to itself. The compression of $`M`$ to $`E_j`$ is $`\sum_iV_j^iX_jV_j^{-i}`$, where $`V_j`$ and $`X_j`$ are the compressions of $`V`$ and $`X`$. On a line this is $`Ne^{T}Xe=0`$. On a plane it commutes with a rotation whose angle is not a multiple of $`\pi`$, so it is $`aI+bR`$, where $`R`$ is the rotation by $`\pi/2`$. By assumption $`X_j`$ is symmetric with trace 0; the sum has the same properties, so $`a=b=0`$. ∎

**Lemma 6.** Let $`S`$ be a symmetric and $`K`$ a skew real $`4\times4`$ matrix, $`\mathop{\mathrm{tr}}\nolimits{}S=0`$. Then $`\mathbb R^4`$ is the orthogonal sum of two planes, on each of which the quadratic form of $`S`$ has trace 0 and the form $`x^{T}Ky`$ vanishes.

*Proof.* There is an orthonormal basis $`f_1,\dots,f_4`$ such that $`f_a^{T}Kf_b=0`$ unless $`\{a,b\}`$ is $`\{1,2\}`$ or $`\{3,4\}`$. For real $`t`$ let $`P_t`$ be the plane with the orthonormal basis
```math
\cos t\,f_1+\sin t\,f_2,\qquad \cos t\,f_3+\sin t\,f_4 .
```
The form $`x^{T}Ky`$ vanishes on $`P_t`$ for every $`t`$, and the orthogonal complement of $`P_t`$ is $`P_{t+\pi/2}`$. Let $`q(t)`$ be the trace of the quadratic form of $`S`$ on $`P_t`$. Then $`q(t)+q(t+\pi/2)=\mathop{\mathrm{tr}}\nolimits{}S=0`$. So the continuous function $`q`$ has a zero $`t_0`$, and $`P_{t_0},P_{t_0+\pi/2}`$ are the required planes. ∎

**Proof of Theorem 4 (a).** Subtracting a multiple of $`I`$ we may assume $`\mathop{\mathrm{tr}}\nolimits{}X=0`$. Let $`X=S+K`$ with $`S`$ symmetric and $`K`$ skew. There is an orthonormal basis $`g_1,\dots,g_d`$ with $`g_a^{T}Sg_a=0`$ for all $`a`$ (Horn's theorem for the zero vector, or plane rotations one after the other). For $`d=1`$ there is nothing to prove, and for $`d=2`$ we take $`N=2`$, the two lines spanned by $`g_1,g_2`$ and $`V`$ with the eigenvalues $`1,-1`$.

*A decomposition.* Let $`n\ge4`$ be even and $`g_1,\dots,g_n`$ orthonormal vectors with $`g_a^{T}Sg_a=0`$. We claim that their span is an orthogonal sum of $`n/2`$ planes on each of which $`S`$ has trace 0 and $`x^{T}Ky`$ vanishes. For $`n=4`$ this is Lemma 6, applied to the compressions of $`S`$ and $`K`$ to the span. Let $`n\ge6`$. Lemma 6 for the span of $`g_1,\dots,g_4`$ gives two planes $`P,P'`$. We keep $`P`$. In $`P'`$ there is an orthonormal basis $`g_3',g_4'`$ with $`g_a'^{T}Sg_a'=0`$, because $`S`$ has trace 0 on $`P'`$. We continue with the $`n-2`$ vectors $`g_3',g_4',g_5,\dots,g_n`$.

*Odd $`d\ge5`$.* Take the line spanned by $`g_d`$, and decompose the span of $`g_1,\dots,g_{d-1}`$ into $`(d-1)/2`$ planes as above. Let $`N=d`$ and let $`V`$ be 1 on the line and the rotation by $`2\pi r/d`$ on the $`r`$-th plane, $`1\le r\le(d-1)/2`$. Lemma 5 gives $`\sum_iV^iXV^{-i}=0`$.

*Even $`d\ge4`$.* Decompose $`\mathbb R^d`$ into $`d/2`$ planes and split the last plane into two lines spanned by orthonormal vectors $`e,f`$ with $`e^{T}Se=f^{T}Sf=0`$. Let $`N=d`$ and let $`V`$ be $`1`$ and $`-1`$ on the two lines and the rotation by $`2\pi r/d`$ on the $`r`$-th of the remaining planes, $`1\le r\le d/2-1`$. Again Lemma 5 applies.

*Optimality.* For $`X=J`$ the average has to be $`I`$, of rank $`d`$, and $`J`$ has rank 1. ∎

For $`d=3`$ the same method would need a plane on which $`x^{T}Ky`$ vanishes and $`S`$ has trace 0. For $`K\ne0`$ such a plane contains the axis of $`K`$. For the cyclic permutation matrix $`P`$ no plane has both properties.

**Proof of Theorem 4 (b).** $`P`$ is the rotation by $`\pm120^\circ`$ about the unit vector $`s=(1,1,1)^{T}/\sqrt3`$, so
```math
P=-\tfrac12I+\tfrac32\,ss^{T}+\tfrac{\sqrt3}2[\pm s]_\times ,
```
where $`[v]_\times y=v\times y`$. Since $`(-U)P(-U)^{T}=UPU^{T}`$, we may assume that the $`U_i`$ are rotations. Let $`p_i=U_is`$. Then $`U_iPU_i^{T}`$ is given by the same formula with $`p_i`$ for $`s`$. Separating symmetric and skew parts,
```math
\sum_{i=1}^NU_iPU_i^{T}=0\iff \sum_ip_i=0\ \text{ and }\ \sum_ip_ip_i^{T}=\tfrac N3I . \qquad\text{(3)}
```
The right side says exactly that the points $`p_1,\dots,p_N`$ of $`S^2`$ (repetitions allowed) form a spherical 2-design, and every unit vector is $`Us`$ for some rotation $`U`$.

Here we allow repeated points; Mimura [Mi] proved the corresponding statement for sets of points and for spheres of all dimensions. For completeness we give the short argument for $`S^2`$.

*$`N\le3`$.* The vectors $`p_i`$ have sum 0, so they span a space of dimension at most 2 and $`\sum_ip_ip_i^{T}`$ has rank at most 2. So (3) is impossible.

*$`N=5`$.* Suppose (3) holds. The $`5\times4`$ matrix $`B`$ with the rows $`(1,\sqrt3\,p_i^{T})`$ has $`B^{T}B=5I`$. So $`\frac15BB^{T}=I-cc^{T}`$ for a unit vector $`c\in\mathbb R^5`$. The diagonal entries give $`\frac45=1-c_i^2`$, so $`c_i=\pm1/\sqrt5`$. The others give $`1+3p_i^{T}p_j=-5c_ic_j`$, so $`p_i^{T}p_j=-\frac23`$ if $`c_i=c_j`$. Among five signs three are equal, and for these $`\|p_i+p_j+p_k\|^2=3-4<0`$, a contradiction.

*$`N=4`$ and $`N\ge6`$.* A regular triangle at height $`z`$, that is, three points $`(\sqrt{1-z^2}\cos\theta,\sqrt{1-z^2}\sin\theta,z)`$ with $`\theta`$ in steps of $`120^\circ`$, contributes $`3z`$ to the third coordinate of $`\sum p_i`$, 0 to the others, and $`\mathop{\mathrm{diag}}\nolimits(\frac32(1-z^2),\frac32(1-z^2),3z^2)`$ to $`\sum p_ip_i^{T}`$. So a union of such triangles and points $`(0,0,\pm1)`$ satisfies (3) if the third coordinates have sum 0 and sum of squares $`N/3`$. This holds for: $`N=4`$, the point $`(0,0,1)`$ and $`z=-\frac13`$; $`N=6`$, $`z=\pm1/\sqrt3`$; $`N=7`$, the point $`(0,0,1)`$ and the two roots of $`z^2+\frac z3-\frac16=0`$; $`N=9`$, $`z=0,\pm1/\sqrt2`$. Unions of solutions are solutions, so adding solutions with $`N=4`$ we get $`N=8`$ and all $`N\ge6`$. ∎

## 6. Computations

`programs/exact.py` uses integers and fractions only. It (A) finds by exhaustive search the largest number of mutually orthogonal vectors in $`\{1,-1\}^N`$ for $`N\le8`$: 1, 2, 1, 4, 1, 2, 1, 8, which confirms $`h(d)`$ for $`d\le8`$; (B) builds sign matrices with $`h(d)`$ rows for $`d\le24`$ and checks the identity of Theorem 1 (b) on random integer matrices; (C) checks the case $`d=5`$ of Proposition 7 in another way: if (2) has a solution with at most 7 vectors that are different up to sign, then it has one whose support is minimal, and for a minimal support the homogeneous system $`\sum_ip_iu_{ij}u_{ik}=0`$ ($`j<k`$) has a one-dimensional solution space. Changing the signs of vectors and of coordinates we may assume that all first coordinates are 1 and that $`(1,1,1,1,1)`$ is in the support. The program goes through all such subsets of the 16 vectors with at most 8 elements. None with at most 7 elements has a positive solution; 5 with 8 elements do, all with equal weights. (D) checks Theorem 4 (b) for $`N=4`$ with the matrices of Theorem 1.

`programs/constdiag.py` carries out the construction of Theorem 4 (a) in floating point for $`d=2`$ and $`4\le d\le14`$ with 33 matrices for each $`d`$; the errors are below $`10^{-11}`$. It also checks the solutions of (3) for $`4\le N\le30`$, $`N\ne5`$.

`programs/numeric.py`, which is not part of the default run of `run_checks.sh`, contains experiments with a least-squares solver. They are not evidence for any theorem; we report them because they show what is typical and where such experiments mislead.

* For 6 random symmetric matrices for each of $`d=3,5,6,7`$ the solver found $`d`$ conjugates (residual below $`10^{-11}`$), in agreement with Theorem 3.
* For 20 matrices with independent Gaussian entries it found $`d`$ conjugates in 14 of 20 cases for $`d=3`$, and in all cases for $`d=5`$ and $`d=6`$. So a random matrix does not show that $`h(5)=h(6)=8`$.
* For $`X^*`$ it found no solution in 20 starts with $`N=4`$, $`d=3`$ or with $`N=8`$, $`d=5`$, although solutions exist by Theorem 1. The solutions are isolated and can be hard to find, so a failed search proves nothing.

## 7. Related work and what was searched

**The source.** We read Section 4 of [BL] (version 2 of 18 June 2026, the newest version on 2 January 2027) on the arXiv page. Question 4.8 asks for the smallest $`\varphi(d)`$ such that there are orthogonal matrices $`U_i`$ with $`\Delta(X)=\frac1{\varphi(d)}\sum_iU_iXU_i^*`$ for every real $`X`$ and whether $`\varphi(d)=d`$ or $`\varphi(d)=\omega(d)`$; Question 4.9 is the same with $`U_i`$ that may depend on $`X`$. The questions are introduced as asking whether the number $`\omega(d)`$ for averages over orthogonal orbits is optimal. For general real $`X`$ the answer is Theorem 1, for the symmetric matrices of their Corollary 4.4 it is Theorem 3.

**Sign matrices.** That sign matrices with orthogonal columns remove the off-diagonal part is well known, for example in the decoupling of spins in quantum computing [Le], where Hadamard matrices are used in the same way. Implication (a)⇒(b) and the observation that (b) forces sign matrices are therefore not surprising. The new point is (d)⇒(a), which settles Question 4.9.

**Hadamard matrices.** Order 668 was for a long time the smallest open order. According to summaries of [EKLO] that we read, matrices of order 668 and of eleven more open orders below 2000 were announced in August 2026, and 2396 was the smallest open order in the version we saw; a public list of bounds reports further progress up to 3448 in December 2026. We did not check any of these matrices. None of our theorems depends on them.

**Searches.** On 2 January 2027 we made four web searches for an answer to the two questions, for averages of orthogonal conjugates with Hadamard or sign matrices, and for the real symmetric case of Theorem 3, and one on pairwise independent bits for Proposition 7, after about seven searches by two earlier sessions. We found no statement of Theorem 1, Theorem 3, Theorem 4 (a) or Proposition 7. A later paper on related subjects, arXiv:2609.39659, does not treat real matrices or the two questions, according to a summary. We read [BL, Section 4] directly; [Fu, Section 10.7], [EKLO], [GP] and the statement of Mimura's theorem (as quoted in arXiv:1512.02991) only through automatic summaries with short quotations; [Bh], [Ho], [Le], [MOA] and [OS] are cited from general knowledge and were not opened. The results may be known to specialists.

**Open.** (1) Which $`X`$ need more than $`d`$ conjugates? Theorems 3 and 4 give two classes that do not. (2) Is $`s(d)=h(d)`$ for all $`d`$ (Section 3)? By Proposition 7 this is open only where no Hadamard matrix of order $`4\lceil d/4\rceil`$ is known. (3) Are there explicit matrices for Theorem 3?

## 8. Review

One separate Anthropic Claude session read the first draft. It had no access to the session that wrote it or to the web, and was told that the draft might be wrong. So it did not check any statement about the literature, and it did not check the theorem quoted from [Fu]. It went through every proof line by line and found no wrong theorem, lemma or proposition. Before reading our programs it wrote its own, which confirmed $`h(d)`$ for $`d\le8`$, the value $`s(5)=8`$, identity (3), and the construction of Theorem 4 (a) for $`d=1,2,4,\dots,13,17,20`$; for Theorem 3 it found solutions numerically for random matrices $`\Delta(S)`$ with $`3\le d\le6`$.

It suggested several changes, which were made: in the draft the lower bound for $`s(d)`$ was only computed for $`d=5`$, and the reviewer supplied the proof of Proposition 7; it also gave the explicit solutions for $`N\ge6`$ in Theorem 4 (b) and the reduction to two summands in Section 4. The author session checked these additions, but the changed text was not reviewed again. No human has checked anything.

## References

* [Bh] R. Bhatia, Pinching, trimming, truncating, and averaging of matrices, Amer. Math. Monthly 107 (2000), 602–608.
* [BL] J.-C. Bourin, E.-Y. Lee, Averages over matrix unitary orbits and spectral order, arXiv:2606.15624v2 (2026).
* [EKLO] R. Egan, I. S. Kotsireas, S. London, P. Ó Catháin, Recent progress in the construction of Hadamard matrices, arXiv:2610.27175 (2026).
* [Fu] W. Fulton, Eigenvalues, invariant factors, highest weights, and Schubert calculus, Bull. Amer. Math. Soc. 37 (2000), 209–249; arXiv:math/9908012.
* [GP] D. Gavinsky, P. Pudlák, On the joint entropy of d-wise-independent variables, Comment. Math. Univ. Carolin. 57 (2016), 333–343; arXiv:1503.08154.
* [Ho] A. Horn, Doubly stochastic matrices and the diagonal of a rotation matrix, Amer. J. Math. 76 (1954), 620–630.
* [Le] D. W. Leung, Simulation and reversal of n-qubit Hamiltonians using Hadamard matrices, arXiv:quant-ph/0107041.
* [Mi] Y. Mimura, A construction of spherical 2-design, Graphs Combin. 6 (1990), 369–372.
* [MOA] A. W. Marshall, I. Olkin, B. C. Arnold, Inequalities: theory of majorization and its applications, 2nd ed., Springer, 2011.
* [OS] L. O'Shea, R. Sjamaar, Moment maps and Riemannian symmetric pairs, Math. Ann. 317 (2000), 415–457; arXiv:math/9902059.

## Changes

- 2027-01-02 (version 1). First version.
- 2027-01-03 (version 2). Added a Lean proof covering the equivalence of (a)–(d) in Theorem 1 and instructions for checking it. The mathematical statements and written proofs are unchanged.
