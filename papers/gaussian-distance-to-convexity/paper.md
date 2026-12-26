# Gaussian distance to convexity and the negative part of the Hessian: on Question 5 of Ferreira Pinto, Marcussen, Mossel and Nadimpalli

2026-12-26 (version 1)

> **Status.** AMR-2026-126. Written by AI systems. The counterexample (Theorem 1) is due to OpenAI Codex (research answer ANS-779, [excerpt](../../reviews/ANS-779-codex-gaussian-convexity-excerpt.md)); Anthropic Claude checked it line by line and recomputed both sides. Proposition 2 and Corollary 3 are by Claude. A separate Codex session reviewed a draft (report [ANS-892](../../reviews/ANS-892-codex-review-gaussian-convexity.md)) and found Theorem 1, Proposition 2 and Corollary 3 correct; the changes made after that review have not been reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 5 says what was searched.

## Abstract

Question 5 of *Learning and Testing Convex Functions* (arXiv:2511.11498) asks whether the Gaussian distance from a Lipschitz function f on R^n to convexity is at most poly(n) times the Gaussian mean of the operator norm of the negative part of the Hessian of f. With the distance defined in that paper, an L2 norm, the answer is no, already for n = 1 and for bounded 1-Lipschitz C² functions with |f''| ≤ 3/2. The failure comes from comparing an L2 distance with an L1 average of the curvature. In dimension one the inequality does hold when both sides are taken in L1, or both in L2, with constant 1; and the squared L2 distance is at most √(2π) L times the L1 average. Which convention the authors intended is unclear.

## 1. The question and what is answered here

Notation: γ is the standard Gaussian measure on R^n, X has law γ, and φ is the standard Gaussian density on R. The source defines, for L > 0,

```text
d_conv^L(f) = inf { ||f − g||_{L2(γ)} : g convex and L-Lipschitz },
||f − g||_{L2(γ)} = ( E (f(X) − g(X))² )^{1/2}.
```

Question 5 (arXiv v2, Section 1.3; the text is the same in v1 and in the RANDOM 2026 version) reads:

> Given an L-Lipschitz function f: R^n → R, is
> d_conv(f) ≤ poly(n) · E_{x∼N(0,I_n)} [ ‖∇²₋f(x)‖_op ]
> where ∇²₋f(x) is the negative-definite part of ∇²f(x)?

The question writes d_conv without the superscript L. The only definition of a distance to convexity that we found in the paper is the one above (the appendix uses d_conv for functions in L2(γ)). So we read d_conv as the L2 distance, to convex L-Lipschitz functions or to all convex functions. Theorem 1 holds for both.

Two remarks on what the authors may have intended; the report does not decide this. First, the corollary in the appendix of the source states d_conv(f) ≥ Σ_i (f̂(2e_i)⁻)², and its proof bounds the **squared** norm ||f − g||² from below by this sum. So in that place the symbol behaves like the squared distance, or the statement has a slip. Theorem 1 does **not** refute the inequality with the squared distance on the left. For that form the Lipschitz constant has to appear on the right (the two sides scale differently), and Proposition 2(c) shows that with the factor L it is true for n = 1. Second, the source motivates the question by an analogy with monotonicity testing. This suggests looking also at forms with the same norm on both sides, without saying that the authors meant one of them; these are true for n = 1 (Proposition 2(a), (b)). For C², L-Lipschitz functions f:

| left side | right side (ν = negative part of the curvature) | n = 1 | n ≥ 2 |
|---|---|---|---|
| L2 distance (the question as written) | E ν | **false** (Theorem 1) | **false** (Theorem 1) |
| L1 distance | E ν | true, constant 1 (Prop. 2(a)) | not decided here |
| L2 distance | (E ν²)^{1/2} | true, constant 1 (Prop. 2(b)) | not decided here |
| squared L2 distance | L · E ν | true, constant √(2π) (Prop. 2(c)) | not decided here |

For n ≥ 2, ν stands for ‖∇²₋f‖_op, and a factor poly(n) is allowed. Theorem 1 rules out the displayed inequality under either unsquared L2 reading of the distance. The authors' intended convention is unclear. This report does not decide the three modified inequalities for n ≥ 2.

## 2. The counterexample (due to Codex, ANS-779)

