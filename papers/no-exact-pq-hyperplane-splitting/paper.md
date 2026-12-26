# No exact (p,q)-theorem for splitting point sets with hyperplanes

2026-12-26 (version 1)

> **Status.** AMR-2026-150. Written by AI systems. The first negative answer, in the plane for α = 1/2 with the explicit construction of Section 5.1, is due to OpenAI Codex ([ANS-890](../../reviews/ANS-890-codex-hyperplane-splitting-extract-150.md)). Anthropic Claude checked it, wrote its own programs, added Theorems 1, 3 and 4 and Section 6, and wrote this text. Theorem 2 and its measure version are due to Codex, which gave them in its review of an earlier draft ([ANS-950](../../reviews/ANS-950-codex-review-bisection-extract-150.md)); Claude had found the doubling of points independently. (Review status: Codex reviewed an earlier draft of Theorem 1 ([ANS-950](../../reviews/ANS-950-codex-review-bisection-extract-150.md): correct) and of Theorems 3 and 4 ([ANS-956](../../reviews/ANS-956-codex-review-bisection-ext-extract-150.md): correct), and then this text ([ANS-972](../../reviews/ANS-972-codex-confirm-bisection-150.md): Theorems 1 to 4, the measure versions and the main theorem correct; the corrections it asked for in side statements have been made). Theorem 1, Theorem 2 (finite sets and measures) and the main theorem at α = 1/2 (finite sets in general position and measures) have a Lean proof (folder `lean/`); Theorems 3 and 4 and α < 1/2 are not formalized.) **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 8 says what was searched.

## Abstract

Portal and Rubin proved a (p,q)-theorem for splitting finite point sets with hyperplanes, in which an α-splitting condition on the sets gives a bounded number of hyperplanes that β-split all of them for some β < α. They asked whether β = α can be attained. It cannot, for any α ∈ (0, 1/2], any dimension d ≥ 2 and any p ≥ q ≥ d+1. The examples can be taken pairwise disjoint and in general position, and there are also examples made of probability measures with smooth densities. In dimension 1 the answer is yes.

## 1. The question and the answer

A finite set P in ℝ^d is *α-split* by a hyperplane h, where 0 < α ≤ 1/2, if each of the two closed half-spaces determined by h contains at least α|P| points of P [PR]. A family of finite sets has the *(p,q,α)-property* with respect to hyperplanes if among any p members some q can be α-split by one hyperplane. Theorem 1.3 of [PR] says that for p ≥ q ≥ d+1 such a family (with at least p members) can be β-split by at most C = C(p,q,d) hyperplanes, that is, each member is β-split by one of them, where β = β(α,d) < α. The concluding section says:

> However, it remains an intriguing question to determine if Theorem 1.3 can be established with β=α.

**Main theorem.** Let d ≥ 2, 0 < α ≤ 1/2 and p ≥ q ≥ d+1. For every C there is a finite family of pairwise disjoint finite point sets in ℝ^d, whose union is in general position, with the (p,q,α)-property, that cannot be α-split by C hyperplanes. The same holds for probability measures with smooth compactly supported densities and disjoint supports, where α-split means that both closed half-spaces have measure at least α.

So the answer is no, even if the constant may depend on α. With k = q, every q members of each example have a common α-splitting hyperplane, so that the example has the (p,q,α)-property for every p ≥ q. In the table there are n sets, n ≥ k is arbitrary, and every k of them have a common α-splitting hyperplane.

| | dimension | α | general position | no hyperplane α-splits more than |
|---|---|---|---|---|
| Theorem 1 (Section 2), k ≥ d+1 | d ≥ 2 | 1/2 | no (odd sets) | k sets |
| Theorem 2 (Section 3), k ≥ d+1 | d ≥ 2 | 1/2 | yes; also measures | k sets |
| Theorem 3 (Section 4), k ≥ 1 | d ≥ 2 | (0, 1/2) | yes; also measures | max(k, d−1)+1 sets |
| Theorem 4 (Section 5), k ≥ 1, explicit sizes | d = 2 | (0, 1/2] | yes | k+1 sets |

