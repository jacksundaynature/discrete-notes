# Determinants of sparse 0-1 matrices: the projective-plane bound at every density

2026-12-24 (version 1)

> **Status.** AMR-2026-022. Written by an AI system (Anthropic Claude), with contributions by a second AI system (OpenAI Codex) that are marked in the text. Codex reviewed the proofs in three rounds: a first draft (report [ANS-404](../../reviews/ANS-404-codex-sparse-det.md)), Theorem 1 (report [ANS-417](../../reviews/ANS-417-codex-allk.md)) and the paper (report [ANS-422](../../reviews/ANS-422-codex-det-paper.md)). The last report found the requested arguments correct. After it, the endpoint estimate in Section 3.3, the comparison with Hu and Zuo, and Section 7 were changed as it suggested, and the equality cases were formalised; these changes were not sent to a further review. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 1 says what was searched.

## Abstract

For an integer k ≥ 2 put N = k² − k + 1 and

```text
C_k = (1/N) · log( k (k−1)^{(k²−k)/2} ).
```

If a projective plane of order k−1 exists, e^{N C_k} is the absolute determinant of its incidence matrix. We prove that for every k ≥ 8 an n × n matrix with entries in {0,1} and at most kn ones satisfies |det A| ≤ e^{n C_k}, with equality only for direct sums of incidence matrices of projective planes of order k−1. The proof is by hand and uses no numerical certificate. For 3 ≤ k ≤ 14 the same statement was proved earlier by Tripodo, with a computer-assisted certificate, and for k = 2 the inequality is due to Araujo, Balogh and Wang; so the inequality holds for every k ≥ 2. We also give a short proof for matrices whose row sums all equal k, with arbitrary column sums, which covers all k ≥ 2 at once. As a consequence, whenever a projective plane of order k−1 exists, the largest determinant M_R(n,k) of an n × n binary matrix with all row sums k satisfies lim M_R(n,k)^{1/n} = e^{C_k}, which answers a question of Scheinerman for those k. The two inequalities and their equality cases are formalised in Lean 4.

## 1. Introduction

**Notation.** All logarithms are natural. A *binary* matrix has entries in {0,1}. Row sums are r_i, column sums are c_j, and t is the total number of ones. For k ≥ 2 we fix

```text
q = k − 1, N = k² − k + 1 = q² + q + 1, L = log(k²/q),
C = C_k = (log q + L/N)/2,
γ = (N/q − L)/N², b = 1/q + 2γq, a = log q − 1 − γq².
```

The two expressions for C_k agree because log k = (L + log q)/2 and k² − k = N − 1. Since k²/q = 1 + N/q and log(1+x) < x, we have γ > 0. The symbol J is the all-ones matrix.

**The extremal examples.** The incidence matrix B of a projective plane of order q is N × N, has all row and column sums k, and satisfies BBᵀ = qI + J. The eigenvalues are k² (once) and q (N−1 times), so |det B| = k q^{(N−1)/2} = e^{N C_k}. For k = 2 there is no projective plane of order 1 in the usual definition; the 3 × 3 matrix J₃ − I₃ plays its role (BBᵀ = I + J, |det| = 2). We call these matrices *plane blocks of density k*, with that convention for k = 2.

**Results.** Theorems 1, 2 and 3 are proved in this paper (label: proof); only Theorem 3 for M_T with k ≤ 7 uses bounds from the literature. The inequalities and the equality cases for t ≤ kn are also checked in Lean (Section 7).

> **Theorem 1 (bounded number of ones).** Let k ≥ 8 and s = (k−1)(γ + 1/(2k²)). Every n × n binary matrix A with t ones satisfies
> ```text
> |det A| ≤ exp( n C_k + s (t − kn) ).
> ```
> In particular |det A| ≤ e^{n C_k} if t ≤ kn. Equality in either bound (for the second, among matrices with t ≤ kn) holds exactly when, up to permutations of rows and columns, A is a direct sum of plane blocks of density k.

> **Theorem 2 (fixed row sums).** Let k ≥ 2. Every n × n binary matrix with all row sums equal to k, and arbitrary column sums, satisfies |det A| ≤ e^{n C_k}. Equality holds exactly for direct sums of plane blocks of density k, up to permutations.

> **Theorem 3 (growth rate).** Suppose a plane block of density k exists; this is so for k = 2 and whenever k−1 is a prime power. Let M_R(n,k) be the maximum of |det A| over n × n binary matrices with all row sums k, and M_T(n,k) the maximum over those with exactly kn ones. Then M_R(n,k)^{1/n} and M_T(n,k)^{1/n} both converge to e^{C_k} as n → ∞, along all n.

**What was known, and how the results overlap.**

