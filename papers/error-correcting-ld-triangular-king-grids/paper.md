# Density bounds for error-correcting locating-dominating sets in the triangular and king grids

2026-12-27 (version 1)

> **Status.** AMR-2026-212, version 1. Computer-assisted report. Anthropic Claude found both periodic sets and initial weaker certificates (reaching $`3/7`$ up to rounding), and wrote `programs/checkcert.cpp`, `programs/check_window.py` (including the box step for these two certificates), `programs/check_cylinder.py`, and `programs/check_sets.py`. Google Gemini found the two window certificates, introduced the idea of excluding boxes of tight windows (first applied to a $`4 \times 4`$ king window, giving $`12601/29400`$), wrote `programs/mmc_cyl.cpp`, and wrote this report, which Claude then read and checked against the certificates and outputs. No human has checked anything, no formal proof assistant was used, no novelty claim is made, and there has been no independent review of the text.

## Abstract

Jean and Seo [1, p. 11] asked to improve the lower bounds on the minimum densities $`{\rm ERR:LD}\%({\rm TRI})`$ and $`{\rm ERR:LD}\%({\rm K})`$ of error-correcting locating-dominating sets in the infinite triangular and king grids. We narrow both published intervals using exact rational window certificates followed by a finite box-exclusion argument for tight windows, together with new periodic constructions.

| Grid | Published interval | Window bound | New interval | New decimals |
|---|---|---|---|---|
| `TRI` | $`[3/7,\, 1/2]`$ [1, Thm 4.7] | $`93/190`$ | $`[4519805243/9234000000,\, 24/49]`$ | $`[0.4894743,\, 0.4897959]`$ |
| `K` | $`[15/38,\, 7/16]`$ [2, Cor. 4.3] ($`[1/3,\, 7/16]`$ [1, Thm 4.8]) | $`31/72`$ | $`[8028706/18646875,\, 22/51]`$ | $`[0.4305658,\, 0.4313725]`$ |

Neither minimum density is determined. Both lower bounds apply to the lower density of arbitrary (not only periodic) valid codes over large graph balls and Følner exhaustions. We also tabulate fixed-period cylinder minima for small period vectors (computed by one program except for `K` with period $`(-3,3)`$, which is checked by two).

## 1. Definitions and pairwise condition

Both grids $`G = (V, E)`$ have vertex set $`V = \mathbb Z^2`$ and translation lattice $`\Lambda = \mathbb Z^2`$ (a single vertex orbit, $`R = \{(0,0)\}`$):

- **Triangular grid** (`TRI`, 6-regular): $`(x,y)`$ is adjacent to $`(x\pm 1, y)`$, $`(x, y\pm 1)`$, $`(x+1, y+1)`$, and $`(x-1, y-1)`$. Graph distance is $`d_{\rm TRI}((0,0),(x,y)) = \max(|x|, |y|, |x-y|)`$, and balls $`B_G(v_0, r) = \{v \in V : d_G(v_0, v) \le r\}`$ have size $`|B_{\rm TRI}(v_0, r)| = 1 + 3r(r+1)`$.
- **King grid** (`K`, 8-regular): $`(x,y)`$ is adjacent to $`(x+a, y+b)`$ for all $`(a,b) \in \{-1,0,1\}^2 \setminus \{(0,0)\}`$. Graph distance is $`d_{\rm K}((0,0),(x,y)) = \max(|x|, |y|)`$, and $`|B_{\rm K}(v_0, r)| = (2r+1)^2`$.

Write $`N(v)`$ for the open neighbourhood of $`v \in V`$ and $`N[v] = N(v) \cup \{v\}`$ for the closed neighbourhood. Let $`S \subseteq V`$ be a set of detectors and let $`u \in V \cup \{\varnothing\}`$ be the intruder state ($`\varnothing`$ denotes no intruder). For each $`w \in V`$, the fault-free LD report $`r_u(w) \in \{0,1,2\}`$ is $`2`$ if $`w = u`$, $`1`$ if $`u \in V`$ and $`w \in N(u)`$, and $`0`$ otherwise (so $`r_\varnothing \equiv 0`$). Under the **ERR** fault model (at most one arbitrary wrong report), the observation set of state $`u`$ is $`M_{\rm ERR}(u) = \{y \in \{0,1,2\}^S : d_H(y, r_u|_S) \le 1\}`$, where $`d_H`$ is Hamming distance. The set $`S`$ is an **ERR:LD** code if $`M_{\rm ERR}(u) \cap M_{\rm ERR}(v) = \varnothing`$ for all distinct $`u, v \in V \cup \{\varnothing\}`$.