*Proof of the main theorem.* Take k = q. If α = 1/2, use Theorem 2 with n > max(p, Cq): at least ⌈n/q⌉ > C hyperplanes are needed. If α < 1/2, use Theorem 3 with n > max(p, C(q+1)): as q ≥ d+1, no hyperplane splits more than q+1 sets. These two cases are all of (0, 1/2]. ∎

Theorem 4 is not needed for this. It gives an elementary construction in the plane, without random samples.

## 2. α = 1/2: an exact family

**Theorem 1.** Let d ≥ 2, k ≥ d+1 and n ≥ k. There are pairwise disjoint finite sets P₁, …, P_n in ℝ^d, each of odd size, such that every k of them are 1/2-split by one hyperplane and no hyperplane 1/2-splits more than k of them. So exactly ⌈n/k⌉ hyperplanes are needed.

**Labels.** List all k-element subsets of {1, …, n} as A₁, A₂, …. Each index lies in C(n−1, k−1) of them. If this number is even, append the singletons {1}, …, {n}. Let J be the length of the list. Now every index lies in the same odd number m of the sets A_j.

**Points.** Let H_j = {x : x_d = j x₁ + j²}, 1 ≤ j ≤ J. For each pair (j,i) with i ∈ A_j we choose a point p_{ji} on H_j, which belongs to P_i, in order of j. Let h be the number of earlier labels containing i. We require (−1)^h x₁ > 2J, and that p_{ji} does not lie in the affine hull of any set of at most d earlier points unless this hull contains H_j. This is possible: the first condition describes a non-empty open subset of H_j, and finitely many affine subspaces that do not contain H_j cannot cover it. A point of H_j with |x₁| > 2J lies on no other H_b, since H_j and H_b meet only where x₁ = −(j+b).

**General position within one label.** (i) Any set of at most d of the points is affinely independent. (ii) If d+1 of the points are affinely dependent, they have the same label. Both follow by induction on adding x = p_{ji}. For (i), the hull of at most d−1 earlier points has dimension at most d−2, so it does not contain H_j. For (ii), let T consist of d earlier points. If x lies in the hull of T, this hull is a hyperplane containing H_j, so it is H_j; then the points of T lie on H_j and have label j.

**No hyperplane contains more than k points.** If a hyperplane contains d+2 or more points, then by (i) any d of them span it, so any d+1 of them are dependent and by (ii) have one label. As d ≥ 2, two such (d+1)-sets can share d points, so all points on the hyperplane have one label, and a label has at most k points.

**Splitting.** Let j₀ < … < j_{m−1} be the labels containing i. The point of P_i with label j_a has (−1)^a x₁ > 2J, and x_d − j_b x₁ − j_b² = (j_a − j_b)(x₁ + j_a + j_b) there. So relative to H_{j_b} its sign is −(−1)^a for a < b, zero for a = b and (−1)^a for a > b. Since m is odd, Σ_a (−1)^a = 1, and the m−1 non-zero signs add up to 1 − (−1)^b − 2 Σ_{a<b} (−1)^a = 0. So each closed side of H_{j_b} has (m+1)/2 points of P_i.

**At most k sets.** A hyperplane that contains no point of P_i has m points in its two closed half-spaces together, so one of them has fewer than m/2. So a splitting hyperplane of P_i contains a point of P_i, and a hyperplane splits at most k sets. The ⌈n/k⌉ hyperplanes H_j needed to cover {1,…,n} by sets A_j of size k split all sets. ∎

## 3. α = 1/2: general position and measures

The statement and proof of this section are due to Codex ([ANS-950](../../reviews/ANS-950-codex-review-bisection-extract-150.md)).

**Theorem 2.** Let d ≥ 2, k ≥ d+1 and n ≥ k. There are pairwise disjoint finite sets P₁, …, P_n of even size in ℝ^d, whose union is in general position, such that every k of them are 1/2-split by one hyperplane and no hyperplane 1/2-splits more than k of them. The same holds for probability measures with smooth compactly supported densities.