| Range | Bound e^{nC_k} for t ≤ kn | Source |
|---|---|---|
| k = 2 | yes (2^{n/3}) | Araujo–Balogh–Wang [ABW]; for at most two ones per row already Bruhn–Rautenbach [BR, Prop. 5] |
| k = 3 | yes (24^{n/7}) | manuscripts of Tripodo [T] and Iyer [I]; conjectured in [BR], recorded as Conjecture 1 in [ABW] |
| 3 ≤ k ≤ 14 | yes, with the equality cases | Tripodo [T], Theorem 1 and Corollary 2 |
| k = 16 | [T] mentions a separate proof; not seen by us | – |
| k ≥ 8 | yes, with the equality cases | Theorem 1 |

* **Tripodo's paper is the closest prior work.** It proves an inequality of the form of Theorem 1, for every number of ones and with its own slope, for 3 ≤ k ≤ 14. Its Section 8 states that density 15 and an all-density theorem are not proved there, and that **density 16 has a separate proof**, using additional spectral terms and local resource allocation. We could not find that companion text, so we do not know its exact statement; the case k = 16 of Theorem 1 may overlap with it.
* **What is shared with [T], and what is different.** The framework is common to both proofs and is not a contribution of this paper: degree normalisation, the quadratic Hermite majorant of the logarithm, the trace estimates, tangent lines, and the distribution over the ones of the matrix. The difference is in two points: the weights given to rows and columns of low degree (Section 4), and a uniform analytic proof of the inequality for each one of the matrix, in place of finite certificates and cofactor expansion. For 8 ≤ k ≤ 14, Theorem 1 therefore only gives another proof of a bound already in [T].
* **Theorem 2 is a special case** of Theorem 1 for k ≥ 8 and of Tripodo's corollary for 3 ≤ k ≤ 14. We state it separately because its proof is short and uniform in k. It also follows quickly from an inequality inside Tripodo's proof (Section 3.3), although that paper does not state it.
* **If all row and all column sums equal k**, the bound is the "spectral lemma" of Iyer's manuscript [I], for which that manuscript claims no novelty.
* **Ryser [R]** proved |det A| ≤ k(k−λ)^{(n−1)/2} with λ = k(k−1)/(n−1), for t = kn and 0 < λ < k < n. For the same density k this equals e^{nC_k} at n = N, is stronger for k < n < N and is weaker for n > N (Section 6). Gasper's bound for real matrices with given entry sum and square sum reduces to Ryser's bound for binary matrices with more than n ones; see Sigg [Si, Section 4.4].
* **Scheinerman [S]** proved M_T(n,k) ≤ c_kⁿ with c_k = (k²−1)^{(k−1)/(4k)} k^{1/(2k)} and asked in Section 9 for lim sup M_R(n,k)^{1/n}. **Semonsen [Se]** improved the bounds for fixed row sums by linear programming. As k → ∞, e^{C_k}/√k = 1 − 1/(2k) + O(k^{−2} log k), while c_k/√k = 1 − O(k^{−2}).
* **Hu and Zuo [HZ, Theorem 4]** give an unrestricted edge-count determinant bound. At t ≤ kn, its base is 2^{(k−1)/3} for 2 ≤ k < 5, and 2^{4/3} b₀^{k−5} for k ≥ 5, where b₀ > 1 and b₀⁴ = b₀ + 1. This matches the triangle constant at k = 2 but exceeds e^{C_k} for every k ≥ 3 (Section 6). We have not read the paper itself: the statement was taken by Codex from excerpts in a search index of the publisher's page, and a later search by Claude did not show them again.
* Shitov (Linear Algebra Appl. 554 (2018), 49–50) proved |det A| ≤ 3^{(t−n)/4} for t ≥ n. We have not read this paper and cite it through [T].
* Li, Lin and Rodman [LLR] study matrices with all row and column sums equal to k, a smaller class than in Theorem 2. The upper bounds they list are bounds of Hadamard type that do not depend on k, and Ryser's bound.

On 24 December 2026 we searched arXiv, GitHub, MathOverflow and the web, and read the papers above except where stated. Within these sources we did not find Theorem 1 for all k ≥ 15, a proof without certificates for all k ≥ 8, or Theorem 2 stated for all k. The search was not exhaustive, and we make no claim of priority; for density 16 see the remark on [T] above. In particular we could not obtain Fallat's 1996 thesis or Fallat–van den Driessche (1997).

## 2. The spectral inequality

**Lemma 1.** Let p(x) = a + bx − γx². Then log x ≤ p(x) for 0 < x ≤ k², with equality exactly at x = q and x = k².

*Proof.* The coefficients are chosen so that p(q) = log q, p′(q) = 1/q and p(k²) = log k². By the Hermite remainder formula, for x > 0 different from q and k² there is ξ > 0 with log x − p(x) = (1/(3ξ³)) (x−q)²(x−k²), which is negative for x < k². ∎

