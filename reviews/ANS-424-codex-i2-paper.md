**REQ-424: confirmation review**

**Verdict: Theorems A, B and C are CORRECT.** The substantive repairs from ANS-409 have been incorporated correctly. The requested Lean statements match the mathematical results, with the distinction between ordered trees and unordered shapes explained below. Two local corrections remain: an inaccurate description of the counting recursion and a bibliographic locator inherited from ANS-409. The computational coverage should also be described more precisely.

This review concerns frozen `paper.md`, SHA-256:

```text
fbd05ca519fb1f8762d2d78faf1dbfbab940bff2b597864f4ded7b13abe31010
```

References below are to that paper unless another filename is given. Mathematical conclusions are **PROVED**; finite execution results are **NUMERICAL**; the assertion for \(1<\theta<2\) remains **CONJECTURE**. This was a confirmation review with access to ANS-409, not a blind review. I did not run Lean.

**Repairs and mathematical arguments**

| Item and paper lines | Verdict | Finding |
|---|---|---|
| Tree convention, 13 | **CORRECT** | Unordered, unlabelled rooted full binary tree shapes, up to root-preserving isomorphism, are now specified. |
| \(m(1)=m(2)=0\), 32 | **CORRECT** | Resolves the small arguments occurring in the digit formula. |
| Theorem A, 34–48 | **CORRECT** | Values, complete recursive split classification, and counts agree with the proved equality cases. |
| Theorem B, 79–87 | **CORRECT** | Infinite total mass is allowed; finiteness of the weighted integrals suffices. |
| Theorem C, 89 | **CORRECT** | Includes both endpoints and excludes every \(\alpha\notin[0,1]\). |
| Description after C, 91 | **CORRECT** | Now includes both mandatory \((2^k,1)\) departures and optional \((2^k,2)\) departures, recursively anywhere in the tree. |
| Types, representative splits and digit formula, 95–130 | **CORRECT** | The extension to \(r=J\) is valid. |
| (M), 136 | **CORRECT** | The separately defined cherry value resolves the singular endpoint. |
| (S), 138–146 | **CORRECT** | Identity, sign and complete equality list are correct. |
| (X)(i)–(iii), 148–194 | **CORRECT** | Both branches of (ii), the factorization in (iii), and its exceptional equality case are valid. |
| (G), 198–215 | **CORRECT** | The base cases and comparison of decreases establish the strict bound. |
| (G1), 217–232 | **CORRECT** | Only smaller-total inequalities are used, including at \(r=1\). |
| (G2), 234–253 | **CORRECT** | Both branches work. The exact crossing formula from ANS-409 is reproduced correctly. |
| Induction and power-summand cases, 257–280 | **CORRECT** | Descending order in the power exponent prevents circularity. |
| Exhaustiveness and exceptional exchange equality, 284–297 | **CORRECT** | No case is omitted; the zero exchange margin is followed by a strict comparison. |
| C5 and C6, 299–309 | **CORRECT** | Both comparisons are strict. |
| C2, 311–342 | **CORRECT** | All three orderings of \(A,B,P\) are handled correctly. |
| C3, 344–377 | **CORRECT** | Both branches, including \(u=v\), give strict positivity. |
| C4, 379–406 | **CORRECT** | The shortened polynomial argument is exact and strictly positive. |
| Corollary 2 and A.1–A.2, 412–418 | **CORRECT** | Telescoping proves the lower bound and the vertexwise equality criterion. |
| Counting argument, 420 | **CORRECT conclusion; WRONG intermediate description** | The sequence of subtree sizes needs the correction below. |
| Proof of B, 422–432 | **CORRECT** | Integrability and strictness are justified without finite total mass. |
| Proof of C, 434–444 | **CORRECT** | Integral representation, endpoints and counterexamples outside the interval are valid. |
| Other-weight counterexample, 446 | **CORRECT** | The costs are \(31/30\) and \(1\), respectively. |
| Middle-parameter assertion, 483–491 | **CONJECTURE**, correctly labelled | The endpoint comparisons are proved; they do not prove global optimality in the open interval. |

For the newly emphasized endpoint in **(M)**, when \(\theta=2\) and \(A=1\),
\[
h(1,1)=0,\qquad h(1,x)=1\quad(x>1).
\]
Thus monotonicity holds across the endpoint, although the derivative calculation itself applies only for \(x>1\). The existing sentence is sufficient.

For **C4**, direct expansion gives, with \(t=r-Q\ge0\),
\[
N(\theta)
=t\theta^2-2t(r+2Q)\theta+r(2Q^2+5Qt+t^2).
\]
Since \(Q\ge2\),
\[
N'(\theta)=2t(\theta-r-2Q)\le0\qquad(\theta\le2),
\]
and
\[
N(2)=2Q^3+Qt(7Q-12)+t^2(6Q-4)+t^3+4t>0.
\]
The constant term covers \(t=0\). No equality case is lost.

**Correction 1: the counting recursion, line 420**

The sentence beginning

> “For \(3\le r<2^k\) the optimal splits lead … through \(2^{k-1}+r\), \(2^{k-2}+r\) …”