*Proof.* Take the sets of Theorem 1, now called R_i, of odd size m. Put an open ball of radius δ about every point, with δ so small that (1) the closed balls are pairwise disjoint; (2) a ball misses every hyperplane H_j that does not contain its centre; (3) no hyperplane meets the closed balls of k+1 distinct centres. For (3): otherwise there are radii tending to 0, and on a subsequence the same k+1 centres and convergent hyperplanes meeting their closed balls (the offsets are bounded). The limit hyperplane contains k+1 points of the construction, which is impossible (proof of Theorem 1).

*Sets.* Replace each point p_{ji} by two points of P_i in its ball, one strictly on each side of H_j, choosing all new points one after another off the affine hulls of any d or fewer of the earlier new points. This gives general position, and |P_i| = 2m. For i ∈ A_j each open side of H_j contains 2·(m−1)/2 + 1 = m points of P_i, so H_j splits P_i. If a hyperplane misses all closed balls of the centres in R_i, the two points of each ball lie on the same side of it and none lies on it, so its two sides contain even numbers of points of P_i with sum 2m; they cannot both be m, as m is odd. So a splitting hyperplane of P_i meets a closed ball of R_i, and by (3) a hyperplane splits at most k sets.

*Measures.* Replace each p_{ji} by a radially symmetric smooth bump of mass 1/m supported in its ball, and let the measure of i be the sum of its m bumps. For i ∈ A_j the hyperplane H_j halves the bump at its centre p_{ji} and has (m−1)/2 whole bumps of i on each side, so each side has measure 1/2. A hyperplane that misses all the closed balls of R_i has sides of measure a multiple of 1/m, never 1/2 as m is odd. Again (3) finishes the proof. ∎

## 4. α < 1/2

**Theorem 3.** Let d ≥ 2, 0 < α < 1/2, k ≥ 1 and n ≥ k. There are finite sets P₁, …, P_n in general position in ℝ^d (no d+1 points of the union on a hyperplane) such that every k of them are α-split by one hyperplane and no hyperplane α-splits more than max(k, d−1)+1 of them.

Let σ be the uniform probability measure on the unit sphere S = S^{d−1}, and for a continuous function ν on S let (Tν)(u) = ∫_{⟨u,x⟩>0} ν(x) dσ(x).

**Lemma.** Every continuous odd function on S is a uniform limit of functions Tν with ν continuous and odd.

*Proof.* T is an integral operator whose kernel depends only on ⟨u,x⟩, so by the Funk–Hecke formula it multiplies every spherical harmonic of degree l by a constant c_l, which is a positive multiple of ∫₀¹ P_l(t) (1−t²)^λ dt, where λ = (d−3)/2 and P_l is the Legendre polynomial of degree l in dimension d. We show c_l ≠ 0 for odd l. By the Rodrigues formula P_l(t)(1−t²)^λ = K_l (d/dt)^l (1−t²)^{l+λ} with a constant K_l ≠ 0. The (l−1)-st derivative of (1−t²)^{l+λ} vanishes at t = 1 because l+λ > l−1. So the integral equals −K_l times the value of this derivative at 0, which is (l−1)! times the coefficient of t^{l−1}, that is, up to sign, (l−1)! · binom(l+λ, (l−1)/2). This is not zero, since every factor l+λ−j with 0 ≤ j < (l−1)/2 is positive. Hence every odd spherical harmonic Y_l equals T(Y_l/c_l). Finite sums of spherical harmonics are dense in the continuous functions, and the odd part of an approximation of an odd function still approximates it. ∎

**Proof of Theorem 3.** The constants are chosen in this order, each depending only on the earlier ones: the vectors v_i and u_A; the width γ, the caps C_A and the neighbourhoods V_i⁺, C_A⁺; the functions φ_i; the functions ν_i, with error at most 1/4; the caps carrying λ_i; η; the numbers δ_i; the samples Q_i; the radii r_i.