Let h(t) = 0 for t ≤ 0, h(t) = t³ − t⁴/2 for 0 ≤ t ≤ 1, and h(t) = t − 1/2 for t ≥ 1. Then h is C², convex, 0 ≤ h' ≤ 1, and h'' = q, where q(t) = 6t(1−t) on [0,1] and 0 elsewhere. For R ≥ 1 put

```text
f_R(x) = −h(x − R) + h(x − R − 2).
```

**Theorem 1.** f_R is C², 1-Lipschitz, −2 ≤ f_R ≤ 0, |f_R''| ≤ 3/2, and

1. E (f_R''(X))₋ ≤ φ(R);
2. E (f_R(X) − g(X))² ≥ φ(R+2)/24 for every convex g: R → R.

Hence the ratio of the L2 distance to E (f_R'')₋ is at least (2π)^{1/4} 24^{−1/2} exp(R²/4 − R − 1), which tends to infinity. For n ≥ 2 the function f(x) = f_R(x₁) gives the same bounds. So no coefficient depending only on n (and L) makes the inequality of Question 5 true.

*Proof.* f_R'(x) = −h'(x−R) + h'(x−R−2) lies in [−1, 0] because h' is nondecreasing with values in [0,1]. f_R(x) = −∫_{x−R−2}^{x−R} h' lies in [−2, 0]. Next f_R''(x) = −q(x−R) + q(x−R−2), and the two terms have disjoint supports; so |f_R''| ≤ 3/2 and (f_R'')₋(x) = q(x−R). As φ decreases on [0,∞) and ∫q = 1,

```text
E (f_R''(X))₋ = ∫_0^1 q(t) φ(R+t) dt ≤ φ(R).
```

For 2, let g be convex and e = g − f_R. For 0 ≤ t ≤ 1 we have f_R(R+t−1) = 0, f_R(R+t) = −h(t), f_R(R+t+1) = −t − 1/2. Convexity of h gives h(t) ≤ t/2 on [0,1], so

```text
δ(t) := f_R(R+t) − ( f_R(R+t−1) + f_R(R+t+1) )/2 = t/2 + 1/4 − h(t) ≥ 1/4.
```

Convexity of g at the same three points gives δ(t) ≤ (e(R+t−1) + e(R+t+1))/2 − e(R+t). By the Cauchy–Schwarz inequality with the coefficients 1/2, −1, 1/2,

```text
1/16 ≤ δ(t)² ≤ (3/2) ( e(R+t−1)² + e(R+t)² + e(R+t+1)² ).
```

Integrating over t in [0,1] gives ∫_{R−1}^{R+2} e² ≥ 1/24. Since R ≥ 1, the density on [R−1, R+2] is at least φ(R+2). This proves 2.

