# Referee report

**Overall verdict: PROVED for the mathematical results under review.** Theorems 2, 4 and 6, Corollaries 3 and 5, and the necessary conditions in §5 are correct under the standing assumptions. I found no mathematical counterexample or substantive proof gap.

The Lean definitions and theorem statements match the paper, with harmless extensions described below. **I did not build Lean or independently obtain the axiom lists.** The numerical checks were reproduced, including an independent implementation.

All manuscript line references below refer to the submitted `paper.md`; Lean references refer to the submitted `lean/Sound.lean`.

## 1. Definitions and correspondence with [MRR]

**PROVED — the definitions agree mathematically** (`paper.md`, lines 13–35).

Exact short excerpts from [MRR] are:

- Trees: “a rooted, finite tree without out-degree 1 nodes”.
- Isomorphism convention: “two isomorphic trees are equal”.
- Dissimilarity domain: “set of all non-empty finite-length sequences of real numbers”.

The corresponding mathematical definitions are
\[
f:\mathbb N\longrightarrow\mathbb R_{\ge0},\qquad
\delta_f(T)=\sum_{v\in V(T)}f(\deg(v)),
\]
and
\[
\mathbb R^+=\bigcup_{k\ge1}\mathbb R^k,\qquad
D:\mathbb R^+\longrightarrow\mathbb R_{\ge0},
\]
with
\[
D(x_1,\ldots,x_k)
 =D(x_{\sigma(1)},\ldots,x_{\sigma(k)}),
\qquad
D(x_1,\ldots,x_k)=0
 \iff x_1=\cdots=x_k.
\]
These are the original equations, with typography normalized. [MRR also explicitly uses \(f(0)\), including its leaf-counting example](https://pmc.ncbi.nlm.nih.gov/articles/PMC6155497/), so including \(0\) in the domain and counting leaves are unambiguous. Its index sums over internal vertices, and its Definition 9 and Lemma 10 give the soundness condition and collision criterion used here. [MRR, Methods](https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0203401).

The draft correctly distinguishes the sum defining size, which includes leaves, from the sum defining the index, which excludes them. Its formula (1) also correctly assigns the prefix multiplicity \(d_1\cdots d_{i-1}\) to \(f(d_i)\).

A minor clarification would help: if “variance” means the **sample variance** used by the program and [MRR], specify value \(0\) on singleton sequences. The usual formula divides by \(k-1\). This does not affect any tree computation here because unary vertices are excluded.

### Lemma 1

**PROVED** (`paper.md`, lines 33–35).

If two nonisomorphic fully symmetric trees have equal size, joining them beneath a binary root gives a nonfully symmetric tree with index zero.

Conversely, all summands in the index are nonnegative. Thus an index-zero tree has index-zero child subtrees and equal child sizes. Induction makes the child subtrees fully symmetric; injectivity of size on fully symmetric trees then makes them isomorphic.

For a restricted degree set \(S\), the converse collision construction needs an allowed root degree. The paper handles this correctly at line 86 by choosing \(d\in S\), using one copy of one subtree and \(d-1\) copies of the other.

## 2. Theorem 4: affine integer weights and counting

**PROVED** (`paper.md`, lines 50 and 62–82).

All steps of the argument are valid, including the two specifically requested checks.

### Making the coefficients nonnegative

Write
\[
f(d)=m_db+(d-1)c,\qquad m_d\in\mathbb Z.
\]
Since \(S\) is finite and \(d-1\ge1\), choose an integer \(K\ge0\) such that
\[
m'_d=m_d+K(d-1)\ge0
\]
for every \(d\in S\). With \(c'=c-Kb\),
\[
m'_db+(d-1)c'=m_db+(d-1)c.
\]

This works for every real \(b\), including \(b=0\) and negative \(b\). No division by \(b\) occurs.

### Telescoping and the range bound

Putting \(P_{h+1}=n(w)\), one has
\[
P_i(d_i-1)=P_{i+1}-P_i,
\]
so
\[
\sum_iP_i(d_i-1)=n(w)-1.
\]
Consequently,
\[
\delta_f(\mathrm{FS}(w))
=b\mu(w)+c(n(w)-1)+n(w)f(0),
\quad
\mu(w)=\sum_iP_im_{d_i}.
\]

For
\[
A=\max_{d\in S}\frac{m_d}{d-1},
\]
the nonnegative integer \(\mu(w)\) satisfies
\[
0\le\mu(w)\le A(n(w)-1).
\]
Thus, for fixed product \(n\), it has at most
\[
\lfloor A(n-1)\rfloor+1\le(A+1)n
\]
possible values. The paper’s slightly looser intermediate bound \(An+1\) is valid.

### Contribution of one permutation class

A permutation class has a fixed product \(n\). If \(\mu\) is injective within it, the class has at most \((A+1)n\) members. Its reciprocal-product contribution is therefore at most
\[
\frac{(A+1)n}{n}=A+1.
\]

There are at most \((L+1)^{|S|}\) content vectors for length-\(L\) words, whereas
\[
\sum_{w\in S^L}\frac1{n(w)}
=\left(\sum_{d\in S}\frac1d\right)^L.
\]
When the reciprocal sum exceeds \(1\), exponential growth contradicts the polynomial upper bound.

The resulting words are distinct and permutations of each other. Their leaf counts therefore agree, so **no rationality assumption on \(f(0)\) is needed**.

## 3. Theorem 2 and Corollary 3

### Necessity in Theorem 2

**PROVED** (`paper.md`, lines 37–42 and 86).

For an infinite \(S\), the nonnegative sum exceeds \(1\) exactly when some finite subset has sum exceeding \(1\). On that finite subset, clear the rational denominators of \(f(d)\) and apply Theorem 4 with \(c=0\).

The final root construction uses a degree in \(S\), so the counterexample remains in the restricted tree class.

### Sufficiency in Theorem 2

**PROVED** (`paper.md`, lines 88–104).

Even for infinite \(S\),
\[
g(d)=\sum_{\substack{e\in S\\e<d}}\frac1e
\]
is a finite rational sum. Thus the prescribed \(f(d)=dg(d)\) is rational and nonnegative on \(S\).

For \(a<b\) in \(S\),
\[
g(a)+\frac1a\le g(b).
\]
Also,
\[
g(d)+\frac1d\le1.
\]
Hence the half-open intervals
\[
J_d=[g(d),g(d)+1/d)
\]
are disjoint and contained in \([0,1)\). This remains valid at the boundary \(\sum_{d\in S}1/d=1\).

The normalized rational contribution satisfies
\[
x(w)=g(d_h)+\frac{x(w')}{d_h}.
\]
Induction gives \(x(w)\in J_{d_h}\).

If two sizes agree, then
\[
n(u)x(u)-n(w)x(w)
=(n(w)-n(u))f(0).
\]
The left side is rational. Irrationality of \(f(0)\) forces equal leaf counts, and then equal normalized contributions. Disjointness identifies the last letters; removing them preserves the two equalities. Repeated removal proves equality of the words. The empty-word case is correctly handled by product \(1\).

The final structural induction from word injectivity to soundness is valid.

### Corollary 3

**PROVED** (`paper.md`, lines 44–46).

The exact sum is
\[
\frac12+\frac13+\frac14=\frac{13}{12}>1.
\]
Rationality at these three degrees therefore precludes soundness, regardless of the nonnegative real value of \(f(0)\). Integer-valued functions are a special case.

## 4. Lean statement audit

**PROVED — statement correspondence, by static inspection.**

| Declaration | Assessment |
|---|---|
| `Tree`, lines 333–334 | Finite rooted trees with indexed children. Unary nodes exist in the ambient type but are excluded where required. |
| `Tree.Iso`, lines 339–341 | Recursive rooted-tree isomorphism: a permutation of the children, with recursively isomorphic matched subtrees. It forgets ordering at every vertex. |
| `Tree.Proper`, lines 344–345 | Excludes out-degree \(1\) at every vertex. |
| `Tree.FullSym`, lines 348–349 | Requires fully symmetric child subtrees and pairwise isomorphic children. Leaf conditions are vacuous. |
| `Tree.fsize`, lines 352–353 | Includes \(f(0)\) at every leaf and agrees with the paper’s size. |
| `Tree.index`, lines 357–359 | Adds the local dissimilarity only at nonleaves. |
| `Tree.IsDissim`, lines 362–363 | Multisets encode permutation invariance; values are nonnegative and vanish exactly on constant nonempty multisets. |
| `Tree.IsSound`, lines 366–367 | Quantifies over proper trees and states the required equivalence. |
| `Tree.DegIn`, `Tree.SoundOn`, lines 370–375 | Restrict all degrees to \(S\cup\{0\}\). With \(S\subseteq\{2,3,\ldots\}\), properness follows. |
| `Tree.main`, lines 583–597 | States exactly the existence equivalence in Theorem 2, including global nonnegativity and rationality only on \(S\). |
| `Tree.conjecture_rat`, lines 606–615 | States the stronger real-weight result assuming rationality at \(2,3,4\). |
| `Tree.conjecture`, lines 618–620 | States that no natural-valued weight function is sound, for any admissible dissimilarity. |

The following differences are harmless:

1. `IsDissim` assigns a nonnegative value to the empty multiset. The index never evaluates \(D\) there. Every paper dissimilarity extends by assigning \(D(\varnothing)=0\).
2. `IsSound` states an equivalence; the paper defines the nontrivial implication after observing the reverse implication. Under `IsDissim`, `FullSym.index_eq` supplies that reverse implication.
3. `main` also permits \(S=\varnothing\). Both sides are true: the only allowed tree is a leaf.
4. The Lean construction assigns rational values outside \(S\) rather than setting them all to zero as the paper does. Those values do not affect restricted soundness.
5. `conjecture_rat` does not assume nonnegative weights. This strengthens the result and includes the paper’s setting.

The formal proof structure also follows the hand argument: `collision_real` shifts integer coefficients, `con_inj` proves construction injectivity, and the tree lemmas connect word collisions and injectivity to soundness.

### Build and axioms: not independently verified

I did **not** run Lean. The mandatory shared lock lies outside the user-authorized writing directory, so I could not acquire it while respecting both instructions.

Static inspection found no `sorry`, `admit`, `native_decide`, `unsafe`, or custom `axiom` declaration. The four `#print axioms` commands at lines 625–628 are present but were not executed. Thus the claimed dependency list
`propext`, `Classical.choice`, `Quot.sound`
remains unverified in this review. This is a verification limitation, not a mathematical GAP.

## 5. Corollary 5

**PROVED** (`paper.md`, lines 52–54).

If \(r^k=q\in\mathbb Q\), then
\[
f(kj)=r^{kj}=q^j\in\mathbb Q.
\]
The reciprocal sum over positive multiples of \(k\), after omitting degree \(1\) if necessary, diverges:
\[
\sum_j\frac1{kj}=\infty.
\]
A finite subset therefore exceeds \(1\), and Theorem 4 applies after clearing denominators.

The argument covers \(k=1\), \(r=1\), and \(0<r<1\), and it does not require rational \(f(0)\).

## 6. Theorem 6

**PROVED** (`paper.md`, lines 58 and 108–114).

The standing assumption \(f\ge0\) remains in force; in particular, \(A\ge0\).

### Decimal bounds and induction

For \(s=27/25\), the three decimal lower bounds can be certified by the exact integer inequalities
\[
473^{25}2^{27}<1000^{25},\qquad
305^{25}3^{27}<1000^{25},\qquad
2237^{25}4^{27}<10000^{25}.
\]
They imply
\[
2^{-s}+3^{-s}+4^{-s}>
\frac{473}{1000}+\frac{305}{1000}+\frac{2237}{10000}
=\frac{10017}{10000}>1.
\]

The induction in line 108 is correct. For precision, write it as induction on \(\lfloor\log_2X\rfloor\), with the claim covering every real \(X\) at each stage. For \(1\le X<4\),
\[
W(X)\ge1>(X/4)^s.
\]
For \(X\ge4\), every \(X/d\), \(d\in\{2,3,4\}\), is at least \(1\) and has smaller induction rank. Therefore
\[
W(X)=1+\sum_{d=2}^4W(X/d)
>(X/4)^s\sum_{d=2}^4d^{-s}
>(X/4)^s.
\]

No change to the theorem is needed.

### Size bound and constant

Let
\[
M=\max\left(f(2),\frac{f(3)}2,\frac{f(4)}3\right),
\qquad A=f(0)+M.
\]
For a word with \(n\) leaves,
\[
0\le\delta_f(\mathrm{FS}(w))
\le M(n-1)+nf(0)\le An.
\]
These sizes are integers. Among words with \(n\le X\), they occupy at most
\[
\lfloor AX\rfloor+1\le(A+1)X
\]
values, since \(X\ge1\).

The proposed threshold gives
\[
X^{2/25}\ge4^{27/25}(A+1),
\]
equivalently
\[
(X/4)^{27/25}\ge(A+1)X.
\]
The strict lower bound on \(W(X)\) therefore forces a collision, including at equality in the threshold.

Distinct words encode nonisomorphic fully symmetric trees. Joining the colliding trees beneath a binary root gives index zero, fails full symmetry, and has at most \(2X\) leaves. Unlike Theorem 4, this argument does not require the two leaf counts to agree.

## 7. Necessary conditions and discussion in §5

### Affine rational-multiple condition

**PROVED** (`paper.md`, line 120).

Fix real \(b,c\), and let
\[
E=\{d\ge2:f(d)-(d-1)c\in b\mathbb Q\}.
\]
If its reciprocal sum exceeded \(1\), take a finite witnessing subset. Clearing the finitely many rational denominators gives the hypothesis of Theorem 4 with scale \(b/N\).

This also handles \(b=0\): the differences are zero and satisfy the integer-multiple condition directly.

### One rational dimension

**PROVED** (`paper.md`, line 122).

If the rational span of the values of \(f\) has dimension \(1\), write \(f(d)=q_db\) for rational \(q_d\). Choose a finite degree set with reciprocal sum exceeding \(1\), clear denominators, and apply Theorem 4 with \(c=0\). Dimension \(0\) is likewise nonsound.

### Finite dimension question

**CONJECTURE/HEURISTIC**, correctly presented as an unanswered question and a limitation of the displayed counting approach (`paper.md`, lines 124–126). The paragraph does not prove either existence or impossibility in dimension \(2\).

### Explicit example

**PROVED for the displayed pair; NUMERICAL for the bounded nonexistence search** (`paper.md`, line 128).

For
\[
u=(2,2,2,2,3),\qquad v=(6,2,2,2),
\]
both products are \(48\), and direct prefix sums give
\[
\sum_iP_id_i^2=204,\qquad
\sum_iP_id_i^3=552
\]
for both words. The \((d-1)\) contribution is \(48-1=47\) for each. Thus the stated collision for
\(\alpha d^3+\beta d^2+\gamma(d-1)\) holds for arbitrary coefficients and leaf weight, whenever these specify weights in the intended setting.

## 8. Computational verification

**NUMERICAL — reproduced with exact arithmetic.**

The author’s normal run exited successfully and reported **60,053 checks**. Both normal and control outputs matched their submitted data files byte for byte. The control run exited with status \(1\), as expected for its deliberately false assertions. All four README hashes matched.

I also wrote `independent_check.py`, using direct prefix contributions and a separate depth-first word enumeration, without importing the author’s code. It established:

| Check | Independently checked range/result |
|---|---|
| Three decimal certificates | Exact integer inequalities above |
| Word-count bound | \(1\le X\le60000\), using interval bounds; \(W(60000)=141275\) |
| Interval construction | All seven listed sets, through \(3000\) leaves; interval membership and pair injectivity |
| Simultaneous \(d^2,d^3\) collisions | All \(325364\) words over all degrees with at most \(3000\) leaves; minimum collision leaf count \(48\) |
| Simultaneous \(1,d^2,d^3\) collisions | None in that same finite range |
| Integer-coefficient shift | All words of lengths \(0\)–\(6\) over \(\{2,3,4\}\), in cases with \(b=0\) and \(b<0\) |

These finite checks support the examples; the general theorems rest on the arguments above.

## 9. Literature section

**PROVED — the wording limits the claim to the searched literature** (`paper.md`, lines 5 and 163–169).

Line 169 explicitly says that no proof or counterexample was found **within the stated search range**, identifies unread material and a failed search, and says the searches were not exhaustive. Line 5 explicitly declines a novelty claim. This does not assert that the result is universally absent from prior literature.

The assertion about the survey preprint is independently confirmed: its Colless-like-index discussion repeats the natural-valued-weight conjecture on printed page 38. [Fischer et al., arXiv preprint](https://arxiv.org/pdf/2109.12281).

I did not independently reproduce the historical DataCite, OpenAlex or OpenCitations counts, or the thesis searches. Those remain the authors’ reported search history. My supplementary Web checks concerned [MRR], the survey, and targeted searches for rational-weight results; they were not an exhaustive novelty search.

## 10. Editorial changes recommended

No substantive mathematical correction is required.

- Specify the singleton convention if sample variance or sample standard deviation is intended.
- Replace “by induction” at line 108 with “by induction on \(\lfloor\log_2X\rfloor\)” for explicit treatment of real \(X\).
- Update stale theorem numbers in Lean comments: lines 550 and 580 label results differently from the current paper.
- Replace the `AMR-2026-NNN` placeholders before release.
- Obtain a lock-compliant Lean build and the four actual axiom outputs before treating this review as independent confirmation of Lean compilation and dependencies.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a draft of [AMR-2026-040](../papers/sound-colless-like-indices/paper.md) that did not mention the known theorems on free semigroups of affine maps and did not contain Theorems 7 and 8, `lean/Plane.lean` and `check_plane.py`; its line numbers refer to that draft. Theorems 2, 4 and 6 and Corollaries 3 and 5 have the same numbers in the paper; Section 5 of the draft is now Section 6, and Section 8 is Section 9. The paper now says that the conjecture, one direction of Theorem 2 and Corollary 5 follow from known theorems and that Theorem 4 is essentially known; ANS-531 reviewed these attributions. The convention for sequences of length 1, the description of the induction in Section 4, the theorem numbers in two comments of `Sound.lean` and the report number were changed as the report suggests. *On the build, which the reviewer did not do:* on 2026-12-24 Claude, in an instance other than the one that wrote the file, compiled `Sound.lean` as it is published; its four theorems named in Section 4 of the report use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The programs written for the review are not included. The request number was removed and three words were replaced; nothing else was changed. SHA-256 of the original report: `8dc4979d88b8542c51b734d2e220b26bd12fc21d885518b9098054a7f586c1e7`.