Choose unit vectors v₁, …, v_n, any d of them linearly independent, and for every k-element set A a unit vector u_A, such that the lines ℝu_A are distinct and no u_A is orthogonal to any v_i. Choose γ > 0 and closed caps C_A around {u_A, −u_A} such that the C_A are pairwise disjoint and disjoint from all V_i = {u ∈ S : |⟨u,v_i⟩| ≤ γ}, and any d of the V_i have empty intersection. Take open neighbourhoods V_i⁺ of V_i and C_A⁺ of C_A with the same disjointness and intersection properties. For i ∈ A let u_{iA} = ±u_A with ⟨u_{iA}, v_i⟩ < 0, and let ψ_{iA} be a continuous function with values in [0,1], equal to 1 at u_{iA} and supported in the part of C_A around u_{iA}. Put φ_i(u) = 2 Σ_{A∋i} (ψ_{iA}(u) − ψ_{iA}(−u)). By the lemma there is an odd ν_i, a finite sum of spherical harmonics of odd degree, with |Tν_i − φ_i| ≤ 1/4 everywhere. The error 1/4 is fixed before η is chosen; let M = max_i max_S |ν_i|. Let λ_i be the uniform probability on a cap around v_i so small that for u outside V_i the cap lies on one side of the hyperplane u^⊥. Now take η > 0 with η < α, η ≤ (1−2α)/2 and ηM < 2α−2η, put β = 1−2α+2η and

μ_i = (1−β) σ + β λ_i + η ν_i σ.

Since 1−β = 2α−2η > ηM and ν_i has integral zero (it is odd), this is a probability measure with bounded density. For u ∉ V_i with ⟨u,v_i⟩ < 0,

μ_i{⟨u,x⟩ > 0} = (1−β)/2 + η (Tν_i)(u) = α − η + η (Tν_i)(u),

and the values for ⟨u,v_i⟩ > 0 follow from μ_i{⟨u,x⟩>0} = 1 − μ_i{⟨−u,x⟩>0}. Consequently:

* at u_A, i ∈ A, both sides of the hyperplane u^⊥ have measure at least α + 3η/4 (at u_{iA} we have φ_i = 2, so 7/4 ≤ Tν_i ≤ 9/4; one side has measure α−η+ηTν_i ≥ α+3η/4 and the other at least 1−α−5η/4 ≥ α+3η/4, as η ≤ (1−2α)/2);
* if u ∉ V_i and both sides have measure at least α − η/2, then, for the sign with ⟨±u,v_i⟩ < 0, α−η+ηTν_i(±u) ≥ α−η/2, so Tν_i(±u) ≥ 1/2 and φ_i(±u) ≥ 1/4; hence u ∈ C_A for some A ∋ i.

Let T_i be the set of pairs (u,h) ∈ S × [0,1] such that both closed half-spaces bounded by ⟨u,x⟩ = h have μ_i-measure at least α−η/2. It is compact, and by the second property its pairs with h = 0 have u ∈ V_i or u ∈ C_A with A ∋ i. So there is δ_i > 0 such that (u,h) ∈ T_i and h < δ_i imply u ∈ V_i⁺ or u ∈ C_A⁺ with A ∋ i.

Represent each hyperplane by a unit normal u and h ≥ 0, reversing both signs if necessary. Let Q_i be a large random sample of μ_i. Almost surely it is in general position, and with probability tending to 1 the fraction of points of Q_i in any half-space differs from its μ_i-measure by less than η/2 [VC]. Choose a sample with these properties. Then each side of u_A^⊥ has a fraction at least α+3η/4−η/2 > α of Q_i for i ∈ A, so u_A^⊥ α-splits Q_i, almost surely with no point on it, and if ⟨u,x⟩ = h α-splits Q_i then (u,h) ∈ T_i. No hyperplane with h > 1 meets the sphere. Now let r₁ = 1, choose r_{i+1} > r_i · max(2, 1/δ_{i+1}), and put P_i = r_i Q_i. The intervals [δ_i r_i, r_i] are pairwise disjoint, and the union is in general position almost surely.

The hyperplane u_A^⊥ splits P_i for all i ∈ A. A hyperplane ⟨u,x⟩ = h, h ≥ 0, splits at most one set with h in [δ_i r_i, r_i], and all other sets that it splits satisfy u ∈ V_i⁺ or u ∈ C_A⁺ with A ∋ i. If u lies in some C_A⁺, it lies in no V_i⁺, so these are at most k sets. If it lies in no C_A⁺, these sets have u ∈ V_i⁺, and there are at most d−1 of them. ∎

