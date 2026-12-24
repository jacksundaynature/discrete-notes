# ANS-633 — Review of Theorem 10

**Overall verdict: Theorem 10 is PROVED after a repair to the lower-bound proof.** The submitted proof contains a false intermediate assertion at `note.md`, line 42. The construction remains valid, and the missing case admits a short repair. The upper bound, reductions, and deduction of Theorem 3’s upper bound are correct.

Line references below refer to the submitted `note.md`, unless identified as references to version 1’s `paper.md`.

| Requested item | Verdict |
|---|---|
| 1. Gluing upper bound and four counts | **PROVED** |
| 2. Lower-bound construction | **GAP in the written proof; repaired below** |
| 3. Reduction outside the stated range | **PROVED**, with trivial boundary cases made explicit below |
| 4. Theorem 3’s upper bound from Theorem 1 | **PROVED** |
| 5. Exhaustive checks and controls | **Numerical: reproduced**, with independent checks described below |
| 5. Ten-leaf counterexample | **PROVED** that no proposed division exists; admissibility independently verified numerically |
| 6. Literature and priority | **GAP as to priority**; the explicit absence of a novelty claim is appropriate |

This review is not blind. I examined the existing definitions and derived the gluing counts before reading the new proof.

**1. Upper bound — PROVED**

Write
\[
L=r-a,\qquad k=d-L+1=a+d-r+1\ge1.
\]
Replace the consecutive blocks \(X_L,\ldots,X_d\) by \(R\), preserving the order of labels between blocks. This gives a binary unrooted tree after suppressing any degree-two vertices. If only \(R\) remains, simply forget its root.

For an agreement set \(S\) with \(s\ge4\), its smallest and largest labels determine its endpoint blocks.

If both endpoints belong to one block, every label of \(S\) belongs to that block. The required bound follows from the hypothesis for \(R\), or from version 1, Section 3, for \(X_j\).

Otherwise, the leaves selected in the first block form a decreasing chain; those in the last block form an increasing chain. Each intervening block contributes at most one leaf. These facts follow directly from the ordered branching characterization in version 1, condition (1).

The four counts at lines 35–38 are correct:

| Endpoint blocks | Bound for \(s\) |
|---|---|
| \(X_i,X_j\), with \(R\) outside the interval | \((i+1)+(j-i-1)+(r-j+1)=r+1\) |
| \(X_i,X_j\), with \(R\) between them | \((i+1)+(j-i-k)+(r-j+1)=r+2-k\le r+1\) |
| \(X_i,R\) | \((i+1)+(L-1-i)+(a+1)=r+1\) |
| \(R,X_j\) | \((d+1)+(j-d-1)+(r-j+1)=r+1\) |

The second row gives the exact number of intervening blocks; the weaker count used at line 36 is sufficient.

Sets of at most three leaves also satisfy the bound because this part of the proof assumes \(r\ge2\). Thus Theorem 1 applies:
\[
|R|+\sum_{j<L}D(r-j,j)+\sum_{j>d}D(r-j,j)
\le p_{r+1}
=\sum_{j=0}^{r}D(r-j,j).
\]
Subtracting the retained blocks proves
\[
|R|\le\sum_{j=L}^{d}D(r-j,j).
\]

The argument handles an empty prefix or suffix correctly.

**2. Lower bound — GAP at line 42, repaired**

The construction at line 40 is correct. For \(r<a+d\), there are at least two blocks, and an integer
\[
L\le l\le d-1
\]
exists. Rooting between \(X_l\) and \(X_{l+1}\) preserves the number of leaves. The underlying unrooted tree is induced by the full construction of Section 3, so its agreement sets have at most \(r+1\) leaves.

The problem is the following assertion at line 42:

> “So \(j\ge l+1\).”

The preceding argument excludes an increasing chain ending in a left-side block \(X_j\). That exclusion is false: a leaf from a block farther left can branch off at the attachment vertex of \(X_j\), followed by an increasing chain inside \(X_j\).

An explicit example is
\[
r=a=d=2,\quad
X_0=1,\quad X_1=((2,4),3),\quad X_2=5.
\]
Choose \(l=1\), giving the rooted tree
\[
((1,((2,4),3)),5).
\]
The leaves \(1<2<4\) form an increasing chain: \(1|24\). Its last leaf belongs to \(X_1\), so \(j=1\le l\), although the chain spans two blocks.

This refutes the intermediate assertion, not Theorem 10.

A complete replacement for the chain-counting argument is as follows.

Let an increasing chain end at \(w\in X_j\).