**Lemma 2.** a + bk − γ(2k² − k) = 2C_k.

*Proof.* Let X take the value k² with probability 1/N and q with probability (N−1)/N. Then E X = k and E X² = 2k² − k, and p = log at both values. So the left side is E log X = (2 log k + (N−1) log q)/N = 2C_k. ∎

**Lemma 3.** Let A be a nonsingular binary matrix. Let x_i, y_j > 0 satisfy x_i ≤ k/r_i and y_j ≤ k/c_j. Put X = diag(x_i), Y = diag(y_j), M = X^{1/2} A Y Aᵀ X^{1/2} and z_ij = x_i y_j. Then

1. all eigenvalues of M lie in (0, k²];
2. tr M = Σ z_ij, where all sums run over the positions (i,j) with A_ij = 1;
3. tr M² ≥ Σ_i P_i² + Σ_j Q_j² − Σ z_ij², where P_i = Σ_{j: A_ij=1} z_ij and Q_j = Σ_{i: A_ij=1} z_ij.

*Proof.* (1) M = EEᵀ with E = X^{1/2} A Y^{1/2}. The entries satisfy 0 ≤ E_ij ≤ k A_ij/√(r_i c_j) =: E°_ij. By Cauchy–Schwarz, (Σ_j E°_ij v_j)² ≤ k² (Σ_j A_ij/r_i)(Σ_j A_ij v_j²/c_j) = k² Σ_j A_ij v_j²/c_j. Summing over i gives ‖E°v‖² ≤ k²‖v‖². The norm of a nonnegative matrix does not decrease when entries increase, so ‖E‖ ≤ k. M is positive definite because A is nonsingular.

(2) M_ii = P_i. (3) For i ≠ h, M_ih² = x_i x_h (Σ_j A_ij A_hj y_j)² ≥ x_i x_h Σ_j A_ij A_hj y_j². Summing over all ordered pairs i ≠ h gives Σ_j (Q_j² − Σ_{i: A_ij=1} z_ij²). Add Σ_i P_i². ∎

Since det M = (det A)² Π x_i Π y_j, the three lemmas and γ > 0 give the basic inequality

```text
2 log|det A| ≤ an − Σ_i log x_i − Σ_j log y_j + b Σ z_ij − γ ( Σ_i P_i² + Σ_j Q_j² − Σ z_ij² ).  (1)
```

## 3. Fixed row sums

### 3.1. Proof of the inequality in Theorem 2

We may assume det A ≠ 0. All r_i = k. Take x_i = 1 and y_j = u_j := k/c_j in (1). Then 0 < u_j ≤ k, and Σ_j 1/u_j = (Σ c_j)/k = n. Moreover

* Σ z_ij = Σ_j c_j u_j = kn, so Σ_i P_i = kn and Σ_i P_i² ≥ nk²;
* Q_j = c_j u_j = k;
* Σ z_ij² = Σ_j c_j u_j² = k Σ_j u_j.

With β = kγ, (1) and Lemma 2 give

```text
2 log|det A| ≤ n(a + bk − 2γk²) − Σ log u_j + β Σ u_j = 2nC_k + Σ_j [ −log u_j + β(u_j − 1) ].
```

Because Σ_j (1/u_j − 1) = 0, we may subtract (1−β)(1/u_j − 1) from each bracket. Hence

```text
2 log|det A| ≤ 2nC_k − Σ_j g(u_j), g(u) = log u − β(u−1) + (1−β)(1/u − 1).  (2)
```

**Lemma 4.** g(u) ≥ 0 on (0, k], with equality only at u = 1.

*Proof.* We have g(1) = 0 and g′(u) = −(u−1)(βu − (1−β))/u².

First, 0 < β < 1/2. For k ≥ 3, since L > 0, β < k/(qN) ≤ 3/14. For k = 2, β = 2/3 − (4/9) log 2, and log 2 > 2(1/3 + 1/81) = 56/81 gives β < 1/2.

So g decreases on (0,1], increases from 1 to (1−β)/β > 1, and decreases afterwards. It is therefore enough that g(k) > 0.

For k = 2, g(2) = (11/9) log 2 − 5/6 > 0, because 56/81 > 15/22.

For k ≥ 3, g(k) = log k − 1 + 1/k − β(k − 2 + 1/k), and k − 2 + 1/k = q²/k. With β < k/(qN) this gives g(k) > log k − 1 + 1/k − q/N. Here 1/k − q/N = 1/(kN) > 0, because N − kq = 1, and log k ≥ log 3 > 1. ∎

This proves |det A| ≤ e^{nC_k}.

### 3.2. Equality

