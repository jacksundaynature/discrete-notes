# Referee report on REQ-499

Reviewed frozen version, dated 2026-12-24. Line references below refer to its `paper.md`, `lean/MB.lean`, and `programs/check_mb.py`.

**Verdict: PROVED for Lemma 3, Theorems 1–2 including uniqueness, and Proposition 4.** The Lean statements faithfully represent the stated mathematical results. Both program outputs reproduce exactly. One sentence about [MRR] needs a scope clarification; a repair is supplied below.

Lean was not run, as requested. This report checks its statements and source arguments, without independently certifying compilation or the reported axiom output.

## 1. Lemma 3: PROVED

### Recursion and induction setup

The interpretation of \(M\) and its recursions at paper lines 50–54 are correct. An MB vertex contributes precisely when its size is odd and at least \(s\).

The base case \(a+b<s\), paper line 67, proves both assertions: all three \(M\)-values vanish, and in (Q) the remaining right side is at least \(2\).

For \(a+b\ge s\ge3\), every subsidiary pair used in the table has strictly smaller sum. Its entries remain ordered:

- In the odd–odd row with \(a>b\), \(x\ge y+1\), so \((x,y+1)\) is admissible.
- In the even–odd row, \(a\ge b\) likewise implies \(x\ge y+1\).
- The odd–odd case \(a=b\) is correctly treated separately.

Thus the induction includes the boundary \(b=0\) without difficulty.

### The table: PROVED

All four identities at paper lines 75–80 are correct under the standing assumption \(a+b\ge s\). In particular, the mixed-parity rows contain the necessary subtraction of \(1\), because \(a+b\) is odd and its root is counted.

For odd–odd inputs with \(a>b\), the two subsidiary sums agree:
\[
(x+1)+y=x+(y+1)=x+y+1.
\]
Their combined difference terms equal \(a-b\), giving exactly the displayed identity. If \(a=b\), then
\[
M(a+b)=M(2a)=2M(a),
\]
so \(S(a,b)=0\), as stated.

### Proof of (P): PROVED

Paper lines 84–88 cover all cases.

For odd–even inputs with \(a<s\), both MB children of \(a+b\) have size at most \(a<s\). Since \(a+b\ge s\) is odd,
\[
M(a+b)=1,\qquad M(a)=M(b)=0.
\]
The positive odd difference \(a-b\) is at least \(1\), proving (P).

For even–odd inputs with \(b<s\), the case \(a=b+1\) is the MB recursion itself. Otherwise \(a-b\ge3\), and (Q) supplies the result.

**There is no circularity here.** Although this last step invokes (Q) for the current pair, the subsequent proof of (Q) uses only assertions for strictly smaller sums.

### Proof of (Q): PROVED

The preliminary bounds at paper line 90 are valid. In particular, \(y+1<s\); when \(b\) is odd, \(y+2<s\), including \(s=3\).