For distinct $`u, v \in V \cup \{\varnothing\}`$, define the distinguishing set $`D(u,v) = \{w \in V : r_u(w) \ne r_v(w)\}`$; note that $`D(\varnothing, v) = N[v]`$.

**Lemma 1 (PROVED).** Let $`S \subseteq V`$. (1) $`S`$ is an ERR:LD code if and only if $`|D(u,v) \cap S| \ge 3`$ for all distinct $`u, v \in V \cup \{\varnothing\}`$. (2) Once $`|N[v] \cap S| \ge 3`$ holds for every $`v \in V`$, every pair $`u, v \in V`$ with $`d_G(u,v) \ge 3`$ satisfies $`|D(u,v) \cap S| \ge 3`$ automatically.

**Proof.** (1) We have $`d_H(r_u|_S, r_v|_S) = |D(u,v) \cap S|`$. If $`y \in M_{\rm ERR}(u) \cap M_{\rm ERR}(v)`$, then $`d_H(r_u|_S, r_v|_S) \le d_H(r_u|_S, y) + d_H(y, r_v|_S) \le 2`$. Conversely, if $`|D(u,v) \cap S| \le 2`$, modifying $`r_u|_S`$ to match $`r_v|_S`$ on at most one site of $`D(u,v) \cap S`$ produces $`y \in M_{\rm ERR}(u) \cap M_{\rm ERR}(v)`$. (2) If $`d_G(u,v) \ge 3`$, then $`N[u] \cap N[v] = \varnothing`$, so $`D(u,v) = N[u] \sqcup N[v]`$ and $`|D(u,v) \cap S| = |N[u] \cap S| + |N[v] \cap S| \ge 6 \ge 3`$. ∎

For any finite window $`W \subset \mathbb Z^2`$, any valid code $`S \subseteq \mathbb Z^2`$, and any translate $`\tau \in \mathbb Z^2`$, define $`x_\tau \in \{0,1\}^W`$ by $`(x_\tau)_w = \mathbf 1_S(w + \tau)`$. For every distinguishing set $`D = D(u,v)`$ ($`u \in \mathbb Z^2`$, $`v = \varnothing`$ or $`1 \le d_G(u,v) \le 2`$), the sites of $`D`$ outside $`W + \tau`$ hold at most $`|D \setminus (W + \tau)|`$ detectors, so $`x_\tau`$ must satisfy
```math
\sum_{w \in W \cap (D - \tau)} (x_\tau)_w \ge 3 - |D \setminus (W + \tau)|
```
whenever the right-hand side is positive. Letting $`X \subseteq \{0,1\}^W`$ be the set of all patterns obeying every such constraint guarantees $`x_\tau \in X`$ for every valid code $`S`$ and every $`\tau \in \mathbb Z^2`$.

## 2. Window theorem and strict improvement

