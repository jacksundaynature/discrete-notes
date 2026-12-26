# Minimum densities of fault-tolerant identifying and locating codes in infinite grids

2026-12-27 (version 1)

> **Status.** AMR-2026-211, version 1. Computer-assisted report. The lower-bound certificates and periodic constructions were found by Anthropic Claude; all certificates, periodic sets, and proofs were audited and written up here by Google Gemini ([GEM-016](../../reviews/GEM-016-gemini-audit-211.md)). Anthropic Claude then read the text, checked the proofs of Section 1 and Theorem 1, and tested the nine periodic sets with a further program; it is also the system that found the certificates, so there has been no fully independent review of the write-up. No human has checked anything, no formal proof assistant was used, and no novelty claim is made.

## Abstract

We establish exact rational density bounds for ten fault-tolerant identifying (IC), locating-dominating (LD), and open-locating-dominating (OLD) code problems on the infinite square, triangular, hexagonal, and king grids, under single-detector removal (RED), single false negative (DET), and single arbitrary error (ERR). Eight minimum densities are determined exactly (published intervals in parentheses): DET:IC on the square grid $`14/23`$ ($`[10/17, 11/18]`$), on the triangular grid $`8/15`$ ($`[30/61, 8/15]`$), and on the hexagonal grid $`3/4`$ ($`[12/17, 3/4]`$); DET:LD on the hexagonal grid $`5/8`$ ($`(3/5, 5/8]`$) and on the king grid $`3/8`$ ($`[3/11, 3/8]`$, conjectured $`\ge 15/44`$); RED:LD on the square grid $`7/16`$ ($`[2/5, 7/16]`$); ERR:OLD on the square grid $`7/8`$ ($`[6/7, 7/8]`$); and RED:IC on the king grid $`1/3`$ ($`[3/11, 1/3]`$). Two further published intervals are narrowed: RED:IC on the hexagonal grid to $`[28/45, 17/27]`$ (published $`[4/7, 2/3]`$) and DET:IC on the king grid to $`[35/72, 1/2]`$ (published $`[40/99, 1/2]`$).

The lower bound $`7/16`$ for RED:LD on the square grid has a proof by hand in the companion report AMR-2026-210. All upper bounds above except $`14/23`$ and $`17/27`$ appear in the literature. Every lower bound is established by an exact rational window certificate and applies to the lower density of arbitrary (not only periodic) codes over large graph balls and Følner exhaustions.

## 1. Definitions and pairwise conditions

### Grids and coordinates

Each of the four infinite simple grids $`G = (V, E)`$ is realized on the vertex set $`V = \mathbb Z^2`$ with translation lattice $`\Lambda \subseteq \mathbb Z^2`$ and a finite set $`R \subset V`$ of orbit representatives such that $`V = \bigsqcup_{r \in R} (\Lambda + r)`$:

- **Square grid** (`SQ`, 4-regular): $`(x,y)`$ is adjacent to $`(x\pm 1, y)`$ and $`(x, y\pm 1)`$. Here $`\Lambda = \mathbb Z t_1 \oplus \mathbb Z t_2`$ with $`t_1 = (1,0)`$, $`t_2 = (0,1)`$, and $`R = \{(0,0)\}`$.
- **Triangular grid** (`TRI`, 6-regular): $`(x,y)`$ is adjacent to $`(x\pm 1, y)`$, $`(x, y\pm 1)`$, $`(x+1, y+1)`$, and $`(x-1, y-1)`$. Again $`t_1 = (1,0)`$, $`t_2 = (0,1)`$, and $`R = \{(0,0)\}`$.
- **King grid** (`K`, 8-regular): $`(x,y)`$ is adjacent to $`(x+a, y+b)`$ for all $`(a,b) \in \{-1,0,1\}^2 \setminus \{(0,0)\}`$. Again $`t_1 = (1,0)`$, $`t_2 = (0,1)`$, and $`R = \{(0,0)\}`$.
- **Hexagonal grid** (`HEX`, 3-regular, brick-wall coordinates): $`(x,y)`$ is adjacent to $`(x-1, y)`$, $`(x+1, y)`$, and either $`(x, y+1)`$ when $`x+y`$ is even or $`(x, y-1)`$ when $`x+y`$ is odd. This graph is bipartite with classes $`V_0 = \{(x,y) : x+y \equiv 0 \pmod 2\}`$ and $`V_1 = \{(x,y) : x+y \equiv 1 \pmod 2\}`$, and has girth 6. Its translation lattice is $`\Lambda = \mathbb Z t_1 \oplus \mathbb Z t_2`$ with $`t_1 = (2,0)`$ and $`t_2 = (1,1)`$, acting with two vertex orbits $`V_0 = \Lambda + (0,0)`$ and $`V_1 = \Lambda + (1,0)`$, so $`R = \{(0,0), (1,0)\}`$.

Write $`N(v)`$ for the open neighbourhood of $`v \in V`$, $`N[v] = N(v) \cup \{v\}`$ for the closed neighbourhood, and $`d_G(u,v)`$ for graph distance.

### Codes and fault models by report vectors

Let $`S \subseteq V`$ be a set of detectors. The possible intruder states are $`u \in V \cup \{\varnothing\}`$, where $`\varnothing`$ denotes the absence of an intruder. For each state $`u`$ and each detector $`w \in S`$, the fault-free report $`r_u(w) \in \Sigma`$ is defined by:

- **IC** (identifying code): $`\Sigma = \{0,1\}`$, with $`r_u(w) = 1`$ if $`u \in V`$ and $`w \in N[u]`$, and $`0`$ otherwise.
- **OLD** (open-locating-dominating code): $`\Sigma = \{0,1\}`$, with $`r_u(w) = 1`$ if $`u \in V`$ and $`w \in N(u)`$, and $`0`$ otherwise.
- **LD** (locating-dominating code): $`\Sigma = \{0,1,2\}`$, with $`r_u(w) = 2`$ if $`w = u`$, $`r_u(w) = 1`$ if $`u \in V`$ and $`w \in N(u)`$, and $`0`$ otherwise.

Thus $`r_\varnothing`$ is the all-zero vector in $`\Sigma^S`$. Let $`U(u) \subseteq V`$ denote the report support of state $`u`$: $`U(\varnothing) = \varnothing`$, $`U(v) = N[v]`$ for IC and LD, and $`U(v) = N(v)`$ for OLD.

The three fault models require that every pair of distinct states $`u, v \in V \cup \{\varnothing\}`$ remain distinguishable under the corresponding fault mechanism:

- **RED** (redundant; at most one detector removed): for every $`w^* \in S`$, and also with no removal, the restricted report vectors $`r_u|_{S \setminus \{w^*\}}`$ are pairwise distinct over $`u \in V \cup \{\varnothing\}`$.
- **DET** (error-detecting; at most one false negative): at most one detector may report $`0`$ instead of its true nonzero report ($`1 \to 0`$ or $`2 \to 0`$, with no false positives $`0 \to 1,2`$ and no $`1 \leftrightarrow 2`$ swaps). For each state $`u`$, the set of possible observed vectors is
```math
M_{\rm DET}(u) = \{r_u\} \cup \{r_u^{(w^* \to 0)} : w^* \in S\},
```
where $`r_u^{(w^* \to 0)}`$ agrees with $`r_u`$ except at coordinate $`w^*`$, where it equals $`0`$. The set $`S`$ is a DET code if $`M_{\rm DET}(u) \cap M_{\rm DET}(v) = \varnothing`$ for all distinct $`u, v \in V \cup \{\varnothing\}`$.
- **ERR** (error-correcting; at most one arbitrary wrong report): at most one detector may report any wrong symbol in $`\Sigma`$. Letting $`d_H`$ denote Hamming distance on $`\Sigma^S`$, the set of possible observed vectors is $`M_{\rm ERR}(u) = \{y \in \Sigma^S : d_H(y, r_u) \le 1\}`$, and $`S`$ is an ERR code if $`M_{\rm ERR}(u) \cap M_{\rm ERR}(v) = \varnothing`$ for all distinct $`u, v \in V \cup \{\varnothing\}`$.

### Pairwise conditions

For any two distinct states $`u, v \in V \cup \{\varnothing\}`$, partition the set of differing detectors $`D(u,v) = \{w \in S : r_u(w) \ne r_v(w)\}`$ into three disjoint subsets:
```math
\begin{aligned}
A(u,v) &= \{w \in S : r_u(w) > 0,\ r_v(w) = 0\}, \\
B(u,v) &= \{w \in S : r_u(w) = 0,\ r_v(w) > 0\}, \\
C(u,v) &= \{w \in S : r_u(w) > 0,\ r_v(w) > 0,\ r_u(w) \ne r_v(w)\}.
\end{aligned}
```
Set $`a = |A(u,v)|`$, $`b = |B(u,v)|`$, and $`c = |C(u,v)|`$. Note that $`C(u,v) = \varnothing`$ for IC and OLD, whereas for LD, $`C(u,v) \subseteq \{u,v\} \cap S`$ consists of sites where $`\{r_u(w), r_v(w)\} = \{1,2\}`$ (which can occur only when $`u, v \in V`$ are adjacent). For $`u = \varnothing`$ and $`v \in V`$, we have $`a = c = 0`$ and $`b = |U(v) \cap S|`$.

**Lemma 1 (PROVED).** Let $`G = (V, E)`$ be a simple graph, $`S \subseteq V`$, and $`u, v \in V \cup \{\varnothing\}`$ distinct states.
1. Under **RED**, $`u`$ and $`v`$ are distinguishable if and only if $`a + b + c \ge 2`$.
2. Under **DET**, $`u`$ and $`v`$ are distinguishable if and only if $`\max(a, b) + c \ge 2`$ (equivalently, $`a + c \ge 2`$ or $`b + c \ge 2`$; or negated, confusable if and only if $`c = 0, a \le 1, b \le 1`$ or $`c = 1, a = b = 0`$).
3. Under **ERR**, $`u`$ and $`v`$ are distinguishable if and only if $`a + b + c \ge 3`$.

**Proof.** Note that $`d_H(r_u, r_v) = |D(u,v)| = a + b + c`$.

1. (**RED**.) If $`|D(u,v)| = 0`$, then $`r_u = r_v`$ on $`S`$. If $`D(u,v) = \{w^*\}`$, deleting $`w^*`$ makes $`r_u|_{S \setminus \{w^*\}} = r_v|_{S \setminus \{w^*\}}`$. Conversely, if $`|D(u,v)| \ge 2`$, then $`|D(u,v) \setminus \{w^*\}| \ge 1`$ for every $`w^* \in S`$, so at least one surviving detector separates $`u`$ and $`v`$.

2. (**DET**.) Suppose first that $`a + c \le 1`$ and $`b + c \le 1`$. Then $`c \le 1`$.
   - If $`c = 0`$, then $`a \le 1`$ and $`b \le 1`$. Define $`y \in \Sigma^S`$ by $`y(w) = 0`$ on $`A(u,v) \cup B(u,v)`$ and $`y(w) = r_u(w) = r_v(w)`$ elsewhere. Then $`y`$ differs from $`r_u`$ only on $`A(u,v)`$ (at most one coordinate, changed to $`0`$), so $`y \in M_{\rm DET}(u)`$; similarly $`y`$ differs from $`r_v`$ only on $`B(u,v)`$, so $`y \in M_{\rm DET}(v)`$.
   - If $`c = 1`$, then $`a = b = 0`$, so $`r_u`$ and $`r_v`$ differ only at the unique detector $`w^* \in C(u,v)`$. Setting $`y(w^*) = 0`$ and $`y(w) = r_u(w) = r_v(w)`$ for $`w \ne w^*`$ gives $`y = r_u^{(w^* \to 0)} = r_v^{(w^* \to 0)} \in M_{\rm DET}(u) \cap M_{\rm DET}(v)`$.

   Conversely, suppose $`y \in M_{\rm DET}(u) \cap M_{\rm DET}(v)`$, and let $`F_u = \{w \in S : y(w) \ne r_u(w)\}`$ and $`F_v = \{w \in S : y(w) \ne r_v(w)\}`$. By definition of DET, $`|F_u| \le 1`$, $`|F_v| \le 1`$, and $`y(w) = 0`$ for every $`w \in F_u \cup F_v`$.
   - For $`w \in A(u,v)`$, we have $`r_u(w) > 0`$ and $`r_v(w) = 0`$. If $`y(w) \ne 0`$, then $`w \in F_v`$, which would force $`y(w) = 0`$, a contradiction. Hence $`y(w) = 0 \ne r_u(w)`$, so $`w \in F_u`$. Thus $`A(u,v) \subseteq F_u`$.
   - Symmetrically, $`B(u,v) \subseteq F_v`$.
   - For $`w \in C(u,v)`$, $`r_u(w)`$ and $`r_v(w)`$ are distinct nonzero values. Since $`y(w)`$ cannot equal both, $`w \in F_u \cup F_v`$, forcing $`y(w) = 0`$. Because both $`r_u(w)`$ and $`r_v(w)`$ are nonzero, $`y(w) = 0`$ implies $`w \in F_u \cap F_v`$. Thus $`C(u,v) \subseteq F_u \cap F_v`$.

   Because $`A(u,v) \cap C(u,v) = \varnothing`$ and $`B(u,v) \cap C(u,v) = \varnothing`$, it follows that $`a + c \le |F_u| \le 1`$ and $`b + c \le |F_v| \le 1`$.

3. (**ERR**.) If $`y \in M_{\rm ERR}(u) \cap M_{\rm ERR}(v)`$, the triangle inequality gives $`d_H(r_u, r_v) \le d_H(r_u, y) + d_H(y, r_v) \le 2`$. Conversely, if $`d_H(r_u, r_v) \le 2`$, choose at most one coordinate $`w_1 \in D(u,v)`$ and define $`y(w_1) = r_v(w_1)`$ and $`y(w) = r_u(w)`$ for $`w \ne w_1`$; then $`d_H(y, r_u) \le 1`$ and $`d_H(y, r_v) \le 1`$, so $`y \in M_{\rm ERR}(u) \cap M_{\rm ERR}(v)`$. ∎

