# Referee report on error-detecting identifying codes

**The mathematical claims in Theorems 1 and 2 are PROVED**, with the lattice results relying on exhaustive integer certificate verification. The hand proof of minimality at 22 vertices is correct, including the exceptional \(n=18\) case.

Two qualifications require attention:

- **WRONG — prior-work statement:** the refutation of Jean–Seo Conjecture 1 by a connected 50-vertex graph with 36 detectors already appears in trureturing.
- **GAP — execution of the supplied shell harness:** `run_checks.sh` stopped because its output files were read-only. Every constituent checker was subsequently executed individually, and all returned the expected status.

All line references below refer to the submitted `NOTE.md`, unless another filename is specified.

## 1. Definition and source agreement

**PROVED — line 5 matches the source.** Writing \(I(v)=N[v]\cap S\), the required conditions are
\[
|I(v)|\ge2\quad\text{for every }v,
\qquad
\max\{|I(u)\setminus I(v)|,\ |I(v)\setminus I(u)|\}\ge2
\quad(u\ne v).
\]
These are precisely Definition 3 and Theorem 2.1 of [Jean–Seo, arXiv:2208.06052v1](https://arxiv.org/pdf/2208.06052). The directional separation condition is essential; a condition on the total symmetric-difference size would not suffice.

The source defines infinite density using a **limsup over graph balls**. The reviewed lower-bound argument actually proves the corresponding liminf bound.

**PROVED — the coordinates in line 65 describe the intended lattices.**

- SQR and KNG have the usual square-grid and king-grid adjacency.
- TRI is the triangular lattice in oblique coordinates: take basis vectors \((1,0)\) and \((1/2,\sqrt3/2)\).
- HEX is the honeycomb lattice. An explicit embedding places
  \[
  (x,y,t)\longmapsto
  x(\sqrt3/2,3/2)+y(-\sqrt3/2,3/2)+t(0,1).
  \]
  The three stated neighbors of a type-0 vertex are exactly its three nearest type-1 neighbors.

The source’s Theorem 4.3 bounds are accurately transcribed in lines 58–61. [Source, §4.3](https://arxiv.org/pdf/2208.06052)

## 2. Theorem 1: cubic graphs

### Structural implications and counting

| Step | Location | Verdict and justification |
|---|---|---|
| (0) | Line 15 | **PROVED.** For an edge \(uv\), \(N[u]\setminus N[v]\) lies among the other two neighbors of \(u\). Obtaining two detectors on this side requires both of those neighbors to be detectors. If \(uv\) belongs to a triangle, each directional difference has size at most one, which is impossible. |
| Classification | Line 17 | **PROVED.** A detector has at least one detector neighbor, so it has at most two non-detector neighbors. A non-detector has at least two detector neighbors, so it has at most one non-detector neighbor. |
| (1) | Line 19 | **PROVED.** A vertex in \(S_1\cup S_2\) adjacent to a detector has a non-detector among its other neighbors. Applying (0) forces the detector at the other end to belong to \(S_0\). |
| (2) | Line 21 | **PROVED.** If distinct \(v,v'\in S_2\) share their detector neighbor \(w\), then \(I(v)=\{v,w\}\) and \(I(v')=\{v',w\}\). Each directional difference has size one. |
| (3) | Line 23 | **PROVED.** A detector neighbor \(v\) of \(x\in U_2\) cannot belong to \(S_0\). If \(v\in S_2\), both ends of \(vx\) have a non-detector among their remaining neighbors, contradicting (0). Thus \(v\in S_1\). |
| (a) | Line 26 | **PROVED.** Both sides count edges between \(S\) and \(U\). |
| (b) | Line 27 | **PROVED.** Each \(S_2\) vertex has exactly one \(S_0\) neighbor, and (2) makes these neighbors distinct. |
| (c) | Line 28 | **PROVED.** The edges from \(S_1\cup S_2\) to \(S_0\) number \(2S_1+S_2\), at most \(3S_0\). |
| (d) | Line 29 | **PROVED.** The \(U_2\) vertices have \(2U_2\) detector neighbors, all in \(S_1\). Each \(S_1\) vertex has only one non-detector neighbor. |

The algebra in lines 31–35 is also **PROVED**. Combining (b) and (c) gives
\[
S_0\ge\frac27S_1+\frac57S_2.
\]
Consequently,
\[
\begin{aligned}
|S|
&\ge \frac97S_1+\frac{12}{7}S_2\\
&=\frac67(S_1+2S_2)+\frac37S_1\\
&\ge\frac67(3U_1+2U_2)+\frac67U_2\\
&=\frac{18}{7}(U_1+U_2).
\end{aligned}
\]
Since \(|U|=n-|S|\), this yields
\[
\boxed{|S|\ge18n/25}.
\]

No connectedness assumption is needed for this lower bound.

### Minimality of 22 vertices

**PROVED — lines 37–42.**

A finite cubic graph has even order. The small graphs listed at orders four and six have a triangle or open twins and therefore admit no DET:IC.

For even \(8\le n\le20\), the integer lower bound \(\lceil18n/25\rceil\) already implies \(|S|\ge3n/4\), except possibly at \(n=18\).

At \(n=18\), a counterexample would require \(|S|=13\) and \(|U|=5\). The induced graph on \(U\) is a matching together with isolated vertices, so \(U_2\) is even.

- **\(U_2=0,\ U_1=5\):** relation (a) gives \(S_1+2S_2=15\). By (b),
  \[
  |S|=S_0+S_1+S_2\ge S_1+2S_2=15.
  \]

- **\(U_2=2,\ U_1=3\):** relation (a) gives \(S_1+2S_2=13\), so \(S_1\) is odd. Relation (d) gives \(S_1\ge4\), hence \(S_1\ge5\). Thus
  \[
  |S|\ge\frac67\cdot13+\frac37\cdot5=\frac{93}{7}>13.
  \]

- **\(U_2=4,\ U_1=1\):** now \(S_1+2S_2=11\), so \(S_1\) is odd. Relation (d) gives \(S_1\ge8\), hence \(S_1\ge9\). Therefore
  \[
  |S|\ge\frac67\cdot11+\frac37\cdot9=\frac{93}{7}>13.
  \]

All possibilities are excluded. This is a complete hand proof, independent of the supporting integer enumeration.

### The two supplied graphs

**PROVED by exhaustive finite verification — line 44 and `data/cubic_graphs.json`.**

My separate program constructed closed neighborhoods directly from the edge lists and tested every unordered pair.

| Order | Edges | Detectors | Minimum \(|I(v)|\) | Minimum directional-separation maximum | \((S_0,S_1,S_2,U_1,U_2)\) |
|---:|---:|---:|---:|---:|---|
| 22 | 33 | 16 | 2 | 2 | \((6,4,6,4,2)\) |
| 50 | 75 | 36 | 2 | 2 | \((12,12,12,8,6)\) |

Both graphs are simple, connected, and cubic. There are zero failing pairs among the 231 and 1,225 pairs, respectively.

Thus \(16/22<3/4\) gives the claimed 22-vertex counterexample, and
\[
36/50=18/25
\]
establishes sharpness of the universal lower bound.

The supplied deletion and adjacent-swap checks also reproduced their reported failures. These local tests are supporting checks; optimality follows from the proved lower bound.

### Connected equality examples on \(50m\) vertices

**PROVED — line 46.**

The covering argument is valid:

1. A covering map to a simple graph maps each closed neighborhood bijectively onto the corresponding base closed neighborhood, preserving two-domination.
2. Distinct vertices at distance at most two cannot have the same projection. For distance two, this uses local injectivity at their common neighbor.
3. Each base detector in a directional neighborhood difference lifts to a detector in the corresponding directional difference upstairs.
4. Vertices at distance at least three have disjoint closed neighborhoods and are separated by two-domination.

The selected final edge of the 50-vertex graph is not a bridge: my program verified that its endpoints remain connected after deleting it. Give that edge voltage \(1\in\mathbb Z/m\mathbb Z\) and all other edges voltage zero. Each layer remains connected after the selected edge is removed, and the lifted selected edges connect successive layers. The resulting cover is connected for every \(m\ge1\).

It has \(50m\) vertices and \(36m\) detectors, hence equality. My finite computations additionally verified both supplied covering constructions for \(m=1,\ldots,6\).

## 3. Theorem 2: lattice certificates

### Valid patterns

**PROVED — line 67 and `src/check_cert.py`, lines 10–23.**

The correct supports are:

- \(N[v]\) for two-domination;
- \(N[u]\triangle N[v]\) for separation.

The latter support is sufficient because the intersection cancels from both directional differences. Neither entire closed neighborhood needs to lie in the window.

Every restriction of an infinite DET:IC therefore satisfies the checked window conditions. Local validity need not imply extendability to an infinite code; the proof does not require that converse.

The checker omits separation conditions for disjoint closed neighborhoods. Such conditions are redundant whenever their support is inside the window, because the two corresponding domination conditions already hold.

For the sparse certificate tables, **unlisted entries are interpreted as zero**. This convention should be stated explicitly alongside line 69.

### Independent exhaustive verification

**PROVED — all four window inequalities.**

I wrote a new condition generator and a C++ verifier that iterates directly over every window bit mask. It imports none of the supplied project code and uses integer arithmetic throughout. This implementation was written after inspecting the supplied checkers, so it is an independent implementation rather than a blind implementation.

| Grid | Window vertices | Masks examined | Conditions | Valid patterns | Minimum certificate value | Claimed \(L\) |
|---|---:|---:|---:|---:|---:|---:|
| HEX | 18 | 262,144 | 23 | 4,393 | 486 | 486 |
| SQR | 25 | 33,554,432 | 35 | 2,735,408 | 12,250 | 12,250 |
| TRI | 20 | 1,048,576 | 20 | 204,488 | 448 | 448 |
| KNG | 20 | 1,048,576 | 21 | 257,774 | 1,750 | 1,750 |

Thus every claimed inequality holds, with equality attained by some locally valid patterns. These are exhaustive exact checks, not floating-point numerical estimates.

### Boundary cancellation and density

**PROVED — lines 69–71, with the normalization made explicit below.**

Let \(q=2\) for HEX and \(q=1\) otherwise, and let \(W\) have \(N=qwh\) vertices. For a fixed infinite code, write the translated inequality as
\[
D|p_t|+F_x(t)-F_x(t+e_x)+F_y(t)-F_y(t+e_y)\ge L.
\]
Here \(F_x,F_y\) evaluate the overlap tables on the actual infinite configuration.

The tables are bounded because their domains are finite. Summing over a finite translation set \(T\), each potential sum is bounded in absolute value by a constant times
\[
|T\triangle(T+e_x)|+|T\triangle(T+e_y)|.
\]
Hence, for suitable ball-shaped translation sets \(T_r\),
\[
D\sum_{t\in T_r}|p_t|\ge L|T_r|-O(r).
\]

For SQR, TRI, and KNG, take \(T_r\) to be the coordinate set of a graph ball. For HEX, take
\[
T_r=\{(x,y):d(o,(x,y,0))\le r\}.
\]
These sets have size \(\Theta(r^2)\) and translation boundaries \(O(r)\). For HEX, this follows explicitly from
\[
d((0,0,0),(x,y,0))
=2\max\{|x|,|y|,|x+y|\}.
\]

Put \(C_r=T_r\times\{0,\ldots,q-1\}\). The symmetric difference between \(C_r\) and the graph ball \(B_r(o)\) has \(O(r)\) vertices. Counting window incidences gives
\[
\sum_{t\in T_r}|p_t|
=wh\,|S\cap B_r(o)|+O(r),
\qquad
|T_r|=\frac{|B_r(o)|}{q}+O(r).
\]
Therefore
\[
Dwh\,|S\cap B_r(o)|
\ge\frac Lq|B_r(o)|-O(r).
\]
Dividing by \(Dwh|B_r(o)|\) proves
\[
\liminf_{r\to\infty}
\frac{|S\cap B_r(o)|}{|B_r(o)|}
\ge\frac{L}{Dqwh}
=\frac{L}{DN}.
\]

This establishes the claimed constants and handles the factor of two for HEX.

### Periodic upper bounds

**PROVED by exhaustive finite verification — `data/periodic_codes.json` and `src/check_codes.py`.**

For periods \((a,0),(b,c)\), the representative of \((x,y,t)\) has coordinates
\[
\left((x-b\lfloor y/c\rfloor)\bmod a,\ y\bmod c,\ t\right).
\]
This agrees with the supplied indexing.

My program checked every fundamental-domain vertex and every relative coordinate displacement in \([-2,2]^2\), retaining actual infinite-lattice vertices when computing neighborhood differences. More distant pairs have disjoint closed neighborhoods and are covered by two-domination.

| Grid | Periods | Detectors / vertices | Minimum domination | Minimum separation |
|---|---|---:|---:|---:|
| HEX | \((1,0),(0,2)\) | \(3/4\) | 2 | 2 |
| SQR | \((23,0),(7,1)\) | \(14/23\) | 2 | 2 |
| TRI | \((3,0),(2,5)\) | \(8/15\) | 2 | 2 |
| KNG | \((24,0),(12,3)\) | \(35/72\) | 2 | 2 |

Periodic configurations have these densities over graph balls, since incomplete boundary cells contribute only \(O(r)\) vertices.

Combining the upper configurations and lower certificates proves
\[
\boxed{
\operatorname{DET:IC\%}(\mathrm{HEX})=\frac34,\quad
\operatorname{DET:IC\%}(\mathrm{SQR})=\frac{14}{23},\quad
\operatorname{DET:IC\%}(\mathrm{TRI})=\frac8{15},\quad
\operatorname{DET:IC\%}(\mathrm{KNG})=\frac{35}{72}.
}
\]

## 4. Execution and reproducibility

**PROVED — submitted-file integrity.** All 45 entries in the original `SHA256SUMS` matched.

**GAP — completion of `run_checks.sh`.** I invoked the unmodified script on a copy inside the designated working folder. It exited with status 1 at its first output operation:
```text
tee: output/cubic_1.txt: Permission denied
```
The copied output directory and files retained their read-only permissions. I left those permissions unchanged.

I then ran every constituent command individually, capturing output in a separate writable log:

- `check_cubic_1.py`, `check_cubic_2.py`, `check_relations.py`, and `check_codes.py`: exit 0.
- All four unmodified certificate checks: exit 0.
- All four deliberately corrupted certificate controls: exit 1.

The corrupted-certificate minima were 164, −39,836, −1,492, and −11,748 for HEX, SQR, TRI, and KNG respectively, each below its required threshold.

All verification programs ran single-threaded. The measured maximum child RSS was 81,920,000 bytes for the supplied checks, 74,973,184 bytes for my Python checks, and 19,185,664 bytes for my C++ verifier, all below 3 GB.

Reproduction files in the designated working folder are:

- `independent_check.py`
- `independent_windows.cpp`
- `independent_check.log`
- `independent_windows.log`
- `constituent_checks.log`
- `supplied_checks.log`

I did not rerun the exploratory optimization searches or random experiments; the conclusions above use the hand arguments and exhaustive exact checks.

## 5. Prior work and required correction

**WRONG — line 85**, which states that no refutation of Conjecture 1 was found.

The existing [trureturing issue #19618](https://github.com/the-omega-institute/trureturing/issues/19618) explicitly gives a connected cubic construction with \(50t\) vertices and \(36t\) detectors. Its [merged PR #19719](https://github.com/the-omega-institute/trureturing/pull/19719) supplies a formal 50-vertex counterexample and was merged on **2026-10-21**. The [public result dossier](https://the-omega-institute.github.io/trureturing-mdbook/Problems/jean-seo-2022-cubic-error-detecting-identifying-code-density.html) records the refutation and distinguishes it from the then-unsettled optimal cubic lower bound.

Accordingly, **the refutation itself and the existence of a 50-vertex, 36-detector example require prior attribution**. I have not tested whether the two labeled 50-vertex graphs are isomorphic. The reviewed universal lower bound and minimum-order result are additional claims beyond the settlement described in that dossier.

The searches were performed on **2026-12-24**, with a recorded clock reading of **19:12:50 JST**. They included:

- Exact DET:IC terminology with \(18/25\), \(14/23\), and \(35/72\).
- arXiv-related searches for the source and proposed improvements.
- OEIS-indexed searches for error-detecting identifying codes.
- Searches directed at trureturing and Left to Solve.
- A GitHub PR search in `lefttosolve2/open-math-agents` for the source identifier and relevant terminology, which returned no matches.

No prior occurrence of the four exact lattice minima or the minimum-order-22 theorem was found in this limited search. **This does not establish priority.**

The journal version is [Networks 85 (2025), 61–75, DOI 10.1002/net.22254](https://onlinelibrary.wiley.com/doi/10.1002/net.22254). Its full text remained unavailable to this review. Thus its treatment of the conjecture and lattice bounds remains **GAP / unverified**, and attribution should continue to specify **Conjecture 1 of arXiv v1**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a working note in Japanese, `NOTE.md`, and the files that came with it. The note is not included, and the line numbers refer to it. The certificates, codes and graphs are the same as in `data/` of [AMR-2026-051](../papers/error-detecting-identifying-codes/paper.md). The sentence on prior work that the report calls wrong is not in the published text, which attributes the refutation of the conjecture to trureturing. The two 50-vertex graphs, which the report did not compare, are not isomorphic; see [ANS-580](ANS-580-codex-051-confirm.md). `run_checks.sh` was changed after the report, so that it also works if its output files are read-only. In this copy a request number and two words that refer to internal folders were removed or replaced; nothing else was changed. The programs of the review are not included. SHA-256 of the original report: `1ca9fde66e4d7a8c889030805f4577918e8174325bdd71552ab80af5ce405cf0`.