is not literally correct for the full stated range. For example, \(15=8+7\) has its unique optimal root split \((8,7)\); it does not first descend to \(4+7=11\).

Replace that sentence and the following justification of \(c(2^k+r)=c(r)\) with:

> For \(3\le r<2^k\), choose \(j\le k\) with \(2^{j-1}\le r<2^j\). For \(i=k,k-1,\ldots,j+1\), the unique optimal split of \(2^i+r\) is \((2^{i-1}+r,2^{i-1})\). The unique optimal split of \(2^j+r\) is \((2^j,r)\). None of these sizes is of the form \(2^\ell+1\) or \(2^\ell+2\), since its remainder after removal of the leading binary digit is \(r\ge3\). The power-of-two children have unique optimal shapes, so \(c(2^k+r)=c(r)\).

The remaining recurrence
\[
c(6)=1,\qquad c(2^k+2)=1+c(2^{k-1}+2)\quad(k\ge3)
\]
then proves the stated binary-digit count. Theorem A.3 needs no change.

**Lean statement correspondence**

I read the declarations and their supporting definitions. The eight requested declarations have the following meanings.

| Declaration and source lines | Verdict | Correspondence |
|---|---|---|
| `thmA`, `TBTree.lean:146–149` | **CORRECT** | States the lower bound \(f(2,m)/(m-2)\) for `I2`, characterizes equality by `All (Good 2)`, and asserts existence of an attaining tree, for \(m\ge3\). |
| `f_formula`, `TBTree.lean:129–131` | **CORRECT** | Gives the digit formula, with an index shift explained below. |
| `good_succ`, `TBTree.lean:178–179` | **CORRECT** | At size \(2^k+1\), \(k\ge2\), `Good 2` means exactly \((2^k,1)\), in either order. |
| `good_other`, `TBTree.lean:218–220` | **CORRECT** | Away from those sizes, `Good 2` means GFB or \((2^k,2)\), \(k\ge3\), in either order. |
| `GFB_unique`, `TBTree.lean:167–168` | **CORRECT** | Determines a GFB **split** from its total, up to exchanging its parts. |
| `thmB`, `TBTree.lean:341–346` | **CORRECT** | Gives optimality for integrable nonnegative resolvent mixtures and the appropriate strictness condition. |
| `thmC`, `TBRpow.lean:123–125` | **CORRECT** | States global GFB optimality for \(n^{-\alpha}\) if and only if \(0\le\alpha\le1\). |
| `thmC_unique`, `TBRpow.lean:87–90` | **CORRECT** | For \(0<\alpha\le1\), gives optimality and says every equal-cost competitor has GFB splits throughout. |

The supporting definitions also agree:

- `BT.n`, `BT.cost`, `BT.I2sum`, `BT.I2` and `BT.All` are at `TBTree.lean:15–40`. The normalization is correct. Cherry contributions vanish.
- `Good` is at `TBMain.lean:10–12`. It excludes the nonoptimal GFB split at the exceptional \(\theta=2\) odd sizes and includes the extra endpoint splits.
- `f_pow`, `f_one`, `f_two` and `f_U` at `TBFun.lean:33–47` supply the remaining base formulas.

In `f_formula`, write its indices as \(j_L,i\). The paper’s indices are
\[
j=j_L+1,\qquad k=j_L+1+i.
\]
The finite sum then runs through precisely the exponents \(j+1,\ldots,k\). The Lean statement also permits the valid boundary \(r=2^j\).

The ordered-tree qualification in paper line 462 is correct. Neither `thmB` nor `thmC_unique` asserts equality of ordered `BT` values; their equality conclusion is `All GFB t`. Together with `GFB_unique`, induction on the number of leaves shows that all such trees represent one unordered rooted shape. Conversely, every unordered shape admits an ordering, and the costs and split predicates are invariant under child swaps. Thus these statements yield the paper’s uniqueness claims. The number of unordered optimal shapes remains unformalized, as the table correctly states.

For precision, replace the remark in the Theorem B row, line 459, with:

> Arbitrary measure space; \(c\ge0\) and \(\varphi\le1\) almost everywhere; each kernel \(c(\omega)/(n-\varphi(\omega))\) is integrable for \(n\ge3\). Equality forces GFB when it is not almost everywhere true that \(\varphi=1\) or \(c=0\).

Specializing to \(c=1\), \(\varphi(\theta)=\theta\), and the paper’s measure on \((-\infty,1]\) gives exactly Theorem B. Its uniqueness hypothesis becomes \(\mu((-\infty,1))>0\).

Source inspection found no `sorry`, `native_decide`, or added `axiom` declaration in the five files. Compilation, toolchain versions and the actual `#print axioms` output were not independently checked in this review.

**Program executions — NUMERICAL**

I ran each supplied program exactly once, sequentially, with the README arguments:

```text
python3 programs/verify_minimum.py 520
python3 programs/verify_cases.py 250
```

Both exited with code **0** and ended with **`ALL OK`**. Each output was byte-for-byte identical to its frozen saved output.