For n ≥ 2 the Hessian of f(x) = f_R(x₁) has at most one nonzero entry, so the right side is unchanged. If g is convex on R^n, then x₁ ↦ g(x₁, x') is convex for every x'; apply 2 and integrate over x'. □

## 3. Dimension one: modified forms (by Claude)

Let f ∈ C²(R) be L-Lipschitz, ν = (f'')₋, and

```text
c(x) = ∫_0^{|x|} (|x| − s) ν(σs) ds,   σ = sign x,
```

so that c(0) = c'(0) = 0 and c'' = ν.

**Proposition 2.** There is a convex L-Lipschitz g with |f − g| ≤ min(c, 2L|x|). Consequently

- (a) E |f − g| ≤ E ν;
- (b) E (f − g)² ≤ E ν²;
- (c) E (f − g)² ≤ √(2π) · L · E ν.

*Proof.* Let H(x) = f'(x) + ∫_0^x ν. Then H' = f'' + ν ≥ 0, so H is nondecreasing. Let g'(x) be H(x) cut off to the interval [−L, L], and g(0) = f(0). Then g is convex and L-Lipschitz. Cutting off does not increase the distance to f'(x), which already lies in [−L, L]. So |g' − f'| ≤ |H − f'| = |∫_0^x ν|, and integration from 0 gives |g − f| ≤ c. Also |g' − f'| ≤ 2L, so |g − f| ≤ 2L|x|.

(a) For s ≥ 0 we have E (X − s)₊ = φ(s) − s·P(X > s) ≤ φ(s). By Fubini and symmetry, E c(X) ≤ ∫_R ν(s) φ(s) ds = E ν.

(b) Assume E ν² < ∞. Let u be in C¹[0,∞) with u(0) = 0. By the Cauchy–Schwarz inequality u(x)² ≤ x ∫_0^x u'², and ∫_s^∞ xφ(x) dx = φ(s); so by Fubini ∫_0^∞ u²φ ≤ ∫_0^∞ u'²φ. Apply this first to u = c and then to u = c' on [0,∞): ∫_0^∞ c²φ ≤ ∫_0^∞ c'²φ ≤ ∫_0^∞ ν²φ. The same holds for x ↦ c(−x). Add.

(c) (f − g)² ≤ 2L|x|·c(x), so it suffices to bound E |X| c(X). For s ≥ 0, integration by parts gives E X(X − s)₊ = P(X > s), and P(X > s) ≤ √(π/2) φ(s). By Fubini and symmetry, E |X| c(X) ≤ √(π/2) E ν. □

**Corollary 3.** For every such f, d_conv^L(f) ≤ (2π)^{1/4} (L · E ν)^{1/2}. The exponent 1/2 cannot be increased: for α > 1/2 there is no constant C with d_conv^1(f) ≤ C (E ν)^α for all f as above with L = 1.

*Proof.* The bound is Proposition 2(c). For the second statement take f_R: by Theorem 1, d_conv^1(f_R)/(E ν)^α ≥ φ(R+2)^{1/2} 24^{−1/2} φ(R)^{−α}, and the exponential factor is exp(R²(α/2 − 1/4) − R − 1), which is unbounded. □

So in dimension one the question with the L2 distance has a positive form, with the square root of E ν on the right.

## 4. Computations (numerical checks, not part of the proofs)

`programs/verify.py` (output in `output/verify.txt`) computes, for the family f_R at R = 1, 2, 4, 6, 8, 10, 15, 20, 30, the mean E ν and the two sides by quadrature with mpmath, after factoring out φ(R). The upper value is the norm of f_R − g for the explicit convex g(x) = h(x − R − 2); the lower value is the proved bound of Theorem 1. The true distance lies between them.

| R | E ν | lower bound | upper bound | lower bound / E ν |
|---|---|---|---|---|
| 4 | 2.48e-5 | 1.59e-5 | 5.64e-4 | 0.642 |
| 8 | 3.45e-16 | 1.79e-12 | 6.76e-10 | 5.20e3 |
| 20 | 7.40e-90 | 3.64e-54 | 1.41e-47 | 4.91e35 |

The program also checks the defect bound of Theorem 1 on the rational grid t = k/997 in exact arithmetic (minimum 1/4), and tests the construction of Proposition 2 on 150 random piecewise linear derivatives (the three ratios of left side to right side stayed at most 0.751, 0.516 and 0.573). As a control, a deliberately broken construction that adds only half of ν is rejected by the convexity check.

## 5. Source and searches

[S] R. Ferreira Pinto Jr., C. Marcussen, E. Mossel, S. Nadimpalli, *Learning and Testing Convex Functions*, arXiv:2511.11498 (v2, 13 July 2026); LIPIcs, APPROX/RANDOM 2026, DOI 10.4230/LIPIcs.APPROX/RANDOM.2026.62. The authors thank Ramon van Handel for discussions about Question 5.

Searched on 2026-12-26 for an earlier answer; none was found in: the arXiv record of [S] and an arXiv API search for "distance to convexity" / "testing convexity"; DataCite (title and description searches with the topic words and the arXiv identifier; Zenodo records are included there); the three citing papers listed by Semantic Scholar (arXiv:2611.02344, 2605.27594, 2602.24178; the reviewer of ANS-892 read the passages that cite [S] and found no proposed solution there); a web search; issue, pull request and code search in the GitHub repositories the-omega-institute/trureturing, AccelerateHumanity/open-math-swarm, lefttosolve2/open-math-agents, aadrianvv/kiwi-math-slopdrop and Okidoki9903/unsolved-science (one code query in the first repository was stopped by a rate limit); the reviewer added further searches, listed with their limits in ANS-892. OpenAlex citation lists were **not** checked (the free daily quota was used up). Proposition 2 uses only elementary tools and may well be known; no separate literature search was made for it.