- If it lies entirely in \(X_j\), it has at most \(r-j\le a\) steps.
- If \(j\ge l+1\), its leaves outside \(X_j\) can include at most one from the left side of the root and at most one from each of
  \[
  X_{l+1},\ldots,X_{j-1}.
  \]
  Blocks beyond \(X_j\) have larger labels than \(w\), so cannot contribute. There are at most \(j-l\) outside leaves, giving at most
  \[
  (r-j)+(j-l)=r-l\le a
  \]
  steps.
- If \(j\le l\), the blocks encountered before \(X_j\), including the other side of the root, have labels larger than \(w\), so cannot contribute. At the attachment vertex of \(X_j\), however, the continuation toward smaller-index blocks can contribute one leaf. All such blocks share this branching vertex, so they contribute at most one leaf altogether. If the chain spans blocks, then \(j>L\), and its number of steps is at most
  \[
  (r-j)+1\le r-L=a.
  \]

For a decreasing chain ending in \(X_j\), the symmetric argument gives:

- at most \(j\le d\) steps within one block;
- for \(j\le l\), at most
  \[
  j+(l-j+1)=l+1\le d;
  \]
- for \(j\ge l+1\), a spanning chain requires \(j<d\) and has at most
  \[
  j+1\le d.
  \]

This repairs both directions of line 42.

When \(r=a+d\), the single block \(R(a,d)\) supplies the required construction, as stated at line 40. The zero-parameter and \(r=1\) cases at line 17 are also correct.

Consequently, the construction attains the upper bound, proving Theorem 10.

**3. Other values of \(r\) — PROVED**

The reduction at line 15 is correct under its stated assumptions \(a,d\ge1\), \(r\ge2\).

Every monotone chain is an unrooted agreement set: for at least four leaves this follows from its ordered branching structure, and smaller sets are automatically agreement sets. Hence
\[
a(R),d(R)\le r,
\]
so replacing \(a,d\) by \(\min(a,r),\min(d,r)\) preserves the feasible class.

The other ingredient is
\[
|S|\le a(R)+d(R)+1                                      \tag{*}
\]
for every agreement set \(S\).

For \(|S|\ge4\), use the least common ancestor of its smallest and largest labels. The two endpoint portions form decreasing and increasing chains. There is at most one selected leaf outside that ancestor’s descendant subtree. Extending each endpoint chain by a suitable leaf from the other portion, or by the outside leaf when present, bounds the two portion sizes by \(d(R)\) and \(a(R)\). This proves (*), as in version 1, Section 3. For sets of at most three leaves, (*) follows from \(a(R),d(R)\ge1\) whenever the tree has at least two leaves; a single leaf is immediate.

Thus an agreement bound with \(r>a+d\) is redundant.

For completeness, the omitted trivial cases are:
\[
F(r;a,d)=1\quad\text{if }a=0,\ d=0,\text{ or }r=0,
\]
and
\[
F(1;a,d)=2\quad\text{if }a,d\ge1.
\]

Equivalently, for arbitrary nonnegative integers \(r,a,d\), put
\[
A=\min(a,r),\qquad B=\min(d,r),\qquad t=\min(r,A+B).
\]
Then
\[
F(r;a,d)=F(t;A,B)
=\sum_{j=t-A}^{B}D(t-j,j).
\]
This also incorporates the trivial cases.

**4. Theorem 3’s upper bound from Theorem 1 — PROVED**

The remark at line 44 is correct.

Given only \(a(R)\le a\), \(d(R)\le d\), inequality (*) supplies the agreement bound for \(r=a+d\). The gluing upper bound then leaves exactly one omitted summand:
\[
|R|\le D(a,d).
\]

There is no circular use of Theorem 3’s upper bound. The required blocks use their explicit recursive construction, leaf counts, and chain bounds. The repair to line 42 is irrelevant to this deduction, which uses the upper-bound argument only.

**5. Computations and the failed partition idea**

**Numerical reproduction.** I copied the supplied programs into the designated working folder and ran:
```text
python3 -u check_glue.py 6
```
The completed output is byte-for-byte identical to `data/check_glue.txt`.

| Leaves in \(R\) | Admissible pairs | Inadmissible pairs | Exceptions | Control failures |
|---:|---:|---:|---:|---:|
| 2 | 44 | 0 | 0 | 14 |
| 3 | 116 | 16 | 0 | 38 |
| 4 | 464 | 196 | 0 | 156 |
| 5 | 2,632 | 1,988 | 0 | 899 |
| 6 | 19,226 | 22,354 | 0 | — |
| **Total** | **22,482** | **24,554** | **0** | **1,107** |

The control denominator is \(3,256\), as stated. All 230 lower-bound construction/root choices for \(2\le r\le7\) also passed.

**Independent numerical checks.** My programs do not import the supplied programs.