Suppose equality holds. Then all u_j = 1, so all row and column sums are k, and M = AAᵀ. Equality in Lemma 1 forces the eigenvalues of AAᵀ to lie in {q, k²}.

Split A into the connected components of its bipartite graph. A component has as many rows as columns, because its ones can be counted either way. Let B be a component, of size m. BBᵀ is nonnegative and irreducible with row sums k², so k² is a simple eigenvalue with eigenvector **1**. Hence BBᵀ = qI + ((k²−q)/m) J = qI + (N/m) J. Comparing diagonal entries, k = q + N/m, so m = N and BBᵀ = qI + J. As B is invertible and commutes with J in the sense BJ = JB = kJ, also BᵀB = B^{−1}(qI+J)B = qI + J. So any two rows meet in exactly one column and any two columns in exactly one row. For k ≥ 3 this is the incidence matrix of a projective plane of order q. For k = 2, N = 3 and B is J₃ − I₃ up to permutations.

Conversely a direct sum of plane blocks has |det A| = e^{nC_k} by Section 1. ∎

### 3.3. Relation to Tripodo's proof

Section 3 of [T] derives, by the same steps, an inequality

```text
log|det A| ≤ nC_k + α(t − kn) − ½( Σ_i Δ(r_i, ū_i) + Σ_j Δ(c_j, w̄_j) ),
```

where ū_i is the mean of 1/c_j over the ones of row i, w̄_j is the mean of 1/r_i over the ones of column j, and Δ is an explicit "deficit". The restriction k ≤ 14 is not used up to that point. If all r_i = k, then w̄_j = 1/k. A direct computation gives Δ(k, ū) = γk⁴(ū − 1/k)² ≥ 0, and with u = k/c

```text
Δ(c, 1/k) = g(u) − (β/2)(1−u)².
```

For k ≥ 3 this is nonnegative on (0,k], so Theorem 2 for k ≥ 3 follows from that inequality too. To see this put x = 1/u = c/k ∈ [1/k, ∞) and φ(x) = (1−β)(x−1) − log x + (β/2)(1 − x^{−2}). Then φ is the right side above, and

```text
φ′(x) = (x−1)((1−β)x² − βx − β)/x³.
```

As β < 1/3, the quadratic factor is positive for x ≥ 1 and has one positive root, which is less than 1. So φ on [1/k, ∞) is at least min(φ(1), φ(1/k)), and φ(1) = 0. Finally

```text
φ(1/k) = log k − 1 + 1/k − β( (k²−1)/2 − 1 + 1/k ).
```

For k ≥ 5, β < k/(qN) bounds the last term by k(k+1)/(2N) ≤ 5/7, and log k − 1 + 1/k ≥ log 5 − 4/5 > 5/7. (The last inequality follows from log 5 > 53/35, which the estimate below gives.) For k = 3 and k = 4,

```text
φ(1/3) = log 3 + (10/49) log(9/2) − 29/21,
φ(1/4) = log 4 + (27/169) log(16/3) − 75/52.
```

For t > 1 put z = (t−1)/(t+1). All terms of the expansion log t = 2(z + z³/3 + z⁵/5 + …) are positive, so

```text
log t > 2( z + z³/3 + z⁵/5 ).
```

Substitution of t = 3, 9/2 and of t = 4, 16/3 gives

```text
φ(1/3) > 234511/12884080 > 0,
φ(1/4) > 30195749331/154756187500 > 0.
```

(These exact estimates for k = 3, 4, 5 are due to Codex, in the internal review ANS-422; they replace decimal values in an earlier draft.) For k = 2 one has φ(1/2) = −0.165…, so there the exact term Σ z_ij² used in Section 3.1 is needed; [T] replaces it by an upper bound.

## 4. Bounded number of ones: proof of Theorem 1

Let k ≥ 8 and assume det A ≠ 0, so all r_i, c_j ≥ 1.

**The weights.** For integers r ≥ 1 define w_r > 0 by

```text
w_r² = (k+1)/r if r < k, w_r = k/r if r ≥ k.
```

For r ≤ k−1 we have (k+1)r ≤ k² − 1, so w_r ≤ k/r for all r. The sequence w_r is strictly decreasing and w_k = 1. We apply (1) with x_i = w_{r_i}, y_j = w_{c_j}. (With the plain choice w_r = k/r, the edge inequality used below fails at k = 15; see Section 5.)

**Reduction to pairs of degrees.** Put τ_r = r w_r². From P² ≥ 2τP − τ², applied to every row and column, and by distributing every term over the ones of the matrix, (1) gives

```text
2( log|det A| − nC − s(t − kn) ) ≤ Σ_{A_ij=1} G(r_i, c_j),  (3)
```