Fact (ii), paper line 93, follows from
\[
M(x'+y')=M(2(y'+1))=2M(y'+1)=0
\]
when \(x'-y'=2\) and \(y'+1<s\). Consequently,
\[
S(x',y')=M(x')+M(y')+2\ge2.
\]

The complete case split is:

| Parities of \(a,b\) | Possible \(D=x-y\) under (Q) | Required contribution |
|---|---:|---|
| even, even | \(D\ge2\) | \(S(x,y)\ge1\), hence \(2S(x,y)\ge2\) |
| odd, odd | \(D\ge2\) | \(S(x+1,y)\ge1\) |
| odd, even | \(D\ge1\) | For \(D=1,2\), fact (ii) supplies \(2\) in one term; for \(D\ge3\), fact (i) supplies \(1\) in each |
| even, odd | \(D\ge2\) | For \(D=2,3\), fact (ii) supplies \(2\) in one term; for \(D\ge4\), fact (i) supplies \(1\) in each |

This verifies paper lines 95–103. Every unmentioned term is nonnegative by smaller-sum (P).

The restriction \(a-b\ge3\) cannot simply be weakened to \(a-b\ge2\). For example, with \(s=3,a=4,b=2\),
\[
M(6)=2,\qquad M(4)=M(2)=0,
\]
so \(S(4,2)=0\).

## 2. Theorems 1 and 2: PROVED

### Theorem 1

The threshold decomposition at paper lines 42–48 is exact, with nonnegative coefficients under the stated hypotheses.

For a threshold \(s\), the tree induction at line 61 is valid. When the root size is at least \(s\), its contribution is \(a-b\), and Lemma 3(P) gives
\[
C_{w_s}(T)
\ge M(a)+M(b)+(a-b)
\ge M(a+b).
\]
When the root size is below \(s\), the desired lower bound is zero.

No additional concavity, strict monotonicity, or positivity assumption is needed. The cases \(n=1,2\), outside the stated theorem, are also trivial.

### Theorem 2 and uniqueness

The hypotheses at paper lines 21–27 are sufficient. At every feasible split,
\[
h(d,j)\ge d\,h(1,j),
\]
with equality automatically for \(d=0,1\). The size-two vertex contributes \(h(0,2)=0\).

Writing \(w(j)=h(1,j)\), the comparison at paper line 29 is therefore valid:
\[
C_h(T)\ge C_w(T)\ge C_w(B)=C_h(B).
\]

Under the strict hypothesis, every vertex with \(d\ge2\) produces a strictly positive difference
\[
h(d,j)-d\,h(1,j).
\]
If \(T\) has minimum \(h\)-cost, equality throughout the comparison forces every such difference to vanish. Hence every split has \(d\le1\), and \(T\) is MB.

**Uniqueness does not require \(h(1,j)>0\).** Nonnegativity is sufficient, even if all these values vanish.

The convex examples and the explicit comparisons at paper lines 31–38 are also correct. In particular:

- At \(n=6\), the two indicated weighted linear costs are \(2w(3)\) and \(2w(6)\).
- For \(h(d,j)=\min(d,2)\) at \(n=9\), MB has cost \(3\), whereas attaching a leaf to a perfect eight-leaf tree gives cost \(2\).

## 3. Proposition 4: PROVED

### Part (a)

Paper lines 111 and 114 are correct.

For \(n=2^k,2^k\pm1\), the GFB and MB trees agree, so Theorem 1 applies.

For every other \(n\), write \(n=p+r\), where \(p=2^k\) and \(0\le r<p\). Then
\[
2\le r\le p-2.
\]
For the nondecreasing weight supported only at size \(n\), the MB cost is \(n\bmod2\), while the GFB cost is
\[
\min(r,p-r)\ge2.
\]
Thus GFB is not optimal.

### Part (b)

Paper lines 112 and 116 are correct. The cited zero-cost comparison can also be proved directly.

Suppose
\[
q=2^k<n<2q,\qquad n\ne3.
\]
Then \(k\ge2\). Use
\[
w(j)=
\begin{cases}
1,&j\le q,\\
0,&j>q.
\end{cases}
\]
Start with a perfect \(q\)-leaf tree and repeatedly attach one new leaf above its root until reaching \(n\) leaves. Every added unbalanced vertex has size greater than \(q\), so this tree has cost zero.

The MB root children have sizes in \([q/2,q]\). A subtree in this interval can have zero cost only if all its splits are equal, and hence its size is a power of two. The only possibilities are \(q/2\) and \(q\). The two MB children cannot both be such powers:

- Equal sizes would give \(n=q\) or \(n=2q\).
- Unequal sizes would differ by \(q/2\ge2\), contradicting the MB condition.

Therefore MB has positive cost. For \(n=3\), the tree is unique; for powers of two, MB has zero cost for every nonnegative weight.

## 4. Lean correspondence: CORRECT

The correspondence table at paper lines 126–135 faithfully describes the source.

| Paper claim | Lean source | Assessment |
|---|---|---|
| \(M\), small values, even and odd recursions | Lines 19–45 | Correct for \(s\ge3\) |
| Lemma 3 | `PQ`, lines 48–155 | Exact natural-number reformulation |
| Threshold lower bound and MB equality | `le_ci`, `ci_mb`, lines 199–224 | Correct |
| Threshold decomposition | Lines 228–263 | Correct; size-two contributions vanish |
| Theorem 1 | `thm1`, lines 269–282 | Faithful |
| Theorem 2 hypotheses | `Hyp`, lines 285–289 | Faithful |
| Theorem 2 | `thm2`, lines 323–326 | Faithful |
| Strict uniqueness | `thm2_unique`, lines 377–386 | Faithful |
| MB existence and uniqueness up to swaps | Lines 342–373 | Faithful for positive leaf counts |

Specific points checked:

- `PQ` expresses (P) by adding \(b\) to both sides. Its (Q) correctly omits \(M(s,b)\), since \(b<s\).
- `thm1` assumes nonnegativity at \(3\) and adjacent monotonicity through \(N\). These imply precisely the required nonnegativity and monotonicity on the finite domain.
- `Hyp.lin` uses \(d+2\le j\), matching \(d\le j-2\).
- `dif` is the absolute difference of the two natural-number leaf counts.
- `Iso` permits independent child swaps, matching unordered tree shapes.
- `thm2_unique` states equality with the MB cost iff `Iso`; together with `thm2`, this is exactly the claimed characterization of minimizers.
- The quadratic example at lines 391–397 includes the strict inequality.

Static inspection found no `sorry`, `admit`, `native_decide`, or added axiom declaration. The file contains the four reported `#print axioms` commands. Their actual output and successful compilation were not rechecked here.

## 5. Earlier-work descriptions

### [FHW]: CORRECT

Paper lines 33 and 154 accurately describe Theorem 3.8: convexity and strict increase give MB optimality, and the stated strict inequality between the first two increments gives uniqueness. Lemma 3.11 supplies the linear lower-bound criterion under its additional nonnegativity and strict-increase assumptions. [FHW, Theorem 3.8 and Lemma 3.11](https://arxiv.org/html/2506.08614v3#Thmtheorem3.8)

For an exact comparison with Theorem 2, normalize
\[
g(d)=f(d)-f(0).
\]
This changes every \(n\)-leaf tree’s cost by the same constant \((n-1)f(0)\). Convexity gives \(g(d)\ge d\,g(1)\), with strict inequality for \(d\ge2\) under the stated increment condition. Thus the attribution is sound.

### [CFHRW], Corollary 7: CORRECT

Paper lines 114 and 153 correctly report the coincidence of MB and GFB precisely at powers of two and their immediate neighbours, together with uniqueness of the minimum-Colless tree at those sizes. This agrees with Corollary 7 on printed page 35. [CFHRW, Corollary 7](https://arxiv.org/pdf/1907.05064#page=35)

### [MRR]: CORRECT for the three named dissimilarities; GAP in the scope of the final sentence

Paper line 156 correctly identifies the degree-based function \(f\) and correctly summarizes Propositions 6–7 for mean deviation from the median, standard deviation, and variance. However, “So they contain no weight that depends on \(n_v\)” must be restricted to those three choices. The general dissimilarity definition permits size dependence. [MRR, definition and Propositions 6–7, pp. 5–7](https://arxiv.org/pdf/1805.01329#page=5)

For example, take \(f\equiv1\), so a binary \(a\)-leaf subtree has \(f\)-size \(2a-1\). Define, for any nonempty real sequence,
\[
D(x_1,\ldots,x_k)
=\frac{\max_i x_i-\min_i x_i}{2}
 \left(1+\left|\frac1k\sum_i x_i\right|\right).
\]
This is symmetric, nonnegative, and vanishes exactly on constant sequences. At a binary split \((a,b)\), it gives
\[
D(2a-1,2b-1)=|a-b|(a+b),
\]
which represents the nonconstant weight \(w(j)=j\).

**Repair:** replace the final sentence by:

> For these three choices of dissimilarity, the binary restrictions have no nonconstant weight depending on \(n_v\). The general framework permits other dissimilarities.

This clarification does not affect any proof in the manuscript and does not establish that [MRR] already proves the present optimality theorem.

The historical search count at paper line 158 was not independently audited. No novelty conclusion is asserted in this report.

## 6. Computations: REPRODUCED

Both requested executions were rerun:

| Execution | Exit status | Comparison with saved data |
|---|---:|---|
| `python3 programs/check_mb.py` | 0 | Byte-identical |
| `python3 programs/check_mb.py control` | 1, expected | Byte-identical |

The normal run reports **`ALL OK 1418375`**, with exactly the saved counters and lists.

The control run reproduces all three intended failures:

- Invalid extension of (Q), first at \(s=3,a=4,b=2\).
- Omitting \(2^k-1\) from Proposition 4(a).
- Extending Theorem 1 to \(w(j)=1/j\), first at \(n=6\).

All four SHA-256 values listed in the README match the frozen files.

The program implements the reported ranges correctly. Its split recurrence computes the exact minimum over all binary tree shapes. In the strict random cases, uniqueness of the optimal root split at every smaller size implies uniqueness of the whole shape.

The references to “Proposition 3” in program lines 4, 40, and 56 are stale numbering: they concern **Proposition 4**. This is cosmetic.

### Additional definition-based checks

A separate checker constructs actual trees, walks their vertices, enumerates unordered shapes, and builds GFB trees by repeatedly joining the two smallest trees.

Its results were:

| Check | Range | Result |
|---|---|---|
| Lemma 3(P) | \(a+b\le180,\ 3\le s\le181\) | 1,482,299 cases passed |
| Lemma 3(Q) | Same range, applicable pairs | 1,214,318 cases passed |
| Threshold costs over all unordered shapes | \(3\le n\le16\) | All 19,765 shapes passed |
| Proposition 4 classifications | \(3\le n\le16\) | Both matched |
| Strict uniqueness for \(h(d,j)=d(d-1)\) | \(3\le n\le16\) | Unique MB minimizer |

These are **numerical checks**, separate from the proofs above.

The exact-arithmetic result for \(d^2/j\) through \(n=300\) is reproduced, but remains a finite computation. At \(n=6\), the stated \(d^2/j^2\) costs \(2/9\) and \(1/9\) are correct.

## 7. Review limitations and disposition

PDF text extraction provided the cited statements; PDF screenshot requests returned tool errors. No Lean execution was attempted.

The auxiliary checker was written from tree definitions after inspecting the submitted files. The prescribed derivation-before-reading-justification order was not fully maintained, so this review should not be described as blind.

**Disposition:** the mathematical results are accepted as **PROVED**. Narrow the [MRR] sentence as specified above and update the program’s proposition numbering. No mathematical counterexample or unresolved proof gap was found.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-033](../papers/colless-balanced-trees/paper.md) before its last changes; its line numbers refer to that version. After the report the sentence on [MRR] was replaced as the report proposes, with two additions; the proposition numbers in `check_mb.py` and in its two saved outputs were corrected, so that their hashes differ from those that the report checked; and the descriptions of the review were added. These changes were not reviewed. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `70d879ebf57d8af80779664828a5708ebf1c31ef0d271a826cba874ba419eae5`.