Observe why DET is asymmetric: $`(a,b,c) = (1,1,0)`$ has Hamming distance 2 yet is confusable under DET because each state can drop its single extra nonzero coordinate to $`0`$, whereas $`(a,b,c) = (2,0,0)`$ is not confusable. For LD, two nonadjacent detectors $`u, v \in S`$ with $`N(u) \cap S = N(v) \cap S`$ have $`(a,b,c) = (1,1,0)`$, so they are distinguished under RED:LD but confusable under DET:LD (if the detector at the intruder's site has a false negative).

**Lemma 2 (PROVED).** For every code type (IC, OLD, LD) and every fault model (RED, DET, ERR), once the domination condition $`(\varnothing, v)`$ holds for every $`v \in V`$ (that is, $`|U(v) \cap S| \ge 2`$ for RED and DET, and $`|U(v) \cap S| \ge 3`$ for ERR), every pair of vertices $`u, v \in V`$ with $`U(u) \cap U(v) = \varnothing`$—in particular whenever $`d_G(u,v) \ge 3`$—is automatically distinguishable.

**Proof.** If $`d_G(u,v) \ge 3`$, then $`N[u] \cap N[v] = \varnothing`$, hence $`U(u) \cap U(v) = \varnothing`$. Whenever $`U(u) \cap U(v) = \varnothing`$, we have $`C(u,v) = \varnothing`$, $`a = |U(u) \cap S|`$, and $`b = |U(v) \cap S|`$. Under RED and DET, domination gives $`a, b \ge 2`$, so $`a + b + c \ge 4 \ge 2`$ and $`\max(a,b) + c \ge 2`$. Under ERR, domination gives $`a, b \ge 3`$, so $`a + b + c \ge 6 \ge 3`$. ∎

### Agreement with quoted published characterizations

The published characterization compared here is Jean and Seo's theorem for RED:LD [3, Theorem 2] (repeated in [4, Theorem 1.2]), which states that $`S \subseteq V(G)`$ is a RED:LD set if and only if:
- (i) $`\forall v \in V(G),\ |N[v] \cap S| \ge 2`$;
- (ii) $`\forall v \in S`$ and $`\forall u \in V(G) - S,\ |((N(v) \cap S) \triangle (N(u) \cap S)) - \{v\}| \ge 1`$;
- (iii) $`\forall v, u \in V(G) - S`$ with $`u \ne v,\ |(N(v) \cap S) \triangle (N(u) \cap S)| \ge 2`$.

Lemma 1 for RED:LD agrees identically with (i)–(iii). Indeed, $`(\varnothing, v)`$ gives $`|N[v] \cap S| \ge 2`$, which is (i). For distinct $`u, v \in V`$, a detector $`w \in S \setminus \{u,v\}`$ lies in $`D(u,v)`$ if and only if $`w \in (N(u) \cap S) \triangle (N(v) \cap S)`$, while $`u \in D(u,v)`$ iff $`u \in S`$ (since $`r_u(u) = 2 \ne r_v(u) \in \{0,1\}`$) and similarly $`v \in D(u,v)`$ iff $`v \in S`$. Thus
```math
a + b + c = |S \cap \{u,v\}| + |((N(u) \cap S) \triangle (N(v) \cap S)) \setminus \{u,v\}|.
```
When both $`u, v \in S`$, this is at least 2 automatically; when $`v \in S`$ and $`u \notin S`$, requiring $`a + b + c \ge 2`$ reduces to (ii); and when $`u, v \notin S`$, it reduces to (iii).

For IC and OLD, where $`C(u,v) = \varnothing`$, Lemma 1 reduces immediately to the neighbourhood set-difference conditions:
- **RED:IC / RED:OLD**: $`|U(v) \cap S| \ge 2`$ and $`|(U(u) \triangle U(v)) \cap S| \ge 2`$;
- **DET:IC / DET:OLD**: $`|U(v) \cap S| \ge 2`$ and $`\max(|(U(u) \setminus U(v)) \cap S|,\ |(U(v) \setminus U(u)) \cap S|) \ge 2`$;
- **ERR:IC / ERR:OLD**: $`|U(v) \cap S| \ge 3`$ and $`|(U(u) \triangle U(v)) \cap S| \ge 3`$.

For DET:IC, DET:LD, ERR:OLD and RED:IC we did not compare Lemma 1 word for word with the published characterization theorems, only with the definitions.

## 2. Window certificates and lower density

Fix one of the four grids $`G = (V, E)`$ with translation lattice $`\Lambda`$ and orbit representatives $`R`$, so $`V = \bigsqcup_{r \in R} V_r`$ where $`V_r = \Lambda + r`$. For a finite window $`W \subset V`$ that meets every orbit $`V_r`$ in a nonempty set $`W_r = W \cap V_r`$, let $`X \subseteq \{0,1\}^W`$ be a set of locally admissible patterns such that for every valid code $`S \subseteq V`$ and every lattice translation $`\tau \in \Lambda`$, the translated pattern $`x_\tau \in \{0,1\}^W`$ given by $`(x_\tau)_w = \mathbf{1}_S(w + \tau)`$ belongs to $`X`$. Specifically, taking $`I(W) = \{z \in V : N[z] \subseteq W\}`$, we let $`X`$ consist of all $`x \in \{0,1\}^W`$ satisfying the pairwise conditions of Lemma 1 for $`(\varnothing, v)`$ ($`v \in I(W)`$) and for all pairs $`u, v \in I(W)`$ with $`1 \le d_G(u,v) \le 2`$. (For OLD, testing $`I(W)`$ rather than $`\{z : N(z) \subseteq W\}`$ can only enlarge $`X`$, which preserves soundness of any lower bound; in our OLD certificate the two sets coincide.)

Define the **orbit-balanced detector weight** $`c : \{0,1\}^W \to \mathbb Q`$ by
```math
c(x) = \frac{1}{|R|} \sum_{r \in R} \frac{1}{|W_r|} \sum_{w \in W_r} x_w.
```
For SQ, TRI, and K ($`|R| = 1`$), $`c(x) = \frac{1}{|W|} \sum_{w \in W} x_w`$. For HEX ($`|R| = 2`$), $`c(x)`$ averages the detector fractions on the even orbit $`W_0`$ and the odd orbit $`W_1`$, giving both vertex orbits equal total weight $`1/2`$.

Let $`H`$ be a finite nonempty set of affine maps $`h(v) = A_h v + d_h`$ ($`A_h \in GL_2(\mathbb Z)`$, $`d_h \in \mathbb Z^2`$) such that every $`h \in H`$ is a global graph automorphism of $`G`$ satisfying $`h(W) = W`$ and $`A_h(\Lambda) = \Lambda`$. For $`x \in \{0,1\}^W`$, define $`h \cdot x \in \{0,1\}^W`$ by $`(h \cdot x)_z = x_{h^{-1}(z)}`$.

Let $`(t_q, L_q, \phi_q)_{q=1}^s`$ be a finite collection of **translation potentials**, where each $`t_q \in \Lambda`$, each $`L_q \subseteq W`$ satisfies $`L_q + t_q \subseteq W`$, and $`\phi_q : \{0,1\}^{L_q} \to \mathbb Q`$. For $`y \in \{0,1\}^W`$, write $`y|_{L_q} = (y_w)_{w \in L_q}`$ and $`y|_{L_q + t_q} = (y_{w + t_q})_{w \in L_q}`$, and define the **translation difference**
```math
\Delta_q(y) = \phi_q(y|_{L_q}) - \phi_q(y|_{L_q + t_q}).
```

**Theorem 1 (PROVED).** Suppose $`\theta \in \mathbb Q`$ satisfies the local inequality
```math
\frac{1}{|H|} \sum_{h \in H} \left( c(h \cdot x) - \sum_{q=1}^s \Delta_q(h \cdot x) \right) \ge \theta \qquad \text{for every } x \in X. \qquad\text{(1)}
```
Then:
1. For every valid code $`S \subseteq V`$ and every finite nonempty subset $`\Omega \subset \Lambda`$, setting $`V(\Omega) = \bigsqcup_{\tau \in \Omega} (\tau + R)`$,
```math
\frac{|S \cap V(\Omega)|}{|V(\Omega)|} \ge \theta - \frac{1}{|\Omega|} \left( \max_{h \in H,\, z \in W} |\Omega \triangle (\Omega + \sigma_h(z))| + \frac{1}{|H|} \sum_{h \in H} \sum_{q=1}^s M_q\,|\Omega \triangle (\Omega + A_h^{-1} t_q)| \right), \qquad\text{(2)}
```
where $`M_q = \max_{y \in \{0,1\}^{L_q}} |\phi_q(y)|`$ and each $`\sigma_h(z) \in \Lambda`$ depends only on $`h`$ and $`z`$.
2. For every valid code $`S \subseteq V`$ (periodic or nonperiodic), uniformly over centres $`v_0 \in V`$,
```math
\frac{|S \cap B_G(v_0, r)|}{|B_G(v_0, r)|} \ge \theta - O(1/r) \qquad (r \to \infty), \qquad\text{(3)}
```
where $`B_G(v_0, r) = \{v \in V : d_G(v_0, v) \le r\}`$, with the implied constant depending only on the certificate. In particular, the lower density satisfies
```math
\underline{D}(S) = \liminf_{r \to \infty} \frac{|S \cap B_G(v_0, r)|}{|B_G(v_0, r)|} \ge \theta,
```
and the same lower bound holds along coordinate boxes $`[-n, n]^2`$, growing rectangles, and any Følner sequence of subsets of $`\Lambda`$.
3. If $`S`$ is invariant under a finite-index sublattice $`\Lambda' \subseteq \Lambda`$ with fundamental domain $`F`$ ($`|F| = |R|\,[\Lambda : \Lambda']`$), then $`|S \cap F| / |F| \ge \theta`$.

**Proof.** Let $`S \subseteq V`$ be any valid code. Because every translation $`\tau \in \Lambda`$ is a graph automorphism of $`G`$, the pattern $`x_\tau \in \{0,1\}^W`$ defined by $`(x_\tau)_w = \mathbf{1}_S(w + \tau)`$ belongs to $`X`$. Summing (1) over all $`\tau \in \Omega`$ yields
```math
\theta\,|\Omega| \le \frac{1}{|H|} \sum_{h \in H} \sum_{\tau \in \Omega} c(h \cdot x_\tau) - \frac{1}{|H|} \sum_{h \in H} \sum_{q=1}^s \sum_{\tau \in \Omega} \Delta_q(h \cdot x_\tau). \qquad\text{(4)}
```

**Orbit action and detector sum.** Fix $`h(v) = A_h v + d_h \in H`$. Because $`A_h(\Lambda) = \Lambda`$, the inverse map $`h^{-1}`$ sends each coset $`V_r = \Lambda + r`$ onto a coset $`\Lambda + h^{-1}(r)`$ of $`\Lambda`$. Since $`h^{-1}`$ is a bijection on $`V = \bigsqcup_{r \in R} V_r`$, there is a bijection $`\pi_h : R \to R`$ such that $`h^{-1}(V_r) = V_{\pi_h(r)}`$ for every $`r \in R`$. (On HEX, where $`V = V_0 \sqcup V_1`$ is the bipartition of a connected bipartite graph, any global graph automorphism either preserves both orbits or swaps them uniformly.) Thus for each $`r \in R`$ and each $`z \in W_r`$, there is a unique lattice vector $`\sigma_h(z) \in \Lambda`$ such that $`h^{-1}(z) = \pi_h(r) + \sigma_h(z)`$.

For each $`z \in W_r`$, we have $`(h \cdot x_\tau)_z = (x_\tau)_{h^{-1}(z)} = \mathbf{1}_S(\pi_h(r) + \sigma_h(z) + \tau)`$, so
```math
\begin{aligned}
\sum_{\tau \in \Omega} (h \cdot x_\tau)_z &= |S \cap (\pi_h(r) + \Omega + \sigma_h(z))| \\
&\le |S \cap (\pi_h(r) + \Omega)| + |(\Omega + \sigma_h(z)) \setminus \Omega| \\
&\le |S \cap (\pi_h(r) + \Omega)| + |\Omega \triangle (\Omega + \sigma_h(z))|.
\end{aligned}
```
Averaging over $`z \in W_r`$, then averaging over $`r \in R`$ and using that $`\pi_h`$ is a bijection on $`R`$ so $`\sum_{r \in R} |S \cap (\pi_h(r) + \Omega)| = |S \cap V(\Omega)|`$, we obtain
```math
\sum_{\tau \in \Omega} c(h \cdot x_\tau) \le \frac{|S \cap V(\Omega)|}{|R|} + \max_{z \in W} |\Omega \triangle (\Omega + \sigma_h(z))|. \qquad\text{(5)}
```

**Telescoping of translation differences.** Fix $`h \in H`$ and a potential $`(t_q, L_q, \phi_q)`$. Because $`h`$ is affine with $`A_h(\Lambda) = \Lambda`$, for every $`w \in L_q`$ we have
```math
h^{-1}(w + t_q) = A_h^{-1}(w + t_q - d_h) = h^{-1}(w) + t'_{h,q}, \qquad t'_{h,q} = A_h^{-1} t_q \in \Lambda.
```
Define $`F_{h,q} : \Lambda \to \mathbb Q`$ by $`F_{h,q}(\tau) = \phi_q\big((\mathbf{1}_S(h^{-1}(w) + \tau))_{w \in L_q}\big)`$. Then $`|F_{h,q}(\tau)| \le M_q`$ for all $`\tau \in \Lambda`$, and
```math
\Delta_q(h \cdot x_\tau) = \phi_q\big((\mathbf{1}_S(h^{-1}(w) + \tau))_{w \in L_q}\big) - \phi_q\big((\mathbf{1}_S(h^{-1}(w) + \tau + t'_{h,q}))_{w \in L_q}\big) = F_{h,q}(\tau) - F_{h,q}(\tau + t'_{h,q}).
```
Summing over $`\tau \in \Omega`$, every term with both $`\tau \in \Omega`$ and $`\tau + t'_{h,q} \in \Omega`$ cancels identically:
```math
\sum_{\tau \in \Omega} \Delta_q(h \cdot x_\tau) = \sum_{\tau \in \Omega \setminus (\Omega + t'_{h,q})} F_{h,q}(\tau) - \sum_{\tau \in (\Omega + t'_{h,q}) \setminus \Omega} F_{h,q}(\tau).
```
Consequently,
```math
\left| \sum_{\tau \in \Omega} \Delta_q(h \cdot x_\tau) \right| \le M_q\,|\Omega \triangle (\Omega + t'_{h,q})|. \qquad\text{(6)}
```
Substituting (5) and (6) into (4), dividing by $`|\Omega|`$, and recalling that $`|V(\Omega)| = |R|\,|\Omega|`$ gives (2).

**Summation over large balls and arbitrary sets.** Let $`v_0 \in V`$ and $`r \ge 1`$, and set $`\Omega_r = \{\tau \in \Lambda : \tau + R \subseteq B_G(v_0, r)\}`$. Then $`V(\Omega_r) \subseteq B_G(v_0, r)`$. For every $`v \in B_G(v_0, r) \setminus V(\Omega_r)`$, writing $`v = \tau + r_1`$ with $`\tau \in \Lambda, r_1 \in R`$, there exists $`r_2 \in R`$ with $`\tau + r_2 \notin B_G(v_0, r)`$; since $`d_G(r_1, r_2) \le 1`$, the triangle inequality gives $`d_G(v_0, v) = r`$. Similarly, for any fixed $`\delta \in \Lambda`$, let $`D_\delta = d_G(0, \delta)`$. Because translation by $`\delta`$ is a graph automorphism, $`d_G(v, v + \delta) = D_\delta`$ for all $`v \in V`$. If $`\tau \in \Omega_r \setminus (\Omega_r + \delta)`$, then $`\tau + R \subseteq B_G(v_0, r)`$ while some $`r_1 \in R`$ has $`d_G(v_0, \tau - \delta + r_1) \ge r + 1`$, so $`v = \tau + r_1 \in \tau + R`$ satisfies $`r - D_\delta < d_G(v_0, v) \le r`$; if $`\tau \in (\Omega_r + \delta) \setminus \Omega_r`$, then $`(\tau - \delta) + R \subseteq B_G(v_0, r)`$ while some $`r_1 \in R`$ has $`d_G(v_0, \tau + r_1) \ge r + 1`$, so $`v = \tau + r_1 \in \tau + R`$ satisfies $`r < d_G(v_0, v) \le r + D_\delta`$. Because distinct translates $`\tau + R`$ are disjoint, $`|\Omega_r \triangle (\Omega_r + \delta)| \le |B_G(v_0, r + D_\delta) \setminus B_G(v_0, r - D_\delta)|`$.

In all four grids, the ball sizes are independent of $`v_0`$ (by vertex-transitivity for SQ, TRI, K, and by the parity-swapping automorphism $`(x,y) \mapsto (x, 1-y)`$ for HEX):
- SQ: $`d_{\rm SQ}((0,0),(x,y)) = |x| + |y|`$, $`|B_{\rm SQ}(v_0, r)| = 1 + 2r(r+1)`$;
- TRI: $`d_{\rm TRI}((0,0),(x,y)) = \max(|x|, |y|, |x-y|)`$, $`|B_{\rm TRI}(v_0, r)| = 1 + 3r(r+1)`$;
- K: $`d_{\rm K}((0,0),(x,y)) = \max(|x|, |y|)`$, $`|B_{\rm K}(v_0, r)| = (2r+1)^2`$;
- HEX: on $`V_0`$, the distance-2 graph on $`\Lambda`$ is isomorphic to TRI, giving $`d_{\rm HEX}((0,0), i t_1 + j t_2) = 2\max(|i|, |j|, |i+j|)`$, and $`|B_{\rm HEX}(v_0, r)| = 1 + \frac{3}{2} r(r+1)`$.

In each case, $`|B_G(v_0, r)| = \Theta(r^2)`$ and for any fixed $`C \ge 1`$, the shell $`B_G(v_0, r + C) \setminus B_G(v_0, r - C)`$ has $`O(Cr)`$ vertices uniformly in $`v_0`$. Therefore $`|B_G(v_0, r) \setminus V(\Omega_r)| = O(r)`$, $`|V(\Omega_r)| = |B_G(v_0, r)| - O(r) = \Theta(r^2)`$, and $`|\Omega_r \triangle (\Omega_r + \delta)| = O(r)`$ for each of the finitely many shifts $`\delta`$ in (2). Since $`|S \cap B_G(v_0, r)| \ge |S \cap V(\Omega_r)|`$, applying (2) to $`\Omega_r`$ yields
```math
\frac{|S \cap B_G(v_0, r)|}{|B_G(v_0, r)|} \ge \frac{|V(\Omega_r)|}{|B_G(v_0, r)|} \cdot \frac{|S \cap V(\Omega_r)|}{|V(\Omega_r)|} \ge (1 - O(1/r))(\theta - O(1/r)) = \theta - O(1/r),
```
proving (3) and the lower-density bound. The same calculation applies to coordinate boxes $`[-n, n]^2`$, growing rectangles with both sides tending to infinity, and any Følner sequence $`\Omega_n \subset \Lambda`$ satisfying $`|\Omega_n \triangle (\Omega_n + \delta)| / |\Omega_n| \to 0`$ for every $`\delta \in \Lambda`$.

**Periodic specialization.** If $`S`$ is $`\Lambda'`$-periodic, take $`\Omega`$ to be a system of coset representatives of $`\Lambda / \Lambda'`$ in (4). Then $`x_\tau`$ depends only on $`\tau \bmod \Lambda'`$, so every translated sum in (5) and (6) wraps around with zero boundary error: $`\sum_{\tau \in \Omega} c(h \cdot x_\tau) = |S \cap F| / |R|`$ and $`\sum_{\tau \in \Omega} \Delta_q(h \cdot x_\tau) = 0`$, giving $`|S \cap F| / |F| \ge \theta`$. ∎

Conversely, if a $`\Lambda'`$-periodic valid code $`S`$ has $`k`$ detectors in a fundamental domain $`F`$ of $`|F| = |R|\,[\Lambda : \Lambda']`$ vertices, tiling $`B_G(v_0, r)`$ by translates of $`F`$ leaves at most $`O(r)`$ boundary vertices, so $`\lim_{r \to \infty} |S \cap B_G(v_0, r)| / |B_G(v_0, r)| = k / |F|`$ exists uniformly in $`v_0`$.

## 3. Results and explicit periodic constructions

### Main table

The table below collects all ten certified results. All counts and exact bounds were recomputed directly from the JSON certificates and periodic constructions. For the hexagonal grid, each translation cell of $`\Lambda`$ contains 2 vertices (one in each parity orbit), so the final column lists the sublattice index $`[\Lambda : \Lambda']`$ together with the fundamental-domain vertex count $`2[\Lambda : \Lambda']`$.

| Problem | Value / interval | Published interval (source) | $`\lvert W\rvert `$ (interior) | Admissible patterns | Symmetries $`\lvert H\rvert `$ | Periodic set index |
|---|---|---|---:|---:|---|---:|
| DET:IC(SQ) | $`14/23`$ | $`[10/17, 11/18]`$ [1, Thm 4.3] | 21 (9) | 170,963 | 8 ($`D_4`$) | 23 (14/23) |
| DET:IC(TRI) | $`8/15`$ | $`[30/61, 8/15]`$ [1, Thm 4.3] | 20 (6) | 204,488 | 2 ($`C_2`$) | 15 (8/15) |
| DET:IC(HEX) | $`3/4`$ | $`[12/17, 3/4]`$ [1, Thm 4.3] | 18 (8) | 3,180 | 2 ($`C_2`$) | 2 (4 verts, 3/4) |
| DET:LD(HEX) | $`5/8`$ | $`(3/5, 5/8]`$ [2, Sec 4] | 18 (8) | 23,120 | 2 ($`C_2`$) | 8 (16 verts, 10/16) |
| DET:LD(K) | $`3/8`$ | $`[3/11, 3/8]`$, conj. $`\ge 15/44`$ [4, 5] | 16 (4) | 49,732 | 8 ($`D_4`$) | 8 (3/8) |
| RED:LD(SQ) | $`7/16`$ | $`[2/5, 7/16]`$ [3, Thm 20; 4] | 16 (6) | 25,322 | 4 ($`D_2`$) | 16 (7/16) |
| ERR:OLD(SQ) | $`7/8`$ | $`[6/7, 7/8]`$ [6, Thm 4.1] | 20 (6) | 2,704 | 4 ($`D_2`$) | 8 (7/8) |
| RED:IC(K) | $`1/3`$ | $`[3/11, 1/3]`$ [7] | 16 (4) | 44,579 | 8 ($`D_4`$) | 3 (1/3) |
| RED:IC(HEX) | $`[28/45, 17/27]`$ | $`[4/7, 2/3]`$ [8, Thm 13] | 16 (8) | 4,553 | 2 ($`D_1`$) | 27 (54 verts, 34/54) |
| DET:IC(K) | $`[35/72, 1/2]`$ | $`[40/99, 1/2]`$ [1, Thm 4.3] | 20 (6) | 257,774 | 4 ($`D_2`$) | — ($`1/2`$ from [1]) |

For numerical comparison: $`10/17 \approx 0.5882 < 14/23 \approx 0.6087 < 11/18 \approx 0.6111`$; $`4/7 \approx 0.5714 < 28/45 \approx 0.6222 < 17/27 \approx 0.6296 < 2/3 \approx 0.6667`$; and $`40/99 \approx 0.4040 < 35/72 \approx 0.4861 < 1/2`$. Also $`3/8 = 0.375`$ proves Jean and Seo's Conjecture 4.1 of [4], Conjecture 5.1 of [5] ($`15/44 \approx 0.3409 \le {\rm DET:LD}(K)`$) [5].

### Windows and symmetry groups

The ten certificate windows $`W`$ and their global automorphism groups $`H`$ (all verified to satisfy $`h(W) = W`$, $`A_h(\Lambda) = \Lambda`$, and global adjacency preservation on $`G`$) are:

- `SQ_IC_D` (21): $`[-1,3]^2 \setminus \{(-1,-1),(3,-1),(-1,3),(3,3)\}`$, interior $`\{0,1,2\}^2`$; $`H \cong D_4`$ (all 8 reflections and rotations about $`(1,1)`$).
- `TRI_IC_D` (20): $`\{0,\dots,4\} \times \{0,\dots,3\}`$, interior $`\{1,2,3\} \times \{1,2\}`$; $`H \cong C_2 = \{{\rm id},\ (x,y) \mapsto (4-x, 3-y)\}`$.
- `HEX_IC_D` and `HEX_LD_D` (18 each): $`\{0,\dots,5\} \times \{0,1,2\}`$ (9 even and 9 odd vertices), interior $`\{(1,1),(1,2),(2,0),(2,1),(3,1),(3,2),(4,0),(4,1)\}`$; $`H \cong C_2 = \{{\rm id},\ (x,y) \mapsto (5-x, 2-y)\}`$ (swaps parity orbits since $`5+2`$ is odd).
- `K_LD_D` and `K_IC_R` (16 each): $`\{0,1,2,3\}^2`$, interior $`\{1,2\}^2`$; $`H \cong D_4`$ (all 8 symmetries about $`(3/2, 3/2)`$).
- `SQ_LD_R` (16): $`([-1,3] \times [-1,2]) \setminus \{(-1,-1),(3,-1),(-1,2),(3,2)\}`$, interior $`\{0,1,2\} \times \{0,1\}`$; $`H \cong D_2`$ (reflections across $`x = 1`$ and $`y = 1/2`$).
- `SQ_OLD_E` (20): $`\{0,1,2,3\} \times \{0,1,2,3,4\}`$, interior $`\{1,2\} \times \{1,2,3\}`$; $`H \cong D_2`$ (reflections across $`x = 3/2`$ and $`y = 2`$).
- `HEX_IC_R` (16): $`(\{-1,\dots,4\} \times \{0,1\}) \cup \{(1,-1),(3,-1),(1,2),(3,2)\}`$ (8 even and 8 odd vertices), interior $`\{0,1,2,3\} \times \{0,1\}`$; $`H \cong D_1 = \{{\rm id},\ (x,y) \mapsto (x, 1-y)\}`$ (swaps parity orbits).
- `K_IC_D` (20): $`\{0,\dots,4\} \times \{0,\dots,3\}`$, interior $`\{1,2,3\} \times \{1,2\}`$; $`H \cong D_2`$ (reflections across $`x = 2`$ and $`y = 3/2`$).

### Explicit periodic sets

Each periodic construction below is invariant under the sublattice $`\Lambda' = \mathbb Z p_1 \oplus \mathbb Z p_2 \subseteq \Lambda`$ with $`p_1 = a t_1`$ and $`p_2 = b t_1 + d t_2`$ ($`[\Lambda : \Lambda'] = ad`$). Its fundamental domain is
```math
F = \{r + i t_1 + j t_2 : 0 \le i < a,\ 0 \le j < d,\ r \in R\},
```
so every vertex $`v \in V`$ has a unique translate in $`F`$ modulo $`\Lambda'`$. Below we give $`p_1, p_2`$, the exact detector subset $`S \cap F`$, and (where compact) a congruence or row-by-row bit pattern so that a reader can check Lemma 1 directly on $`F`$ and its distance-2 neighbourhood.

1. **DET:IC on SQ (density $`14/23`$, new upper bound).**
   Periods $`p_1 = (23, 0)`$, $`p_2 = (7, 1)`$ (index 23). Every $`(x,y) \in \mathbb Z^2`$ reduces modulo $`\Lambda'`$ to $`((x - 7y) \bmod 23,\ 0)`$. A vertex $`(x,y)`$ is a detector if and only if
   ```math
   (x - 7y) \bmod 23 \in \{0, 3, 6, 7, 8, 9, 10, 11, 12, 13, 16, 19, 20, 22\}.
   ```
   Equivalently, on row $`y = 0`$ ($`x = 0, \dots, 22`$) the bitstring is `10010011111111001001101` (14 detectors in 23 vertices).

2. **DET:IC on TRI (density $`8/15`$).**
   Periods $`p_1 = (3, 0)`$, $`p_2 = (1, 5)`$ (index 15). On $`F = \{0,1,2\} \times \{0,1,2,3,4\}`$, the 8 detectors are $`(1,0), (2,0), (1,1), (0,2), (1,3), (2,3), (1,4), (2,4)`$. Listing rows $`y = 0, 1, 2, 3, 4`$ for $`x = 0, 1, 2`$:
   ~~~text
   y=0: 011
   y=1: 010
   y=2: 100
   y=3: 011
   y=4: 011
   ~~~

3. **DET:IC on HEX (density $`3/4`$).**
   Periods $`p_1 = (2, 0) = t_1`$, $`p_2 = (2, 2) = 2t_2`$ (sublattice index 2; 4 vertices in $`F = \{(0,0),(1,0),(1,1),(2,1)\}`$). The 3 detectors in $`F`$ are $`(0,0), (1,0), (1,1)`$. Globally,
   ```math
   S = \mathbb Z^2 \setminus \{(x,y) \in \mathbb Z^2 : x \equiv 0 \pmod 2,\ y \equiv 1 \pmod 2\}.
   ```

4. **DET:LD on HEX (density $`5/8`$).**
   Periods $`p_1 = (8, 0) = 4t_1`$, $`p_2 = (4, 2) = t_1 + 2t_2`$ (sublattice index 8; 16 vertices in $`F`$). The 10 detectors in $`F`$ are $`(0,0), (1,0), (3,0), (4,0), (6,0)`$ on $`y = 0`$ and $`(1,1), (3,1), (4,1), (6,1), (8,1)`$ on $`y = 1`$. Listing consecutive $`x`$-coordinates in each row of $`F`$:
   ~~~text
   y=0 (x=0..7): 11011010
   y=1 (x=1..8): 10110101
   ~~~

5. **DET:LD on K (density $`3/8`$).**
   Periods $`p_1 = (4, 0)`$, $`p_2 = (2, 2)`$ (index 8). On $`F = \{0,1,2,3\} \times \{0,1\}`$, the 3 detectors are $`(3,0), (1,1), (2,1)`$:
   ~~~text
   y=0 (x=0..3): 0001
   y=1 (x=0..3): 0110
   ~~~

6. **RED:LD on SQ (density $`7/16`$).**
   Periods $`p_1 = (4, 0)`$, $`p_2 = (2, 4)`$ (index 16). On $`F = \{0,1,2,3\}^2`$, the 7 detectors are $`(1,0), (0,1), (2,1), (3,1), (1,2), (1,3), (3,3)`$:
   ~~~text
   y=0: 0100
   y=1: 1011
   y=2: 0100
   y=3: 0101
   ~~~
   (The companion report AMR-2026-210 exhibits an $`8 \times 4`$ rectangular-period tile of density $`14/32 = 7/16`$.)

7. **ERR:OLD on SQ (density $`7/8`$).**
   Periods $`p_1 = (4, 0)`$, $`p_2 = (1, 2)`$ (index 8). On $`F = \{0,1,2,3\} \times \{0,1\}`$, the 7 detectors are all vertices except $`(1,1)`$:
   ~~~text
   y=0: 1111
   y=1: 1011
   ~~~
   Globally, $`S = \mathbb Z^2 \setminus \big((1,1) + \mathbb Z(4,0) + \mathbb Z(1,2)\big)`$.

8. **RED:IC on K (density $`1/3`$).**
   Periods $`p_1 = (3, 0)`$, $`p_2 = (1, 1)`$ (index 3). On $`F = \{(0,0),(1,0),(2,0)\}`$, the unique detector is $`(0,0)`$. Globally,
   ```math
   S = \{(x,y) \in \mathbb Z^2 : x \equiv y \pmod 3\}.
   ```

9. **RED:IC on HEX (density $`17/27`$, new upper bound).**
   Periods $`p_1 = (18, 0) = 9t_1`$, $`p_2 = (9, 3) = 3t_1 + 3t_2`$ (sublattice index 27; 54 vertices in $`F`$). Listing consecutive $`x`$-coordinates in each of the three rows of $`F`$:
   ~~~text
   y=0 (x=0..17): 011100111010101110   (11 detectors)
   y=1 (x=1..18): 111100101111101001   (12 detectors)
   y=2 (x=2..19): 010111100100111101   (11 detectors)
   ~~~
   Explicitly, the 34 detectors in $`F`$ are: on $`y = 0`$, $`x \in \{1,2,3,6,7,8,10,12,14,15,16\}`$; on $`y = 1`$, $`x \in \{1,2,3,4,7,9,10,11,12,13,15,18\}`$; on $`y = 2`$, $`x \in \{3,5,6,7,8,11,14,15,16,17,19\}`$.

For **DET:IC on K**, no periodic construction is included here; the upper bound $`1/2`$ is cited from Jean and Seo [1, Theorem 4.3].

## 4. What is proved, what is computed, reproduction, and controls

### Division between proof and computation

- **Proved (Sections 1–2):** Lemma 1 (pairwise report-vector criteria and equivalence with the quoted RED:LD characterization), Lemma 2 (reduction to graph distance at most 2), Theorem 1 (from any verified rational local inequality (1) to lower-density bounds for arbitrary sets over large balls and Følner exhaustions, including the two-orbit hexagonal grid), and the periodic density corollary.
- **Computed:** For each of the ten certificates in `certs/*.json`, the local inequality (1) is checked by enumerating all locally admissible patterns $`x \in X`$ and verifying that the minimum of the symmetrized left-hand side of (1) equals the rational target $`\theta`$. The linear programs and integer programs used to discover the certificates and periodic sets are not part of the proof; neither solver optimality nor floating-point rounding is trusted. For each of the nine periodic sets, the report-vector conditions of Lemma 1 (and literal observation-set disjointness) are checked on every vertex of $`F`$ against $`\varnothing`$ and against every vertex within graph distance 2.

### Certificate parameters and controls (COMPUTED)

Each certificate stores a positive integer denominator $`D`$ and two translation potentials corresponding to the basis shifts $`t_1, t_2`$ of $`\Lambda`$, with integer values divided by $`D`$. In the table below, the potential columns list $`|L_q|`$ and the number of nonzero entries stored in $`\phi_q`$, `Tight` counts admissible patterns attaining equality in (1), and `No-pot bound (viol)` gives the minimum and number of patterns falling below $`\theta`$ if all potentials are set to zero.

| Certificate | $`D`$ | Potentials $`(\lvert L_1\rvert :{\rm nz},\ \lvert L_2\rvert :{\rm nz})`$ | Tight | No-pot bound (viol) |
|---|---:|---|---:|---|
| `SQ_IC_D.json` | 386,400,000 | $`(16:10604,\ 16:10604)`$ | 92 | $`8/21`$ (28,474) |
| `TRI_IC_D.json` | 60,000,000 | $`(16:23097,\ 15:16830)`$ | 371 | $`7/20`$ (16,903) |
| `HEX_IC_D.json` | 144 | $`(12:101,\ 10:42)`$ | 837 | $`5/9`$ (1,762) |
| `HEX_LD_D.json` | 288 | $`(12:492,\ 10:139)`$ | 2,881 | $`4/9`$ (7,762) |
| `K_LD_D.json` | 8 | $`(12:158,\ 12:0)`$ | 3,232 | $`1/4`$ (589) |
| `SQ_LD_R.json` | 16 | $`(12:36,\ 11:38)`$ | 1,028 | $`1/4`$ (397) |
| `SQ_OLD_E.json` | 40 | $`(15:105,\ 16:104)`$ | 1,482 | $`3/5`$ (2,541) |
| `K_IC_R.json` | 12 | $`(12:41,\ 12:0)`$ | 360 | $`1/4`$ (340) |
| `HEX_IC_R.json` | 1,800,000 | $`(10:231,\ 9:164)`$ | 41 | $`7/16`$ (378) |
| `K_IC_D.json` | 576,000,000 | $`(16:27200,\ 15:17952)`$ | 228 | $`7/20`$ (5,898) |

All checks were run both with the archived NumPy verifier (`programs/check_grid.py`) and with a separate pure-Python verifier (`programs/check_exact.py`, by Google Gemini) written from scratch using arbitrary-precision integers and exact `fractions.Fraction` arithmetic. (In `programs/check_grid.py`, intermediate sums use signed 64-bit integers; on the largest certificate `K_IC_D.json`, where $`D = 576{,}000{,}000`$ and the largest stored potential magnitude is $`2{,}880{,}000{,}002`$, intermediate totals remain below $`10^{12} \ll 2^{63} - 1`$, so no overflow occurs. The pure-Python verifier avoids fixed-width integers altogether.)

The following positive and negative controls belong to `programs/check_exact.py`; they were executed and passed on all ten certificates and all nine periodic sets:

1. **Pairwise theorem cross-check:** The $`(a,b,c)`$ formulas of Lemma 1 matched literal observation-set intersection $`M_f(u) \cap M_f(v) = \varnothing`$ on all 2,016 canonical binary and ternary test vectors.
2. **Enumeration cross-checks:** Admissible pattern counts were identical whether local constraints were imposed at graph distance at most 2 or at most 3; on all four 16-vertex windows, constraint-propagated depth-first search matched an unpruned $`2^{16}`$ brute-force scan identically; and on `SQ_OLD_E.json`, testing $`N[z] \subseteq W`$ and $`N(z) \subseteq W`$ produced the same 6 interior vertices and 2,704 admissible patterns.
3. **Torus cancellation and broken-telescoping control:** Embedding a tight admissible pattern on a $`9 \times 11`$ torus of $`\Lambda`$, the exact sum of all symmetrized translation differences was identically $`0`$ for all ten certificates, and the detector-weight sum matched the exact detector count divided by $`|R|`$. Dropping the shifted potential term $`\phi_q(y|_{L_q + t_q})`$ made the torus sum nonzero on all ten certificates.
4. **Certificate sensitivity controls:** Setting all potentials to zero strictly dropped the bound on all ten certificates (table above). Because every certificate has tight admissible patterns, raising the target by the smallest grid unit fails on all ten. Perturbing a single active potential entry by $`\pm 1`$ strictly dropped the verified bound below $`\theta`$ on all ten certificates (for example: on `SQ_IC_D.json`, shifting key 8073 from $`361{,}904{,}260`$ to $`361{,}904{,}261`$ drops the bound to $`1{,}881{,}599{,}999 / 3{,}091{,}200{,}000 < 14/23`$; on `K_IC_R.json`, shifting key 30 from $`-3`$ to $`-2`$ drops it to $`31/96 < 1/3`$; on `SQ_LD_R.json`, shifting key 156 from $`4`$ to $`3`$ drops it to $`13/32 < 7/16`$).
5. **Periodic-set criticality controls:** All nine periodic sets were verified directly by constructing literal observation sets $`M_f(u)`$ and $`M_f(v)`$ (0 confusable pairs). On every one of the nine sets, deleting any single detector in $`F`$—whether as one isolated vertex in the infinite grid or periodically across its entire orbit—created confusable pairs (100% of detector orbits are critical: 14/14, 8/8, 3/3, 10/10, 3/3, 7/7, 7/7, 1/1, and 34/34). Testing every RED set under DET failed (52, 16, and 120 confusable pairs per fundamental domain for `SQ_LD_R`, `K_IC_R`, and `HEX_IC_R` respectively), and testing every DET set under ERR failed (19, 16, 3, 10, and 5 confusable pairs for `SQ_IC_D`, `TRI_IC_D`, `HEX_IC_D`, `HEX_LD_D`, and `K_LD_D` respectively).

### How to run the checks

In this folder, `sh run_checks.sh` verifies `SHA256SUMS`, runs both programs and compares their output with the saved output, which takes about half a minute. `programs/check_grid.py` needs NumPy; `programs/check_exact.py` uses the standard library only. No formal proof assistant check has been performed.

## 5. Prior work and scope

The discharging / linear-programming method for density lower bounds on infinite grids is not new: automated discharging via linear programming on grids is due to D. Stolee [9], and the toolbox Diddy of V. Salo and I. Törmä implements this approach on subshifts and grids [10, Section 7.2].

The published intervals in Section 3 come from the series of papers by D. C. Jean and S. J. Seo [1–8] (read in the text extracted from the preprints). Several journal versions of Jean and Seo's papers were not read, nor was the full text of their survey *Progress on fault-tolerant locating-dominating sets*.

Related recent work excludes several neighbouring densities from our claims:
- Redundant locating-dominating sets on the king grid have minimum density $`5/16`$ by P. Graham [11]; this result is not claimed here.
- T. Bakhodirkhodzhaev [12] treats eight other grid densities (including error-correcting OLD on the triangular and king grids, redundant OLD on the king grid, error-detecting LD on the square grid, and error-detecting OLD on the king grid); none of those is claimed here.
- The companion report AMR-2026-210 gives a proof by hand of $`{\rm RED:LD}({\rm SQ}) = 7/16`$ on a 12-vertex window.
- Our exact value $`{\rm RED:IC}({\rm K}) = 1/3`$ may already be contained in the earlier literature on robust identifying codes—in particular Honkala, Karpovsky, and Levitin [13], which was not read.

The literature review was not exhaustive, and no claim of priority or novelty is made.

## References

1. Devin C. Jean and Suk J. Seo, arXiv:2208.06052v1, Theorem 4.3.
2. Devin C. Jean and Suk J. Seo, arXiv:2212.08193v1, Section 4.
3. Devin C. Jean and Suk J. Seo, *On Redundant Locating-Dominating Sets*, arXiv:2209.04500v1, Definitions 7–8, Theorems 2 and 20.
4. Devin C. Jean and Suk J. Seo, *Fault-tolerant Locating-Dominating Sets on the Infinite King Grid*, arXiv:2201.09399v2, Theorem 1.2, Corollary 4.2 and Conjecture 4.1.
5. Devin C. Jean and Suk J. Seo, *Utilitas Mathematica* 128 (2026), 67–90, doi:10.61091/um128-04, Conjecture 5.1.
6. Devin C. Jean and Suk J. Seo, arXiv:2307.16312v1, Theorem 4.1.
7. Devin C. Jean and Suk J. Seo, arXiv:2211.14962v1 (also *JCMCC* 128).
8. Devin C. Jean and Suk J. Seo, arXiv:2112.01685v1, Theorem 13.
9. Derrick Stolee, *Automated discharging arguments for density problems in grids*, arXiv:1409.5922 (cited after [10]; not read directly).
10. Ville Salo and Ilkka Törmä, *Diddy: a Python toolbox for infinite discrete dynamical systems*, arXiv:2305.01375v1, Section 7.2.
11. Peter Graham, *Minimum-density redundant locating-dominating sets on the king grid*, doi:10.5281/zenodo.25156151.
12. Timur Bakhodirkhodzhaev, *Optimal densities and bounds for identifying, locating, and fault-tolerant codes on lattices*, doi:10.5281/zenodo.25166040.
13. Honkala, Karpovsky, and Levitin, *IEEE Transactions on Information Theory* 52 (2006), doi:10.1109/TIT.2005.862097 (not read).

## Changes

- 2026-12-27 (version 1): first version.