```text
G(r,c) = h(r) + h(c) + (b − 2γ(τ_r + τ_c)) w_r w_c + γ w_r² w_c² − 2s,
h(r) = ( −log w_r + a/2 − C + sk + γτ_r² )/r.
```

It remains to prove G(r,c) ≤ 0 for all r, c ≥ 1, with equality only for r = c = k.

**Bounds for γ.** Since L > 0, γ < 1/(qN). For x ≥ 3 we have log(1+x) ≤ x/2: the difference x/2 − log(1+x) is increasing for x ≥ 1, and log 4 = 2 log 2 < 3/2, because the trapezoidal rule for the convex function 1/y on [1,2] gives log 2 < 3/4. With x = N/q = k + 1/q this gives L ≤ N/(2q), so γ ≥ 1/(2qN).

### 4.1. Step 1: the diagonal

Let Φ(r) = r G(r,r) and z = w_r². By 2C = log q + 1/q − γN (Lemma 2 rearranged) and 2s = q/k² + 2qγ,

```text
Φ(r) = (rz − k)/q − log z + γ( k + 2qrz − (2r−1) r z² ) − 2s(r − k).
```

Clearly Φ(k) = 0. We show Φ(r) < 0 for r ≠ k.

*Case r > k.* Put v = k/r < 1, so z = v². Then Φ = ψ(r) + γJ with

```text
ψ(r) = (k²/r − k)/q + 2 log(r/k) − q(r−k)/k²,
J/k = (1−v)[ 1 + v − v² − 2q(1−v)(1+v)/v ].
```

We have ψ(k) = 0 and ψ′(r) = −(1/q)(k/r − q/k)² ≤ 0 with a single zero, so ψ(r) < 0. With m = r − k ≥ 1, (1−v)/v = m/k and 2qm/k ≥ 1, so the bracket is at most (1+v−v²) − (1+v) = −v² < 0.

*Case r < k.* Now rz = k+1, and

```text
Φ(r) = 1/q − log((k+1)/r) + q(k−r)/k² + γI(r), I(r) = −3k − 4 + (k+1)²/r + 2q(k−r).
```

For r = k−1: I = −(3 − 4/q) < 0 and log((k+1)/(k−1)) > 2/k. As 1/q − 2/k + q/k² = 1/(qk²),

```text
Φ(k−1) < 1/(qk²) − (3 − 4/q)/(2qN) < 0,
```

because k²(3 − 4/q) > 2N (P1).

For 1 ≤ r ≤ k−2: I decreases in r and I(k−2) = 2k − 4 + 9/(k−2) > 0. So γ < 1/(qN) gives Φ(r) < f(r) with

```text
f(r) = 1/q − log((k+1)/r) + q(k−r)/k² + I(r)/(qN).
```

Regard r as a real number in [1, k−2]. Then f″(r) = −1/r² + 2(k+1)²/(qN r³) < 0, since qN > 2(k+1)² (P2). Also

```text
f′(k−2) = 1/(k−2) − q/k² − (k+1)²/(qN(k−2)²) − 2/N > 0 (P3).
```

So f is increasing on [1, k−2]. From log x ≥ 2(x−1)/(x+1) for x ≥ 1, log((k+1)/(k−2)) ≥ 6/(2k−1), hence

```text
f(k−2) ≤ 1/q + 2q/k² + (2k − 4 + 9/(k−2))/(qN) − 6/(2k−1) < 0 (P4).
```

**The rational inequalities.** Each of (P1)–(P4) says that a rational function of k is positive. Its denominator, given in the table, is positive for k ≥ 8, and after the substitution k = 8 + u all coefficients of the numerator are positive. So the inequalities hold for all real k ≥ 8, and they can be checked by hand.

| Positive quantity | Denominator | Numerator in k | Numerator in u = k − 8 |
|---|---|---|---|
| (P1) k²(3−4/q) − 2N | q | k³ − 3k² − 4k + 2 | u³ + 21u² + 140u + 290 |
| (P2) qN − 2(k+1)² | 1 | k³ − 4k² − 2k − 3 | u³ + 20u² + 126u + 237 |
| (P3) f′(k−2) | k²(k−2)²qN | k⁵ − 5k⁴ + 8k³ − 20k² + 16k − 4 | u⁵ + 35u⁴ + 488u³ + 3372u² + 11472u + 15228 |
| (P4) minus the bound for f(k−2) | k²(k−2)q(2k−1)N | k⁵ − 5k⁴ − k³ − 23k² + 22k − 4 | u⁵ + 35u⁴ + 479u³ + 3153u² + 9702u + 10476 |

*Attribution.* The numerators in k, which make the proof independent of computer algebra, and the elementary estimate of log 4 above were supplied by Codex in the internal review. The same review shows that (P1)–(P4) already hold for k ≥ 6; the restriction k ≥ 8 comes from Step 2.