Fix $`G \in \{{\rm TRI}, {\rm K}\}`$, a finite nonempty window $`W \subset \mathbb Z^2`$, and $`X \subseteq \{0,1\}^W`$ containing $`x_\tau`$ for every valid code $`S`$ and $`\tau \in \mathbb Z^2`$. Set $`c(x) = \frac{1}{|W|} \sum_{w \in W} x_w`$. Let $`\Gamma`$ be a finite nonempty set of global affine automorphisms $`\alpha(v) = A_\alpha v + d_\alpha`$ ($`A_\alpha \in GL_2(\mathbb Z)`$, $`d_\alpha \in \mathbb Z^2`$) of $`G`$ with $`\alpha(W) = W`$, acting on $`\{0,1\}^W`$ by $`(\alpha \cdot x)_z = x_{\alpha^{-1}(z)}`$. Let $`(t_q, L_q, \phi_q)_{q=1}^s`$ be translation potentials with $`t_q \in \mathbb Z^2`$, $`L_q \subseteq W`$, $`L_q + t_q \subseteq W`$, and $`\phi_q : \{0,1\}^{L_q} \to \mathbb Q`$. Define $`\Delta_q(y) = \phi_q(y|_{L_q}) - \phi_q(y|_{L_q + t_q})`$, $`M_q = \max_{y \in \{0,1\}^{L_q}} |\phi_q(y)|`$, and
```math
F(x) = c(x) - \frac{1}{|\Gamma|} \sum_{\alpha \in \Gamma} \sum_{q=1}^s \Delta_q(\alpha \cdot x).
```
For finite nonempty $`\Omega \subset \mathbb Z^2`$, abbreviate the boundary-error term by
```math
E(\Omega) = \max_{w \in W} |\Omega \triangle (\Omega + w)| + \frac{1}{|\Gamma|} \sum_{\alpha \in \Gamma} \sum_{q=1}^s M_q\,|\Omega \triangle (\Omega + A_\alpha^{-1} t_q)|.
```

**Theorem 1 (PROVED; AMR-2026-211, Theorem 1, for $`V = \Lambda = \mathbb Z^2`$ [6]).** Suppose $`F(x) \ge \theta`$ for every $`x \in X`$ ($`\theta \in \mathbb Q`$). Then for every valid code $`S \subseteq \mathbb Z^2`$ and every finite nonempty $`\Omega \subset \mathbb Z^2`$,
```math
\frac{|S \cap \Omega|}{|\Omega|} \ge \theta - \frac{E(\Omega)}{|\Omega|}.
```
In particular, uniformly over $`v_0 \in \mathbb Z^2`$, $`|S \cap B_G(v_0, r)| / |B_G(v_0, r)| \ge \theta - O(1/r)`$ as $`r \to \infty`$ (so $`\underline D(S) = \liminf_{r \to \infty} |S \cap B_G(v_0, r)| / |B_G(v_0, r)| \ge \theta`$, and the same holds along coordinate boxes, growing rectangles, and any Følner sequence in $`\mathbb Z^2`$). If $`S`$ is invariant under a finite-index sublattice $`\Lambda' \subseteq \mathbb Z^2`$ with fundamental domain $`F_0`$, then $`|S \cap F_0| / |F_0| \ge \theta`$.

**Proof.** Let $`S \subseteq \mathbb Z^2`$ be a valid code and $`\Omega \subset \mathbb Z^2`$ finite nonempty. For every $`\sigma \in \Omega`$, $`x_\sigma \in X`$. Summing $`c(x_\sigma)`$ gives
```math
\sum_{\sigma \in \Omega} c(x_\sigma) = \frac{1}{|W|} \sum_{w \in W} |S \cap (\Omega + w)| \le |S \cap \Omega| + \max_{w \in W} |\Omega \triangle (\Omega + w)|.
```
For each $`\alpha \in \Gamma`$ and $`q`$, since $`\alpha`$ is affine, $`\alpha^{-1}(w + t_q) = \alpha^{-1}(w) + t'_{\alpha,q}`$ where $`t'_{\alpha,q} = A_\alpha^{-1} t_q \in \mathbb Z^2`$. Defining $`P_{\alpha,q}(\sigma) = \phi_q\big((\mathbf 1_S(\alpha^{-1}(w) + \sigma))_{w \in L_q}\big)`$, we have $`|P_{\alpha,q}(\sigma)| \le M_q`$ and $`\Delta_q(\alpha \cdot x_\sigma) = P_{\alpha,q}(\sigma) - P_{\alpha,q}(\sigma + t'_{\alpha,q})`$. Summing over $`\sigma \in \Omega`$, all interior terms cancel, leaving $`\big|\sum_{\sigma \in \Omega} \Delta_q(\alpha \cdot x_\sigma)\big| \le M_q\,|\Omega \triangle (\Omega + t'_{\alpha,q})|`$. Combining these bounds gives
```math
\sum_{\sigma \in \Omega} F(x_\sigma) \le |S \cap \Omega| + E(\Omega).
```
Since $`F(x_\sigma) \ge \theta`$ for all $`\sigma \in \Omega`$, dividing by $`|\Omega|`$ gives the finite-set bound. For $`\Omega = B_G(v_0, r)`$ and any fixed shift $`u \in \mathbb Z^2`$, every $`\sigma \in \Omega \triangle (\Omega + u)`$ lies in the shell $`B_G(v_0, r + d_G(0,u)) \setminus B_G(v_0, r - d_G(0,u))`$, whose size is $`O(r)`$ uniformly in $`v_0`$, while $`|B_G(v_0, r)| = \Theta(r^2)`$; thus $`E(\Omega)/|\Omega| = O(1/r)`$. The same argument holds for any Følner sequence ($`|\Omega_n \triangle (\Omega_n + u)|/|\Omega_n| \to 0`$ for every $`u \in \mathbb Z^2`$). If $`S`$ is $`\Lambda'`$-periodic and $`\Omega = F_0`$ is a system of coset representatives of $`\mathbb Z^2 / \Lambda'`$, then every translated sum wraps around with zero boundary error, so $`\sum_{\sigma \in F_0} F(x_\sigma) = |S \cap F_0|`$ and $`|S \cap F_0| / |F_0| \ge \theta`$. ∎