**Measures.** The same proof gives probability measures with smooth compactly supported densities. Let Z have a smooth density supported in the unit ball, let X have law μ_i and be independent of Z, and let ρ_i be the law of X+τZ. Since μ_i has a bounded density on the sphere and d ≥ 2, it gives measure zero to every hyperplane, so the measure of a closed half-space under μ_i depends continuously on the half-space; by compactness, for small τ < 1/4 the measures of every closed half-space under ρ_i and μ_i differ by less than η/2. Hence each side of u_A^⊥ has ρ_i-measure greater than α for i ∈ A, and if ⟨u,x⟩ = h, h ≥ 0, α-splits ρ_i, then both sides have μ_i-measure greater than α−η/2 > 0, so that h ≤ 1 and (u,h) ∈ T_i. Scale ρ_i by r_i as above. The supports are disjoint, since r_{i+1} > 2r_i, and the rest of the proof is unchanged. ∎

## 5. Examples in the plane

### 5.1 The first answer: d = 2, k = 3, α = 1/2

This construction of Codex was the first answer. Take the labels of Section 2 with k = 3 and the lines y = jx + j². Put B = 10(J+1)². Number the pairs (j,i), i ∈ A_j, by s = 1, 2, …, first by j and then by i, and take on line j the point with x = (−1)^h B^s, with h as above. This is an instance of Theorem 1.

*Proof.* Splitting is as in Section 2, since |x| ≥ B > 2J. It remains to see that no three points with three different labels are collinear (two points with the same label determine their line, which contains no point of another label). Let the labels be a₁, a₂, a₃, ordered so that X₁ < X₂ < X₃, where X_c = |x_c|; then X₁ ≥ B, X₂ ≥ BX₁ and X₃ ≥ BX₂. With y_c = a_c x_c + a_c², the determinant x₁(y₂−y₃) + x₂(y₃−y₁) + x₃(y₁−y₂) contains the term (a₃−a₂) x₂x₃, of absolute value at least X₂X₃. The other two quadratic terms have absolute value at most 2J X₁X₃ together, and the linear terms at most 3J²X₃ together. Since 2J X₁/X₂ + 3J²/X₂ ≤ (2J+3J²)/B < 1, the determinant is not zero. ∎

### 5.2 An explicit construction for every α

**Theorem 4.** Let 0 < α ≤ 1/2, k ≥ 1 and n ≥ k. There are pairwise disjoint finite sets P₁, …, P_n in the plane, whose union has no three points on a line, such that every k of them are α-split by one line and no line α-splits more than k+1 of them.

**Words and point sets.** For θ ∈ ℝ let u(θ) = (cos θ, sin θ), and for a finite set Q on the unit circle with no point perpendicular to u(0) let g(θ) be the number of x ∈ Q with ⟨u(θ), x⟩ > 0. The point u(ψ) is counted for θ ∈ (ψ−π/2, ψ+π/2). So while θ runs through [0, π), each point changes g exactly once: by +1 at φ if ψ = φ+π/2, and by −1 at φ if ψ = φ−π/2. Hence **any** sequence of steps ±1 at distinct angles in (0, π) is realised by a set Q, and g(0) is the number of steps −1.

**Construction.** Let t = C(n−1, k−1), s = t+1 and N = ⌊s/α⌋. Then αN ≤ s and αN > s−α ≥ t, so ⌈αN⌉ = s, and N ≥ 2s. For each k-element set A of indices choose a different angle θ_A ∈ (0, π/2), and ε > 0 such that the arcs [θ_A−ε, θ_A+ε] are disjoint and lie in (0, π/2). Choose disjoint arcs T₁, …, T_n in (π/2, π). The set Q_i is given by the following steps: for each A containing i a step +1 at θ_A−ε and a step −1 at θ_A+ε (there are t such sets A), and then L = N−2s+2 steps +1 inside T_i. There are 2t + L = N steps, so Q_i has N points, and g(0) = t = s−1.