### 4.2. Step 2: from the diagonal to all pairs

Let r < c and D = w_r − w_c > 0. The terms in h cancel, and

```text
G(r,c) − ½(G(r,r) + G(c,c)) = −(b/2)D² + 2γD( r w_r³ − c w_c³ ) − (γ/2)(w_r² − w_c²)².
```

The last term is negative. So by Step 1 it suffices to show r w_r³ − c w_c³ ≤ (b/(4γ)) D. Using γ < 1/(qN),

```text
b/(4γ) = 1/(4qγ) + q/2 > N/4 + q/2 = (k² + k − 1)/4 ≥ 2k + 1,
```

where the last step holds for k ≥ 8 (with k = 8+u the difference is (u² + 9u + 3)/4). Note r w_r³ = (k+1) w_r for r < k and r w_r³ = k w_r² for r ≥ k.

* If r < c < k, the left side is (k+1)D.
* If k ≤ r < c, it is k(w_r + w_c)D ≤ 2kD.
* If r < k ≤ c, it is (k+1)D + w_c(1 + k(1 − w_c)) ≤ (k+1)D + k(1/k + 1 − w_c). Since w_r² ≥ w_{k−1}² = 1 + 2/(k−1) ≥ (1 + 1/k)², we have 1/k + 1 − w_c ≤ D (the difference 1 + 2/(k−1) − (1 + 1/k)² is (k+1)/(k²(k−1)) > 0), so the left side is at most (2k+1)D.

Hence G(r,c) < 0 unless r = c = k, where G = 0. This proves the inequality of Theorem 1.

### 4.3. Equality

If equality holds in the first bound, det A ≠ 0 and every term in (3) vanishes, so all row and column sums are k. Section 3.2 then applies. If t ≤ kn and |det A| = e^{nC_k}, then t = kn since s > 0, and we are in the same case. The converse is Section 1. ∎

**Remark.** The range k ≥ 8 is what this choice of weights and estimates gives. At k = 3 the same G is positive at (r,c) = (2,4). Combining Theorem 1 with [T] and [ABW] gives |det A| ≤ e^{nC_k} for all k ≥ 2 and all t ≤ kn.

## 5. A different route at k = 15 (contribution of Codex)

*This section was contributed by OpenAI's Codex during an internal review of an earlier draft; we re-ran its programs.* They are in the folder `programs/k15`. The earlier draft used the weights w_r = k/r, arbitrary real tangent points τ_r, and induction to remove rows or columns with a single one. It proved the bound for 3 ≤ k ≤ 14 from a rational certificate, with a slope different from Tripodo's.

* **Obstruction.** At k = 15 that scheme cannot work. Let G̃ be the function G with w_r = k/r, any real s and any real τ_r. The combination G̃(2,2) + (6/5)G̃(2,9) + 5G̃(9,9) + (424/5)G̃(18,18) does not depend on s, and is at least 1/25 for all τ. So one of the four values is positive.
* **Repair.** Rows and columns with two ones can also be removed by expansion: if all other lines have at least two ones, the two minors contribute at most 2e^{−C+12s} < 1 times the claimed bound. Then only r, c ≥ 3 are needed, and a rational certificate with s = 69941/2000000 gives |det A| ≤ exp(nC₁₅ + s(t − 15n)) for every binary matrix.

Theorem 1 contains the case t ≤ 15n of this result, by changing the weights instead of the induction; this does not conflict with the obstruction, which concerns the weights k/r. For the affine inequality, the slope of Theorem 1 at k = 15 is 0.034977…, slightly larger than 0.0349705, so Theorem 1 is the stronger bound for t < 15n and the certificate is the stronger one for t > 15n. Expansion along lines with at most two ones is also used in [T] for 11 ≤ k ≤ 14.

## 6. The growth rate, and comparison with two earlier bounds

**Proof of Theorem 3.** (The padding construction below, which gives a limit along all n and not only along multiples of N, was contributed by Codex in the internal review.) Let B be a plane block and n = mN + ρ with 0 ≤ ρ < N and m ≥ 1. Let D be the direct sum of m copies of B, and V a ρ × mN binary matrix with k−1 ones in every row. The matrix

```text
A = [ D 0 ; V I_ρ ]
```

has all row sums k, hence exactly kn ones, and |det A| = e^{mN C_k}. So e^{(n−ρ)C_k} ≤ M_R(n,k) ≤ M_T(n,k). The upper bounds M_R ≤ e^{nC_k} (Theorem 2) and M_T ≤ e^{nC_k} (Theorem 1 for k ≥ 8, [T] for 3 ≤ k ≤ 14, [ABW] for k = 2) finish the proof, as ρ < N is bounded. ∎