| Program | Observed coverage |
|---|---|
| `verify_minimum.py 520` | A’s values, complete optimal root-split sets and unordered counts for \(3\le n\le520\); exhaustive shapes through \(n=17\), including 24,631 shapes at 17 leaves. |
| Same program | Complete predicted root-split sets through \(n=300\) for \(\theta=1,9/10,1/2,0,-1,-7,-100,-100000\). |
| Same program | Conjectured root-split sets through \(n=300\) for \(\theta=101/100,3/2,19/10\); the explicit weight counterexample; its controls. |
| `verify_cases.py 250` | Implemented case margins for \(1\le b\le a\le250\), at the nine stated valid parameters, with no unexpected nonpositive margins. |
| Same program | The \(\theta=3/2\) control produced six failures in S and 161 in X(iii), as intended. |

All nine SHA-256 entries in `README.md:42–50` match their frozen files.

There is a **GAP in the coverage wording**, rather than a failed computation. Paper line 475 says:

> “Every inequality of Sections 3 and 4 …”

The program checks the implemented case margins, not every displayed intermediate identity, derivative estimate or inequality. Its Theorem B loop also checks root-split sets, rather than independently comparing a closed value formula.

Replace the first cell of line 475 with:

> Final comparison margins for the implemented cases of Sections 3 and 4, including the stated permitted equalities.

Use the same narrower description in `verify_cases.py:2–3` and the README file description. These finite checks support the arguments but do not replace them.

**Literature and attribution**

The corrected attribution of arXiv:1903.11670 to **Coronado–Rosselló** is **CORRECT** at lines 499 and 516. Its abstract page explicitly says it was subsumed by arXiv:1907.05064. [Coronado–Rosselló](https://arxiv.org/abs/1903.11670)

**Correction 2: WRONG bibliographic locator at lines 424 and 499.** The GFB minimality result in the cited arXiv:1907.05064v2 is headed **Proposition 6**, printed page 33, rather than Theorem 6. The source’s preceding prose itself contains an inconsistent “Theorem 6” reference, which also entered ANS-409. Replace both occurrences with:

> [CFHRW, Proposition 6]

The claim being cited is correct. The split formula is Proposition 5, so line 30’s locator is correct. [CFHRW, arXiv version](https://arxiv.org/pdf/1907.05064)

The remaining substantive literature descriptions are **CORRECT**:

- Lines 19 and 497 accurately describe the survey’s open questions. Its arXiv Section 9.9 leaves the arbitrary-\(n\) minimum, minimizing shapes and their number open; Proposition 37 gives the zero-value characterization. The authors’ website identifies the book counterpart as Proposition 14.4. [Survey](https://arxiv.org/pdf/2109.12281), [authors’ fact sheet](https://treebalance.wordpress.com/i%E2%82%82-index-equal-weights-colless-index/)
- Line 498 correctly describes CFS Theorem 4.1 and its scope. The publication metadata in line 515 is also correct. [CFS Theorem 4.1](https://arxiv.org/html/2502.12854v3#S4.SS1), [published article](https://link.springer.com/article/10.1007/s11538-025-01522-1)
- Lines 498 and 500 accurately distinguish BR. Appendix A.10 states the failure of clade-number representation; Appendix B.1 supplies equal-clade-count trees with different \(I_2\) values. [BR](https://arxiv.org/html/2610.40894#A1.SS10)

The abstract’s line 9 historical sentence is stronger than the bounded search establishes. Prefer:

> The survey [FHKKW] records the arbitrary-\(n\) minimum as open, while giving the zero minimum and unique fully balanced minimizer when \(n\) is a power of two.

For this confirmation I reopened the cited sources and made web searches using `"equal weights Colless" minimum minimal`, the CFS title, and site-restricted searches involving `Colless` in OEIS and the two named mathematics repositories. These checks were completed by **2026-12-24 10:05:44 JST**. They supplied no directly relevant contrary result, but do not constitute an exhaustive priority search. I did not repeat the original DataCite search or independently audit the historical search activity reported in line 502. No novelty claim is warranted from this review alone.

Section 10’s attribution is **CORRECT relative to the supplied record**. Its list of material adopted from ANS-409 matches that report, including the G2 crossing formula, shortened C4 argument, infinite-mass justification, explicit weight counterexample and endpoint comparisons. The separate session’s execution history at line 508 was not independently reproduced.

Finally, paper line 5 and README line 16 should be updated after attaching this report. Suitable replacement wording is:

> Confirmation report ANS-424 reviewed this English text and the stated correspondence with the Lean declarations, and reran both supplied Python programs successfully. Lean was not rerun in that confirmation review. The report records local corrections to the counting exposition, a citation locator and the description of computational coverage.

The mathematical theorem statements require no replacement.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-023](../papers/equal-weights-colless/paper.md) before Theorem D was proved; it was a conjecture there. The corrections it asks for are in the published text. ANS-457 is about the later text. The report above is unchanged. SHA-256 of the original report: `6add28e87c1ae4ba4b077a79a266dfef77c441c5f6fa50944c85eacdbaaf8760`.