Thus g = s in the interiors of the arcs around the θ_A with i ∈ A (at their ends g = s−1); inside T_i it rises from s−1 to N−s+1; elsewhere it is s−1 (before T_i) or N−s+1 (after T_i). A line through the origin with normal u(θ) α-splits Q_i if and only if θ (mod π) lies in the set Z_i formed by the arcs [θ_A−ε, θ_A+ε], i ∈ A, and the closed arc from the first to the last step in T_i. (Away from the steps the condition is s ≤ g ≤ N−s; at a step one point lies on the line and counts on both sides.) By the choice of the arcs, **no angle lies in more than k of the sets Z_i**.

**Lines off the origin.** Let S_i be the set of pairs (u,h), |u| = 1, h ∈ [0,1], such that the line ⟨u,x⟩ = h α-splits Q_i. The number of points in a closed half-plane is upper semicontinuous, so S_i is compact. Take open neighbourhoods U_i of the set of normals {±u(θ) : θ ∈ Z_i} such that still no vector lies in more than k of them. By compactness there is δ_i > 0 such that (u,h) ∈ S_i and h < δ_i imply u ∈ U_i; the same δ_i serves all sets sufficiently close to Q_i, since the condition is closed in (u,h,Q) jointly. For h > 1 the line misses the disc and splits nothing.

**Scaling.** Let r₁ = 1, choose r_{i+1} > r_i/δ_{i+1}, and put P_i = r_i Q_i. The intervals [δ_i r_i, r_i] are pairwise disjoint. Let the line ⟨u,x⟩ = h with h ≥ 0 split P_i. Then h ≤ r_i. There is at most one i with h ∈ [δ_i r_i, r_i]; every other split set has h < δ_i r_i, hence u ∈ U_i, and there are at most k such i. So **no line splits more than k+1 sets**.

**Common splitting lines.** For |A| = k the line through the origin with normal u(θ_A) has s points of Q_i on one side, N−s ≥ s on the other and none on it, for every i ∈ A. So it α-splits P_i for all i ∈ A.

Both properties survive a small perturbation of the points (by the choice of δ_i and since no point lies on the lines used), which gives general position. ∎

**An example.** Take α = 1/2, k = 3 and n = 4. Then t = 3, s = 4 and N = 8. The four angles θ_A are 10°, 30°, 50° and 70° for A = {1,2,3}, {1,2,4}, {1,3,4}, {2,3,4}, with ε = 5°, and the two last steps of colour i are at (80+20i)° and (85+20i)°. A step +1 at φ is the point at angle φ+90°, a step −1 at φ the point at angle φ−90°. This gives the angles of the points:

| set | angles of its 8 points (degrees) | radius |
|---|---|---|
| P₁ | 95, 115, 135, 285, 305, 325, 190, 195 | 1 |
| P₂ | 95, 115, 155, 285, 305, 345, 210, 215 | 1000 |
| P₃ | 95, 135, 155, 285, 325, 345, 230, 235 | 1000² |
| P₄ | 115, 135, 155, 305, 325, 345, 250, 255 | 1000³ |

The line through the origin with normal at angle θ_A splits the three sets with index in A. `programs/example.py` checks this and finds, over all lines through two of the 32 points (slightly perturbed), that no line splits more than four sets, as Theorem 4 says, and that no three points are collinear.

Figure: [the set of colour 1 and the function g](figures/colour1.svg).

## 6. Remarks

**Dimension one.** Here a hyperplane is a point, and the points that α-split P form a non-empty closed interval. At least p intervals with the property that among any p some q ≥ 2 intersect can be pierced by at most p−q+1 points [HD]. So β = α holds for d = 1.

**The loss in Theorem 1.4.** Theorem 1.4 of [PR] gives, for k-flats and every ε ∈ (0,α), a bounded number C of flats that (α−ε)-split the family. For hyperplanes ε cannot be taken to be 0, and C must grow as ε → 0. At α = 1/2 take Theorem 1 with k = d+1 and n = ⌊(4ε)^{−1/d}⌋. Then m ≤ C(n−1,d)+1 ≤ n^d+1 < 1/(2ε) for small ε, so (1/2−ε)-splitting a set of size m is the same as 1/2-splitting it, and C ≥ ⌈n/(d+1)⌉, of order at least ε^{−1/d}. In the plane, for every α: in Theorem 4 we have αN − t > 1−α, so for ε < (1−α)/N a line (α−ε)-splits a set exactly if it α-splits it, and hence C ≥ n/(k+1). Taking k = 3 in Theorem 4 (the q of [PR]) and α fixed, N is of order n², so C is at least of order ε^{−1/2}. We say nothing about flats of dimension smaller than d−1.