**Theorem 2 (PROVED; strict improvement via box exclusion).** Under the hypotheses of Theorem 1, let $`T = \{x \in X : F(x) = \theta\}`$ be the set of tight patterns, and suppose $`F(x) \ge \theta + \varepsilon`$ for every $`x \in X \setminus T`$, with $`\varepsilon \in \mathbb Q_{>0}`$. Let $`B = \{0, \dots, L-1\} \times \{0, \dots, H-1\} \subset \mathbb Z^2`$ ($`|B| = HL`$), and suppose that no valid code $`S \subseteq \mathbb Z^2`$ has $`x_b \in T`$ for all $`b \in B`$. Then for every valid code $`S \subseteq \mathbb Z^2`$ and every finite nonempty $`\Omega \subset \mathbb Z^2`$,
```math
\frac{|S \cap \Omega|}{|\Omega|} \ge \theta + \frac{\varepsilon}{HL} - \frac{1}{|\Omega|} \left( E(\Omega) + \frac{\varepsilon}{HL} \sum_{b \in B} |\Omega \triangle (\Omega - b)| \right).
```
Consequently, uniformly over $`v_0 \in \mathbb Z^2`$, $`|S \cap B_G(v_0, r)| / |B_G(v_0, r)| \ge \theta + \frac{\varepsilon}{HL} - O(1/r)`$ as $`r \to \infty`$ (so $`\underline D(S) \ge \theta + \frac{\varepsilon}{HL}`$, and the same holds along any Følner sequence), and every $`\Lambda'`$-periodic valid code satisfies $`|S \cap F_0| / |F_0| \ge \theta + \frac{\varepsilon}{HL}`$.

**Proof.** Let $`S \subseteq \mathbb Z^2`$ be a valid code and set $`g(\sigma) = F(x_\sigma) - \theta`$ for $`\sigma \in \mathbb Z^2`$. Since $`x_\sigma \in X`$, we have $`g(\sigma) \ge 0`$ everywhere. For any $`\tau \in \mathbb Z^2`$, the translate $`S - \tau`$ is also a valid code, so by hypothesis there exists $`b \in B`$ with $`x_{\tau + b} \notin T`$, hence $`g(\tau + b) \ge \varepsilon`$ and therefore $`\sum_{b \in B} g(\tau + b) \ge \varepsilon`$.