The statement for M_R uses only Theorem 2. If no plane of order k−1 exists, for example for k = 7, 11 or 15, the bound e^{nC_k} is strict for every n ≥ 1. We do not know whether the growth rate is then smaller.

**Ryser's bound.** Here we compare the two bounds for the same density k = t/n, with k ≥ 2 an integer, inside the range n > k of Ryser's theorem. For real m > q put F(m) = log k + (m/2) log(k(1 − q/m)) − (m+1)C_k. At m = n − 1 this is the logarithm of Ryser's bound minus nC_k. One finds F(N−1) = 0 and F″(m) = −q²/(2m(m−q)²) < 0, and F′(m) → (log k)/2 − C_k as m → ∞. This limit is positive: by strict concavity of the logarithm,

```text
2C_k = (1/N) log k² + ((N−1)/N) log q < log( (k² + (N−1)q)/N ) = log k.
```

(This argument, which does not need a projective plane to exist, is due to the internal review by Codex.) As F′ decreases to a positive limit, F is increasing. So for the same density k, Ryser's bound is larger than e^{nC_k} for n > N, equal at n = N, and smaller for k < n < N. Applying Ryser's bound directly with the same parameters therefore does not give Theorem 1 or 2 for n > N. If t < kn, inserting the smaller density t/n into Ryser's bound is a different comparison, which we do not make.

**The bound of Hu and Zuo.** (This comparison is due to Codex, in ANS-422.) Let b₀ > 1 satisfy b₀⁴ = b₀ + 1. As quoted in ANS-422, Theorem 4 of [HZ] says that a binary matrix with at most n + h ones satisfies |det A| ≤ 2^{h/3} if h < 4n, and |det A| ≤ 2^{4n/3} b₀^{h−4n} if h ≥ 4n. For h = (k−1)n this is H(k)ⁿ with

```text
H(k) = 2^{(k−1)/3} for 2 ≤ k < 5, H(k) = 2^{4/3} b₀^{k−5} for k ≥ 5.
```

H(2) = 2^{1/3} = e^{C_2}. For every k ≥ 3, H(k) > e^{C_k}:

* k = 3: 2^{2/3} > 24^{1/7}, because 2¹⁴ = 16384 > 13824 = 24³.
* k ≥ 4: the comparison with Ryser's bound showed 2C_k < log k, that is e^{C_k} < √k, so H(k) ≥ √k is enough. H(4) = 2 = √4, and H(5) = 2^{4/3} > √5 because 2⁸ = 256 > 125 = 5³. For real k ≥ 5 the derivative of log(H(k)/√k) is log b₀ − 1/(2k) > 1/6 − 1/10 > 0. Here b₀ > 6/5, since (6/5)⁴ < 6/5 + 1, and log(6/5) > 1 − 5/6 = 1/6.

## 7. Formal verification and checks

**Lean.** The inequalities and the equality cases are formalised in Lean 4 with Mathlib (both v4.33.1), for integer matrices with entries 0 or 1. Below, "the bound" is |det A|^{2N} ≤ (k²(k−1)^{k²−k})ⁿ.

* `RowDet.det_pow_le`: for every k ≥ 2, the bound holds if all row sums are k. This is the inequality of Theorem 2.
* `RowDet.det_pow_eq_iff`: for every k ≥ 2, if all row sums are k, equality holds if and only if `IsPlaneSum k A`. This is the equality case of Theorem 2.
* `RowDet.det_pow_le_of_card`: for every k ≥ 8, the bound holds if the number of ones is at most kn. This is the bound of Theorem 1 for t ≤ kn.
* `RowDet.det_pow_eq_iff_of_card`: for every k ≥ 8, if the number of ones is at most kn, equality holds if and only if `IsPlaneSum k A`. This is the equality case of Theorem 1 for t ≤ kn.
* `RowDet.log_bound_count`: the logarithmic form for nonsingular matrices, with the term s(t − kn).
* `tri_attains`, `fano_attains`, `tri_isPlaneSum`, `fano_isPlaneSum`: J₃ − I₃ and the Fano plane attain the bound and satisfy `IsPlaneSum`. `cyc5_not`: the 5 × 5 circulant matrix with two ones in every row does not.

The definition `IsPlaneSum k A` (file `EqStruct.lean`) is combinatorial. It says that rows and columns can be labelled so that ones occur only where the labels agree; that every label in use has exactly N rows and N columns; that all row and column sums are k; and that two distinct rows with the same label have exactly one common column, and two distinct columns with the same label exactly one common row. For k ≥ 3 these are the direct sums of incidence matrices of projective planes of order k−1, up to permutations. The definition is not linked to the projective planes of Mathlib, and a reader has to compare it with Theorems 1 and 2. No plane of order 7 or more is constructed in Lean.