- Generated all 1,069 rooted labelled binary trees with 2–6 leaves by recursive root bipartitions.
- Computed chain parameters directly from rooted triples.
- Computed agreement sizes by exhaustive subset/quartet tests, and compared them with a separate endpoint-path algorithm.
- Checked all 12,828 gluing instances for these trees with \(r=2,3\), including admissible and inadmissible cases. There were no exceptions to the tested equivalence.
- Independently checked chain bounds for all 230 lower-bound construction/root choices through \(r=7\).
- Independently checked agreement bounds for all 79 such choices through \(r=5\).

The independently implemented root-path chain algorithm agreed with the triple-based algorithm on all 1,069 small trees.

These checks verify the constructions’ numerical behavior; they do not validate the false intermediate assertion at line 42.

The formula values at line 54 also agree:
\[
6,\ 10,\ 11,\ 8,\ 10,\ 5,\ 12
\]
in the order listed there. I did not repeat version 1’s larger extremal searches or regenerate the complete historical `part1.txt` listing.

**Ten-leaf example — confirmed.** For
\[
R=(((((1,((3,5),4)),2),10),9),((6,8),7)),
\]
the independent definition-based calculation gives
\[
a(R)=d(R)=2,\qquad \max|S|=4.
\]
Both independent agreement algorithms return \(4\).

All \(2^{10}=1,024\) assignments to the two proposed classes fail. Compiling `part.cpp` and running it on this example alone likewise reports one admissible tree and no P1 division.

There is also a short proof of nonexistence of the division. Let \(Y_1\) have bounds \((a,d)=(2,1)\), and \(Y_2\) have bounds \((1,2)\). Put
\[
A=\{1,2,3,4,5\},\qquad B=\{6,7,8,9,10\}.
\]

If \(z\in Y_1\cap B\), then any two \(u<v\) in \(A\) form a decreasing chain \(z>v>u\) with \(z\). Therefore \(Y_1\) contains at most one element of \(A\), and \(Y_2\) contains at least four.

Any four elements of \(A\) contain a leaf \(p\in\{1,2\}\) and two leaves \(q<t\) from \(\{3,4,5\}\). In the displayed tree, \(p<q<t\) is an increasing chain, contradicting \(a(Y_2)\le1\).

Thus \(Y_1\cap B\) must be empty. But then \(6,9,10\in Y_2\), and \(6<9<10\) is an increasing chain, again a contradiction.

Hence the stronger partition assertion at line 46 is false.

Reproduction artifacts retained in the working folder are `independent_check.py`, `independent_lower.py`, their output files, `rerun_glue.txt`, and `part_counterexample_output.txt`.

**6. Literature — priority remains unestablished**

The caution at lines 3 and 57 is appropriate. I found no earlier statement of the truncated Delannoy-sum extremum in this review’s scoped searches. This does not establish novelty.

Searches were performed on 25 December 2026 JST, during the review interval bounded by the clock readings **00:52:23** and **00:56:13**. Queries included agreement subtrees with Delannoy numbers, caterpillar agreement with Pell numbers, rooted increasing/decreasing chains with Delannoy numbers, and scoped searches of arXiv, OEIS, the trureturing GitHub repository, and Left to Solve pull-request pages.

The inspected abstracts provide relevant background rather than this exact statement: Martin–Thatte discuss logarithmic agreement bounds when one tree is a caterpillar, while Markin establishes the logarithmic order for arbitrary pairs. [Martin–Thatte](https://arxiv.org/abs/1201.5168), [Markin](https://arxiv.org/abs/1812.06951)

Disanto’s related work concerns enumeration by the largest completely unbalanced subtree, as described in its abstract; that abstract does not state the present labelled extremal problem. [Disanto](https://arxiv.org/abs/1202.5668)

The Delannoy-antidiagonal/Pell identity itself is already recorded in OEIS and should not be presented as new. [OEIS A008288](https://oeis.org/A008288/internal)

I did not independently certify the exact DataCite result counts reported at line 57. A direct OEIS page opening failed; its indexed entry was available. These limitations do not affect the proof.

**Required manuscript correction:** replace line 42’s exclusion of increasing chains ending on the left, and its symmetric decreasing-chain argument, with the complete cases in item 2 above. With that correction, Theorem 10 has a complete proof.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about `note.md`, a working note written before version 3 of [AMR-2026-062](../papers/common-subtrees-caterpillars-and-a-tree/paper.md). The note is not included, and the line numbers refer to it. Its result is Theorem 10 in Section 11 of the paper, where the lower bound is proved with the repair given here. The remark on Theorem 3 is Remark 3 there, and the tree with ten leaves is the example of Remark 4, with the argument from this report. The section that was written from the note was checked in [ANS-635](ANS-635-codex-062-thm10-confirm.md). The Lean proof of Theorem 10 was added later, and neither report covers it. The programs and outputs of the review are not included. The number in the title was replaced, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `98b42f4274b63101409ad997476062a2dc296262e41293944b3491bc0f606231`.