Given finite nonempty $`\Omega \subset \mathbb Z^2`$, let $`\Omega_B = \{\tau \in \mathbb Z^2 : \tau + B \subseteq \Omega\} = \bigcap_{b \in B} (\Omega - b)`$. Because $`(0,0) \in B`$, we have $`\Omega_B \subseteq \Omega`$ and $`\Omega \setminus \Omega_B = \bigcup_{b \in B} (\Omega \setminus (\Omega - b))`$, whence
```math
|\Omega_B| = |\Omega| - |\Omega \setminus \Omega_B| \ge |\Omega| - \sum_{b \in B} |\Omega \setminus (\Omega - b)| \ge |\Omega| - \sum_{b \in B} |\Omega \triangle (\Omega - b)|.
```
Every $`\sigma \in \Omega`$ equals $`\tau + b`$ ($`\tau \in \Omega_B`$, $`b \in B`$) in at most $`|B| = HL`$ ways (at most one $`\tau = \sigma - b`$ per $`b \in B`$). Since $`g(\sigma) \ge 0`$ for all $`\sigma \in \Omega`$,
```math
HL \sum_{\sigma \in \Omega} g(\sigma) \ge \sum_{\tau \in \Omega_B} \sum_{b \in B} g(\tau + b) \ge \varepsilon |\Omega_B|.
```
Dividing by $`HL`$, adding $`\theta |\Omega|`$, and applying $`\sum_{\sigma \in \Omega} F(x_\sigma) \le |S \cap \Omega| + E(\Omega)`$ from Theorem 1 gives
```math
|S \cap \Omega| + E(\Omega) \ge \sum_{\sigma \in \Omega} F(x_\sigma) = \theta |\Omega| + \sum_{\sigma \in \Omega} g(\sigma) \ge \left(\theta + \frac{\varepsilon}{HL}\right) |\Omega| - \frac{\varepsilon}{HL} \sum_{b \in B} |\Omega \triangle (\Omega - b)|.
```
Dividing by $`|\Omega|`$ proves the finite-set bound. Since $`B`$ is finite, $`|\Omega \triangle (\Omega - b)| / |\Omega| = O(1/r)`$ for $`\Omega = B_G(v_0, r)`$ uniformly in $`v_0`$, and tends to $`0`$ along any Følner sequence. For a $`\Lambda'`$-periodic code with fundamental domain $`F_0`$, $`g(\sigma)`$ depends only on $`\sigma \bmod \Lambda'`$, so summing $`\sum_{b \in B} g(\tau + b) \ge \varepsilon`$ over $`\tau \in F_0`$ counts each coset exactly $`HL`$ times: $`HL \sum_{\sigma \in F_0} g(\sigma) \ge \varepsilon |F_0|`$. Combined with $`|S \cap F_0| = \sum_{\sigma \in F_0} F(x_\sigma)`$, this gives $`|S \cap F_0| / |F_0| \ge \theta + \frac{\varepsilon}{HL}`$. ∎

To verify the box-exclusion hypothesis of Theorem 2, form all vertical stacks of $`H`$ tight windows on $`W^{(H)} = \bigcup_{j=0}^{H-1} (W + (0, j))`$ whose restriction to $`W + (0, j)`$ lies in $`T`$ for each $`0 \le j < H`$ and that obey every constraint $`|D(u,v) \cap S| \ge 3`$ with $`D(u,v) \subseteq W^{(H)}`$. Put a directed edge $`s_i \to s_j`$ when $`s_j`$ shifted by $`(1,0)`$ agrees with $`s_i`$ on $`W^{(H)} \cap (W^{(H)} + (1,0))`$ and their union obeys every constraint $`D(u,v) \subseteq W^{(H)} \cup (W^{(H)} + (1,0))`$ not contained in one stack. Any valid code with $`x_b \in T`$ for all $`b \in B`$ yields a directed walk of $`L`$ stacks; hence the absence of any walk of $`L`$ stacks proves the hypothesis.

## 3. Certificates and periodic constructions

### Lower-bound certificates (COMPUTED)

The two certificates are stored in `certs/king26.txt` and `certs/tri27.txt`, with integer potentials divided by a denominator $`D`$.

- **`certs/king26.txt` (`K`):** $`W = (\{0,\dots,5\} \times \{0,\dots,4\}) \setminus \{(0,0),(5,0),(0,4),(5,4)\}`$ (26 cells, 8 interior); $`\Gamma \cong D_2`$ (order 4, reflections across $`x = 5/2`$ and $`y = 2`$). Potentials on three shifts: $`(1,0)`$ ($`|L| = 21`$, 116,498 nonzero entries), $`(0,1)`$ ($`|L| = 20`$, 83,492), and $`(1,1)`$ ($`|L| = 18`$, 35,262), totalling 235,252 entries.
- **`certs/tri27.txt` (`TRI`):** $`W = \{(x,y) \in \{0,\dots,5\}^2 : -2 \le x - y \le 3\}`$ (27 cells, 12 interior); $`\Gamma \cong D_3`$ (order 6, generated by $`(x,y) \mapsto (y - x + 3,\, 5 - x)`$ and $`(x,y) \mapsto (5 - y,\, 5 - x)`$). Potentials on two shifts: $`(1,0)`$ ($`|L| = 21`$, 93,652 nonzero entries) and $`(1,-1)`$ ($`|L| = 16`$, 12,852), totalling 106,504 entries.