**Consistency with Theorem 1.3.** In Theorem 4 every line through the origin has at least s−1 = t points of each set on each closed side. So for fixed k ≥ 2, fixed β < α and sufficiently large n a single line β-splits all sets, as it may.

**Odd and even sizes.** The sets of Theorem 1 are not in general position. A family of pairwise disjoint odd sets in which some d+1 have a common bisector cannot have its union in general position, since that hyperplane contains a point of each; Theorem 1 has this property. Theorem 2 passes to even sizes by doubling every point. The proof of Theorem 3, as written, uses the margin between α and 1/2. Codex's review [ANS-956](../../reviews/ANS-956-codex-review-bisection-ext-extract-150.md) gives a modification of it, with rational weights on cells of the sphere, that works for α = 1/2 in general position (with the weaker bound max(k, d−1)+1).

## 7. Computations (not premises of the proofs)

All checks use integer arithmetic for the incidences. `programs/check.py` builds the family of Section 5.1 for n ≤ 9 and that of Theorem 1 with random integer points for d = 2, 3, 4 in small cases, and examines every hyperplane spanned by d of the points (in these cases the points span the space); three broken versions fail. `programs/doubled.py` builds the sets of Theorem 2 for d = 2, 3, 4 in small cases and examines every hyperplane through d points: the designated hyperplanes split their sets, at most k sets are split, and no d+1 points lie on a hyperplane (`output/doubled.log`). With both new points on the same side of H_j, or with the two points far apart, the check fails (`control-same-side.log`, `control-far.log`).

`programs/scales.py` builds the sets of Theorem 4 (circle points rounded to integers and slightly perturbed) for α = 1/2, 1/3, 1/5, 2/5, k = 2, 3 and n ≤ 8, and examines every line through two points: every k sets are split by the designated line, the maximum number of split sets is k+1, and no three points are collinear (`output/scales.log`). Hyperplanes through d points (lines through two points) suffice for these checks: a hyperplane splitting given sets can be translated until it contains a point, and then turned about the points it contains until it meets another one, and so on; no point crosses it on the way, so the number of points in each closed half-space does not decrease (the points of each test span the space). With all circles of one radius, or all last steps in one arc, the check fails (`control-same-scale.log`, `control-common-transition.log`). Theorem 3 and the measure versions have not been tested by computation.

## 8. Prior work

On 26 December 2026 we found no answer to the question in: arXiv versions 1 and 2 of [PR] (version 2 is the latest and states the question as above); web searches; DataCite searches on titles and descriptions; a Zenodo search; GitHub issue search for the arXiv identifier in the-omega-institute/trureturing, AccelerateHumanity/open-math-swarm, lefttosolve2/open-math-agents, aadrianvv/kiwi-math-slopdrop and Okidoki9903/unsolved-science; GitHub code search for the identifier, whose hits we saw were news feeds or unrelated data; the arXiv directories of google-deepmind/formal-papers-2025 and -2026. An online list of open problems (emergentmind.com) records the question as open. The citation indexes of Semantic Scholar and OpenAlex could not be queried (rate limits), so papers citing [PR] have **not** been checked. The review ANS-950 made its own partial search and found no answer either. These searches are limited. The arguments are short, and they may well be known.

## References

* [PR] L. Portal, N. Rubin, *Helly-Type Theorems for Splitting Point Sets*, arXiv:2609.02180 (version 2, 3 September 2026).
* [HD] H. Hadwiger, H. Debrunner, *Über eine Variante zum Hellyschen Satz*, Arch. Math. 8 (1957), 309–313.
* [VC] V. N. Vapnik, A. Ya. Chervonenkis, *On the uniform convergence of relative frequencies of events to their probabilities*, Theory Probab. Appl. 16 (1971), 264–280.

## Changes

- 2026-12-26 (version 1): first version.