The files compile with `lean/build.sh`. They contain no `sorry`, and the theorems depend only on the axioms `propext`, `Classical.choice` and `Quot.sound`. The formalisation was written independently of the Lean development of [T]. Not formalised: the equality case of the first bound in Theorem 1 as a separate statement for t > kn, Theorem 3, Sections 3.3, 5 and 6, and the results quoted for 3 ≤ k ≤ 14.

**Computer checks (none is a premise of the proofs).**

* `check_paper.py` recomputes the table of (P1)–(P4) exactly. It also evaluates G at 50 digits for k = 8, 9, 10, 15, 16, 17, 20, 30 and all 1 ≤ r ≤ c ≤ 4k: G(k,k) = 0 up to rounding, and G(r,c) < 0 for every other pair. The positivity test for polynomials correctly fails when k = 8+u is replaced by 5+u in (P4).
* `check2.py` re-evaluates the identities of Section 4 for k = 8, 9, 12, 20, 45. It tests the bound on random matrices with k = 8, 9, 10, and on the projective planes of orders 7 and 8 with one to six entries flipped. No violation was found, and lowering C_k by 0.002 does produce violations.
* `tripodo_cmp.py` checks the identity of Section 3.3 at 40 digits for 2 ≤ k ≤ 200 and 1 ≤ c ≤ 6k.
* `check_endpoints.py` checks the closed forms in Section 3.3 at 40 digits and the two rational lower bounds exactly. It also evaluates log H(k) − C_k for 2 ≤ k ≤ 1000: it is 0 up to rounding at k = 2 and positive for every larger k.
* The internal review by Codex used its own interval arithmetic. It found G(r,c) < 0 for k = 8, …, 25, 40, 60 and all 1 ≤ r ≤ c ≤ 3k+10 other than r = c = k, and Φ(r) < 0 for k = 8, …, 100, 300, 1000, 3000 and all 1 ≤ r ≤ 4k with r ≠ k.
* `exhaustive.c` and `check_small.py`: an exhaustive computation over binary matrices of order n = 3, …, 7 with at most 3n ones, up to permutations, gave the maxima 2, 3, 5, 9, 24, consistent with 24^{n/7}. For n = 7 it covers the matrices with at least two ones in every row; a row with a single one reduces the determinant to order 6, where the maximum over the matrices with at most 20 ones is 9.
* The folder `programs/k15` has the certificate and the programs of Codex for Section 5.

**AI assistance.** The proofs, programs, formalisation and text were produced with AI systems (Anthropic's Claude and OpenAI's Codex). Codex reviewed the proofs of Theorems 1 and 2 with their equality cases, and contributed Section 5, the padding construction in Theorem 3 and the details marked in Sections 3.3, 4.1 and 6. This was an internal AI review. No outside mathematician has checked the paper.

## References

* [ABW] I. Araujo, J. Balogh, Y. Wang, *Maximum determinant and permanent of sparse 0-1 matrices*, Linear Algebra Appl. 645 (2022), 194–228. arXiv:2011.01892.
* [BR] H. Bruhn, D. Rautenbach, *Maximal determinants of combinatorial matrices*, Linear Algebra Appl. 553 (2018), 37–57. arXiv:1711.09935.
* [HZ] Y. Hu, Y. Zuo, *An upper bound on the number of perfect matchings in C₄-free balanced bipartite graphs*, Linear Algebra Appl. 752 (2027), 171–184. doi:10.1016/j.laa.2026.08.017.
* [I] S. Iyer, manuscript in the repository github.com/srijitiyer/sparse-01-permanent-determinant (December 2026).
* [LLR] C.-K. Li, J. S.-J. Lin, L. Rodman, *Determinants of certain classes of zero-one matrices with equal line sums*, Rocky Mountain J. Math. 29 (1999). doi:10.1216/rmjm/1181070411.
* [R] H. J. Ryser, *Maximal determinants in combinatorial investigations*, Canad. J. Math. 8 (1956), 245–249.
* [S] D. Scheinerman, *Maximal determinants of sparse zero-one matrices*, arXiv:1902.09644 (2019).
* [Se] J. Semonsen, *An asymptotic determinant bound on 0-1 matrices with fixed row sums*, arXiv:2002.02482 (2020).
* [Si] M. Sigg, *Gasper's determinant theorem, revisited*, arXiv:1804.02897 (2018).
* [T] J. Tripodo, *Projective-plane determinant bounds for sparse binary matrices*, Hexagon preprint hexagon:2610.00457v2 (first version October 2026, revised December 2026). Source and Lean code: github.com/jjtripodo-lgtm/sparse-projective-plane-determinants.

## Changes

- 2026-12-24 (version 1): first version.