| Certificate | $`\lvert W\rvert`$ | $`\lvert\Gamma\rvert`$ | Cons. | Admissible | $`D`$ | Bound $`\theta`$ | $`\lvert T\rvert`$ | Gap $`\varepsilon`$ | Box $`H \times L`$ (stacks) | Strict bound |
|---|---:|---:|---:|---:|---:|---|---:|---|---|---|
| `king26.txt` | 26 | 4 | 80 | 22,731,533 | 11,700,000 | $`31/72`$ | 190 | $`1523/1462500`$ | $`6 \times 17`$ (272) | $`8028706/18646875`$ |
| `tri27.txt` | 27 | 6 | 184 | 21,645,292 | 17,100,000 | $`93/190`$ | 643 | $`5243/51300000`$ | $`10 \times 18`$ (12,181) | $`4519805243/9234000000`$ |

Here $`\theta = 523{,}900{,}000 / 1{,}216{,}800{,}000 = 31/72`$ for `king26.txt` and $`1{,}355{,}940{,}000 / 2{,}770{,}200{,}000 = 93/190`$ for `tri27.txt`, verified in exact integer arithmetic by both `programs/checkcert.cpp` and `programs/check_window.py`. The tight counts, gaps, and box exclusions are computed by `programs/check_window.py`.

### Periodic upper-bound sets (COMPUTED)

Both sets below are verified directly from the report-vector definition in `programs/check_sets.py`; deleting any single detector orbit breaks the ERR:LD condition (0 single-orbit deletions accepted in either set).

1. **King grid, density $`22/51 \approx 0.4313725`$.** Period lattice $`\Lambda' = \mathbb Z(51,0) \oplus \mathbb Z(16,1)`$ (index 51; also invariant under $`(-3,3) = 3(16,1) - (51,0)`$). Every $`(x,y) \in \mathbb Z^2`$ reduces modulo $`\Lambda'`$ to $`((x - 16y) \bmod 51,\, 0)`$, and $`(x,y) \in S`$ if and only if
```math
(x - 16y) \bmod 51 \in \{0, 1, 5, 7, 9, 11, 14, 17, 18, 21, 24, 26, 28, 30, 34, 35, 38, 39, 41, 45, 47, 48\},
```
with row bitstring `110001010101001001100100101010100011001101000101100` for $`x = 0, \dots, 50`$.

2. **Triangular grid, density $`24/49 \approx 0.4897959`$.** Period lattice $`\Lambda' = \mathbb Z(7,0) \oplus \mathbb Z(0,7)`$ (index 49), fundamental domain $`F_0 = \{0,\dots,6\}^2`$. The 24 detectors in $`F_0`$ are $`(0,0), (2,0), (4,0), (6,0), (1,1), (3,1), (4,1), (6,1), (1,2), (6,2), (0,3), (1,3), (3,3), (4,3), (5,3), (3,4), (6,4), (1,5), (2,5), (4,5), (5,5), (6,5), (1,6), (3,6)`$, shown row by row ($`x = 0, \dots, 6`$):
```text
y=0: 1010101   y=1: 0101101   y=2: 0100001   y=3: 1101110
y=4: 0001001   y=5: 0110111   y=6: 0101000
```

## 4. Minimum densities for fixed period vectors

