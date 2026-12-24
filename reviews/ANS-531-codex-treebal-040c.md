**Referee report — AMR-2026-040**

**Overall verdict: PROVED for the mathematical results reviewed.** The revised principal attributions are correct. Lemma 9 and Theorems 7–8 are valid. Section 6 correctly separates established necessary conditions from the unresolved rank-two question, subject to the clarification below. **Neither Lean file was built in this review; their axiom lists remain independently unverified.**

All manuscript line references below refer to the submitted `paper.md`. Computations used exact arithmetic unless explicitly described otherwise.

| Requested item | Verdict |
|---|---|
| 1. Attribution | **PROVED** for the principal citations; additional attribution suggestions below |
| 2. Lemma 9, Theorem 7, Lean correspondence | **PROVED** mathematically; static Lean correspondence confirmed, with statement omissions noted |
| 3. Theorem 8 | **PROVED**, including independently checked finite computations |
| 4. Section 6 | **PROVED** for its deductions; rank two remains an **open question** here |
| 5. Lean builds and axioms | **GAP in independent verification: NOT BUILT** |

**1. Attribution**

**PROVED — the revised attribution of the impossibility direction is correct** (`paper.md`, lines 9, 13–17, 45–64).

[Kolpakov–Talambutsa, arXiv version 2](https://arxiv.org/pdf/2105.09387), Theorem 3 on printed page 2, has exactly the stated hypotheses: positive integer slopes, rational translation coefficients, and reciprocal sum greater than one. Its proof on page 5 identifies Klarner’s Theorem 1.1 as the integer predecessor and attributes the equal-slope argument to Rivest. The manuscript accurately identifies this as a secondary citation to Klarner.

The application to trees is valid. Writing
\[
F_w(x)=\varphi_{d_1}\circ\cdots\circ\varphi_{d_h}(x),
\qquad \varphi_d(x)=dx+f(d),
\]
gives
\[
F_w(f(0))=\delta_f(\mathrm{FS}(w)).
\]
Consequently, distinct words representing equal affine maps give distinct fully symmetric trees of equal size, for **every** value of \(f(0)\). Lemma 1 then supplies the nonsound tree. For the restricted-degree assertion, the root can have any chosen degree in \(S\), as correctly explained at line 112.

Thus:

- The necessity direction of Theorem 2 follows by selecting a finite subset with reciprocal sum greater than one.
- Corollary 3 follows from \(1/2+1/3+1/4=13/12\).
- Corollary 5 follows by restricting to multiples of \(k\), where the weights are rational.

The conjecture and the collision criterion are indeed present in [Mir–Rotger–Rosselló, Conclusions and Lemma 10](https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0203401).

**PROVED — “essentially known” is appropriate for Theorem 4** (`paper.md`, lines 56–60, 86).

For \(b\ne0\), put \(H(x)=(x+c)/b\). Then
\[
H\circ\varphi_d\circ H^{-1}(x)
=dx+\frac{f(d)-(d-1)c}{b},
\]
whose translation coefficient is an integer. For \(b=0\), the maps have the common fixed point \(-c\) and commute.

The conclusion that the colliding words can be permutations also follows from an affine-map relation. Suppose distinct words \(u,v\) represent the same map. They have equal slope, so neither can be a proper prefix of the other: a nonempty suffix would multiply the slope by an integer greater than one. Hence \(uv\ne vu\). These two words have identical content and represent equal maps. The manuscript’s permutation conclusion therefore does not require a substantially new impossibility theorem.

**PROVED — the finite-set construction is correctly attributed** (`paper.md`, line 114).

[KT, Theorem 1](https://arxiv.org/pdf/2105.09387) gives the relevant interval separation criterion. [Shamazov–Talambutsa, equation (16)](https://arxiv.org/html/2507.06875#S4.SS1) gives precisely
\[
b_i=a_i\sum_{j<i}\frac1{a_j}
\]
when their parameters are \(d_1=1,d_2=0\). The manuscript correctly states the equality case treated there. Its extension to infinite \(S\), and the use of an irrational leaf weight to obtain injectivity of evaluation, are correctly explained.

Two useful additions to the attribution are:

1. **The word-growth argument in Section 4.** The recurrence and finite-alphabet lower bound underlying lines 136–142 already appear in the proof of [ST, Theorem 2, equation (4)](https://arxiv.org/html/2507.06875#S2). Cite this connection. This does not establish that the particular counterexample-size bound in Theorem 6 was previously stated.

2. **The dyadic packing method in Section 5.** Grouping harmonic squares into strips indexed by \(2^k\le d<2^{k+1}\) is an established construction. It appears in M. S. Petković, *Famous Puzzles of Great Mathematicians* (AMS, 2009), Problem 6.4 and its solution, printed pages 155 and 167–168, Figure 6.7. The accessible text explicitly uses that grouping. This supports attributing the packing method; it does **not** establish prior publication of the manuscript’s exact coordinates or its application to sound indices. I inspected the text; the attempted figure screenshots were unavailable.

The historical packing remark at line 186 is also supported by [Joós, Introduction](https://arxiv.org/pdf/2212.04121). The description of Hindes at line 245 is accurate: [his Theorem 1.1](https://arxiv.org/html/2612.06467v1#S1) assumes finitely many affinely independent centers, so it does not directly supply this countable planar construction.

**Search limitation.** On 2026-12-24 JST, I checked the cited sources and made targeted searches for “Colless-like” with “rational,” “rank,” “dimension two,” “affine,” “Klarner,” and “Kolpakov”; harmonic-square packing; and Kalmár’s ordered-factorization asymptotic. I also made indexed site searches restricted to arXiv, OEIS, `the-omega-institute/trureturing`, and `lefttosolve2/open-math-agents`. These searches did not establish another sound rank-three construction or settle rank two. They are not an exhaustive novelty assessment.

**2. Lemma 9, Theorem 7, and correspondence with Lean**

**PROVED — Lemma 9** (`paper.md`, lines 150–164).

Define
\[
A_j(w)=\sum_{i=1}^{h}P_i d_i g_j(d_i),
\qquad x_j(w)=\frac{A_j(w)}{n(w)}.
\]
For \(w=w'd\),
\[
x(w)=g(d)+\frac{x(w')}{d}.
\]
Starting with \(x(\varnothing)=0\), containment of the squares proves inductively that \(x(w)\in[0,1)^2\), and a nonempty word satisfies \(x(w)\in Q_d\).

The size formula is
\[
\delta_f(\mathrm{FS}(w))
=A_1(w)+A_2(w)\sqrt2+n(w)\sqrt3.
\]
The three coefficients are rational. Linear independence of \(1,\sqrt2,\sqrt3\) over \(\mathbb Q\) therefore recovers \(A_1,A_2,n\), and hence \(x\).

If \(n=1\), the word is empty. Otherwise, disjointness recovers the last letter \(d\), after which
\[
n(w')=\frac{n(w)}d,\qquad
x(w')=d(x(w)-g(d)).
\]
Repeated removal recovers the entire word. Lemma 1 proves soundness. This also handles the possible coincidence \(x(w)=0\): the separately recovered product distinguishes the empty word.

**PROVED — Theorem 7** (`paper.md`, lines 72–78, 166).

For \(2^k\le d<2^{k+1}\), write \(j=d-2^k\). Since \(1/d\le2^{-k}\),
\[
Q_d\subseteq
\left[\frac j{2^k},\frac{j+1}{2^k}\right)
\times
\left[1-2^{1-k},1-2^{-k}\right).
\]
Within a row, the horizontal cells are disjoint. Between rows, the vertical bands are disjoint. All lie inside the half-open unit square, including the endpoint cases.

Both corner coordinates belong to \([0,1)\), giving
\[
0\le f(d)<(1+\sqrt2)d
\]
for \(d\ge2\); \(d=1\) follows from the prescribed value zero.

The generated space has **exactly** dimension three, rather than merely at most three, because
\[
f(0)=\sqrt3,\qquad f(3)=\frac32,\qquad f(4)=2\sqrt2.
\]

**PROVED — static correspondence with `lean/Plane.lean`.**

| Lean declarations | Correspondence |
|---|---|
| `Inside`, lines 73–74; `Disj`, lines 119–122 | Containment and coordinate separation of the half-open squares |
| `co_bounds`, `co_sep`, `co_inj`, lines 76–159 | Bounds and last-letter recovery |
| `size_wt`, `wt_inj`, lines 165–183 | Rational coefficient decomposition and word injectivity |
| `Tree.sound_of_squares`, lines 185–189 | Lemma 9, with an irrelevant different value at degree 1 |
| `px`, `py`, lines 193–197 | Exactly the manuscript’s corner coordinates |
| `px_inside`, `py_inside`, `pxy_disj`, lines 208–260 | The dyadic packing argument |
| `Tree.sound_rank_three`, lines 264–299 | Nonnegative weights, containment in the stated rational span, the formula for \(d\ge2\), and soundness |

Two qualifications are necessary. The exported statement of `Tree.sound_rank_three` does **not explicitly include \(f(1)=0\)**, although its witness at line 268 sets that value. It also omits the linear upper bound, as the manuscript already acknowledges at line 220. Adding the first conjunct would make the public statement closer to the paper. Neither omission undermines the construction.

**3. Theorem 8**

**PROVED — the grid-intersection bound** (`paper.md`, lines 168–174).

An interval \([u,u+1/e)\) intersects at most
\[
\left\lceil d/e\right\rceil+1
\]
cells of the \(d\)-grid. Applying this in each coordinate gives the stated squared bound for one existing square. A union bound over \(2\le e<d\) gives \(R(d)\), irrespective of overlaps among the forbidden-cell sets.

If \(R(d)<d^2\), a grid cell remains disjoint from every earlier square. Its lower-left corner has coordinates \((a_d/d,b_d/d)\) with integers \(0\le a_d,b_d<d\). Boundary contact is compatible with the half-open convention.

**PROVED — the estimate for \(d\ge65\)** (`paper.md`, lines 177–180).

Expanding the sum gives
\[
R(d)\le
d^2\sum_{e=2}^{d-1}\frac1{e^2}
+4d\sum_{e=2}^{d-1}\frac1e+4(d-2)
<
0.645d^2+4d\ln d+4d.
\]
The sufficient inequality is therefore exactly
\[
0.355d>4\ln d+4.
\]

For a bound avoiding decimal evaluation of the logarithm, \(\ln65<9/2\), so
\[
4\ln65+4<22<\frac{923}{40}=0.355\cdot65.
\]
The logarithm bound follows, for example, from the positive Taylor terms
\[
e^{9/2}>
\sum_{j=0}^{8}\frac{(9/2)^j}{j!}
=\frac{99082729}{1146880}>65.
\]
Furthermore,
\[
\frac{d}{dt}\bigl(0.355t-4\ln t\bigr)
=0.355-\frac4t>0\qquad(t\ge12).
\]
Thus the claimed infinite tail follows.

**Numerical — all required finite checks independently passed.**

| Check | Exact result |
|---|---|
| \(27\le d<65\) | All 38 inequalities \(R(d)<d^2\) hold |
| Smallest margin in that interval | \(\min(d^2-R(d))=6\), attained at \(d=29\) |
| Selected values | \(R(27)=721,\ R(29)=835,\ R(64)=3398\) |
| Boundary below the interval | \(R(26)=676=26^2\) |
| Table for \(2\le d\le26\) | All 25 rows satisfy the integer bounds and containment |
| Pairwise separation of that table | All 300 unordered pairs pass |

The independent calculation also verified \(R(d)<d^2\) for every \(27\le d\le3000\).

Starting with the verified table, choose the lexicographically first available cell at every subsequent degree. The finite checks cover degrees 27–64, and the analytical estimate covers every later degree. This defines the required infinite packing. Lemma 9 proves Theorem 8.

**4. Section 6**

**PROVED — the necessary conditions** (`paper.md`, lines 190–198).

On any finite set, rational multiples of \(b\) become integer multiples of \(b/N\) after clearing denominators. Thus the necessary reciprocal-sum condition at line 190 follows from Theorem 4, including \(b=0\).

If all weights span a one-dimensional rational space, their restrictions to any finite degree set satisfy Theorem 4 with \(c=0\). Taking \(\{2,3,4\}\) proves nonsoundness.

Likewise, let
\[
W=\operatorname{span}_{\mathbb Q}\{f(d):d\ge2\}.
\]
If \(\dim V=2\) and \(f(0)\notin W\), then \(\dim W\le1\). The same finite-set argument applies. No assumption that \(f(0)\) is rational is needed.

**PROVED — the ordered-factorization assertion is accurate.** More precisely,
\[
\#\{w:n(w)\le X\}
\sim-\frac{X^\rho}{\rho\zeta'(\rho)},
\qquad \zeta(\rho)=2,
\]
with the empty word affecting only a constant term. A suitable supporting reference is [Lebowitz-Lockard, Introduction, printed page 583](https://www.numdam.org/item/JTNB_2021__33_2_583_0.pdf#page=2), which attributes this asymptotic to Kalmár. Add a reference at manuscript line 198.

**Clarification — the coordinate-counting comparison is heuristic.** Two integer coordinates bounded by \(CX\) admit \(O(X^2)\) possibilities, so the exponent \(\rho<2\) supplies no pigeonhole contradiction. However, rational dimension two alone does not imply a common denominator or uniform \(O(X)\) coordinate bounds for an arbitrary infinite weight family. Present this sentence as explaining the limitation of that counting model, rather than as a coordinate bound established for every rank-two function.

**Open question.** The statement “We do not know the answer” is justified as the authors’ unresolved question. The reviewed arguments and sources do not settle it; this report does not certify literature-wide openness.

**Numerical — the displayed example at line 200 is correct.** Independently evaluating the two words gives, in both cases,
\[
(n,\sum P_id_i^2,\sum P_id_i^3)=(48,204,552).
\]
Together with \(\sum P_i(d_i-1)=n-1\), this proves the claimed collision for the stated linear combination of weights, whenever it satisfies the standing nonnegativity assumption.

**5. Reproduction, Lean builds, and axioms**

**Numerical — all four supplied program runs were reproduced.** Their complete stdout was byte-identical to the corresponding submitted data files; stderr was empty.

| Run | Exit code | Output comparison |
|---|---:|---|
| `check_sound.py` | 0 | Identical |
| `check_sound.py control` | 1 | Identical expected failures |
| `check_plane.py` | 0 | Identical |
| `check_plane.py control` | 1 | Identical expected failures |

The independent implementation additionally checked all 79,401 square pairs for degrees \(2\le d\le400\), all 97,985 words with at most 1500 leaves for Theorem 7, and all 64,682 such words over degrees 2–26 for Theorem 8. No coefficient collisions occurred in those ranges.

The independent programs and results are available as `independent_check.py`, `independent_results.json`, and `reproduction_results.json`.

**GAP in independent verification — both Lean files were NOT BUILT.**

The governing instructions require acquisition of a shared lock before any Lean run. That lock lies outside the permitted write scope, while this request permits programs and scratch files only in the working folder. I therefore did not run Lean or bypass the lock requirement.

Static inspection confirmed that both submitted sources contain no `sorry`, `native_decide`, or declared custom axioms, and that their SHA-256 hashes match the README. The requested `#print axioms` commands occur at `Sound.lean`, lines 625–628, and `Plane.lean`, lines 303–304.

The assertion at `paper.md`, line 204, that the commands list only `propext`, `Classical.choice`, and `Quot.sound` remains **the manuscript’s reported result, not an independently reproduced axiom audit**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-040](../papers/sound-colless-like-indices/paper.md) before its last changes; its line numbers refer to that version. After the report the changes listed in Section 10 of the paper were made, all suggested by the report: references for the bound in Section 4, for the packing in Section 5 and for the asymptotic formula in Section 6, an explanation in Section 6, and `f 1 = 0` in the statement of `Tree.sound_rank_three`; the statements about the review were changed too. These changes were not reviewed. *On the build, which the report lists as a gap:* on 2026-12-24 Claude, in an instance other than the one that wrote the files, separately compiled both files as they are published; the theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The programs written for the review are not included. The request number, names of internal folders and links to files on the reviewer's machine were removed or replaced, and in item 1 the link to an online copy of the book by Petković was removed; nothing else was changed. SHA-256 of the original report: `29a2ecd922e9baf11dde463334ed946e41ec6ef72b08adb59e0583ff7b737de2`.