For a nonzero period vector $`v \in \mathbb Z^2`$, `programs/mmc_cyl.cpp` searches the transfer graph on the cylinder $`\mathbb Z^2 / \mathbb Z v`$ across all shears and computes exact minimum mean cycles (or relaxation lower bounds) with integer potentials. Each $`v`$ below represents its orbit under the grid point group ($`D_4`$ for `K`, $`D_6`$ for `TRI`). **All entries below are COMPUTED BY ONE PROGRAM** (`programs/mmc_cyl.cpp`), with one exception: `K` with period $`(-3,3)`$ (exact minimum $`22/51`$) was independently verified by a second program, `programs/check_cylinder.py` (7 of 9 constraint layers, 120,983 states, 759,944 edges, Bellman-Ford converged in 25 rounds with max potential 174; negative control at $`22001/51000`$ rejected).

**King grid (`K`, target $`22/51`$):** 28 exact minima and 1 lower bound strictly above $`22/51`$; 3 further vectors have lower bounds below $`22/51`$ (marked "open" in the table).

| $`v`$ | Min / LB | $`v`$ | Min / LB | $`v`$ | Min / LB | $`v`$ | Min / LB |
|---|---|---|---|---|---|---|---|
| $`(1,0)`$ | $`1/2`$ | $`(2,3)`$ | $`7/15`$ | $`(2,5)`$ | $`4/9`$ | $`(8,0)`$ | $`7/16`$ |
| $`(1,1)`$ | $`4/9`$ | $`(1,4)`$ | $`4/9`$ | $`(1,6)`$ | $`33/74`$ | $`(3,6)`$ | $`4/9`$ |
| $`(2,0)`$ | $`1/2`$ | $`(5,0)`$ | $`9/20`$ | $`(-4,4)`$ | $`10/23`$ | $`(2,7)`$ | $`4/9`$ |
| $`(1,2)`$ | $`4/9`$ | $`(-3,3)`$ | $`22/51`$ (2 progs) | $`(7,0)`$ | $`41/91`$ | $`(-5,5)`$ | $`13/30`$ |
| $`(3,0)`$ | $`4/9`$ | $`(2,4)`$ | $`7/16`$ | $`(3,5)`$ | $`4/9`$ | $`(4,6)`$ | $`13/30`$ |
| $`(-2,2)`$ | $`10/23`$ | $`(1,5)`$ | $`4/9`$ | $`(2,6)`$ | $`> 7/16`$ | $`(1,8)`$ (open) | $`\ge 3/7`$ |
| $`(1,3)`$ | $`4/9`$ | $`(6,0)`$ | $`4/9`$ | $`(1,7)`$ | $`4/9`$ | $`(3,7)`$ (open) | $`\ge 13/32`$ |
| $`(4,0)`$ | $`7/16`$ | $`(3,4)`$ | $`22/49`$ | $`(4,5)`$ | $`4/9`$ | $`(2,8)`$ (open) | $`\ge 3/7`$ |

**Triangular grid (`TRI`, target $`24/49`$):** 23 exact minima and 6 lower bounds strictly above $`24/49`$.

| $`v`$ | Min / LB | $`v`$ | Min / LB | $`v`$ | Min / LB | $`v`$ | Min / LB |
|---|---|---|---|---|---|---|---|
| $`(1,0)`$ | $`1/2`$ | $`(2,5)`$ | $`1/2`$ | $`(2,-5)`$ | $`35/71`$ | $`(3,-6)`$ | $`\ge 71/144`$ |
| $`(1,-1)`$ | $`1/2`$ | $`(1,-4)`$ | $`1/2`$ | $`(1,-6)`$ | $`37/75`$ | $`(8,0)`$ | $`87/176`$ |
| $`(2,0)`$ | $`1/2`$ | $`(5,0)`$ | $`1/2`$ | $`(-4,4)`$ | $`1/2`$ | $`(2,-7)`$ | $`\ge 27/55`$ |
| $`(1,3)`$ | $`1/2`$ | $`(-3,3)`$ | $`1/2`$ | $`(7,0)`$ | $`24/49`$ | $`(1,-8)`$ | $`\ge 61/124`$ |
| $`(3,0)`$ | $`1/2`$ | $`(2,-4)`$ | $`1/2`$ | $`(3,-5)`$ | $`\ge 39/79`$ | $`(-5,5)`$ | $`\ge 59/120`$ |
| $`(-2,2)`$ | $`1/2`$ | $`(1,-5)`$ | $`1/2`$ | $`(2,-6)`$ | $`73/148`$ | | |
| $`(1,4)`$ | $`1/2`$ | $`(6,0)`$ | $`1/2`$ | $`(1,-7)`$ | $`> 37/75`$ | | |
| $`(4,0)`$ | $`1/2`$ | $`(3,-4)`$ | $`35/71`$ | $`(4,-5)`$ | $`30/61`$ | | |

**Open vectors:** `K` $`(1,8)`$, $`(3,7)`$, $`(2,8)`$ (relaxation lower bounds above did not reach $`22/51`$) and `K` $`(5,6)`$, `TRI` $`(9,0)`$, `TRI` $`(4,-6)`$ (hit state or time limits before producing a bound). Any individual cylinder run can be repeated by compiling `programs/mmc_cyl.cpp` and running `mmc_cyl GRID vx vy`.

## 5. Verification, reproduction, and prior work

### What is proved and what is computed

- **Proved:** Lemma 1 (pairwise condition and distance-$`\le 2`$ reduction), partial-window admissibility, Theorem 1 (window certificate lower bound), and Theorem 2 (strict improvement from box exclusion of tight windows).
- **Computed by two independent programs:** The window certificate bounds $`31/72`$ (`K`) and $`93/190`$ (`TRI`) (`programs/checkcert.cpp` and `programs/check_window.py`), and the fixed-period minimum $`22/51`$ for `K` with period $`(-3,3)`$ (`programs/mmc_cyl.cpp` and `programs/check_cylinder.py`).
- **Computed by one program:** Tight-window counts, gaps, and box exclusions giving the strict bounds (`programs/check_window.py`); validation and single-orbit criticality of the two periodic sets (`programs/check_sets.py`); and all other cylinder minima and lower bounds in Section 4 (`programs/mmc_cyl.cpp`). The solvers used to find the certificates and periodic sets are not part of the verification.

### How to run the checks

Run `sh run_checks.sh` in the bundle folder. It requires Python 3 with NumPy and a C++17 compiler, and takes about two minutes. Individual fixed-period cylinder computations can be repeated with `mmc_cyl GRID vx vy` after compiling `programs/mmc_cyl.cpp` with a C++17 compiler.

### Prior work and unread sources

The published intervals are due to Jean and Seo [1, Theorems 4.7–4.8] and [2, Corollary 4.3]; the journal version of [1] (doi:10.1142/S1793830925500491) was not read. DataCite and GitHub searches on 2026-12-27, together with T. Bakhodirkhodzhaev [5] (which treats error-correcting open-locating codes on the triangular and king grids, $`4/7`$ and $`4/9`$, a different problem), showed no other bounds for $`{\rm ERR:LD}\%({\rm TRI})`$ or $`{\rm ERR:LD}\%({\rm K})`$. Linear-programming discharging over finite windows is not new: see Stolee [3] (not read directly) and Salo and Törmä [4]. For the remaining two standard grids under ERR:LD, the square grid exact value $`2/3`$ is in AMR-2026-209 [6], and the hexagonal grid upper bound $`3/4`$ appears in [1]. The literature search was not exhaustive, and no novelty claim is made.

## References

1. Devin C. Jean and Suk J. Seo, arXiv:2212.08193v1, p. 11 and Theorems 4.7–4.8 (journal version doi:10.1142/S1793830925500491 not read).
2. Devin C. Jean and Suk J. Seo, *Fault-tolerant Locating-Dominating Sets on the Infinite King Grid*, arXiv:2201.09399v2, Corollary 4.3.
3. Derrick Stolee, *Automated discharging arguments for density problems in grids*, arXiv:1409.5922 (not read directly).
4. Ville Salo and Ilkka Törmä, *Diddy: a Python toolbox for infinite discrete dynamical systems*, arXiv:2305.01375.
5. Timur Bakhodirkhodzhaev, *Optimal densities and bounds for identifying, locating, and fault-tolerant codes on lattices*, doi:10.5281/zenodo.25166040.
6. Companion reports AMR-2026-209 (square grid ERR:LD density $`2/3`$) and AMR-2026-211 (Theorem 1).

## Changes

- 2026-12-27 (version 1): first version.
