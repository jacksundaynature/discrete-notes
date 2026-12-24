**Verdict: CORRECT.** Theorem D and its finite positive measure corollary follow from the submitted argument. The new cases are valid, and the reused cases apply throughout \(1<\theta<2\). The four requested Lean declarations faithfully express the result, including uniqueness up to exchanging children.

There is one **GAP in the description of computational coverage**, repairable by narrowing the wording. No mathematical **WRONG** step or unresolved proof **GAP** was found.

References below use `mid/MID.md`, `mid/lean/`, and `v2/paper.md` from the frozen material. The reviewed hashes are:

```text
MID.md:
b0a96cd052247f58c31bd51ffa0ffdf6a65875e04d7b5f9e8bebbcbc1421d21d

v2/paper.md:
70cd8fb7baae243799279dc764f6c4c10fc3db86051443005c01157319983df5
```

Mathematical conclusions below are **PROVED**. Executed finite checks are **NUMERICAL**. Lean was not run.

**Review of the new arguments — PROVED**

| Item and source lines | Verdict | Finding |
|---|---|---|
| Theorem D, `MID.md:5` | **CORRECT** | For each positive number of leaves, exactly one unordered rooted tree shape minimizes the cost. |
| Corollary, `MID.md:7–8` | **CORRECT** | Finite mass makes all relevant kernels integrable. Positive mass in the open interval supplies strictness against every different shape. Weights need only be defined for \(n\ge3\). |
| Types and representative values, `MID.md:14` | **CORRECT** | Using type U throughout the open interval leaves \(r\ge2\) in type L and \(A\ge2\) in type H. Also \(h(P,1)<1\), increasing with \(P\). |
| (G*), base \(r=1\), `MID.md:36` | **CORRECT** | At \(P=2\), the assertion reduces to \(2/(6-\theta)<2/(3-\theta)\). For \(P\ge4\), (S) and the displayed lower bound on \(h(P,1)\) suffice. |
| (G*), difference formula, `MID.md:38–39` | **CORRECT** | Formula (2) applies to both \(r\) and \(r+1\), including the boundary \(r+1=J\). |
| (G*), dyadic propagation, `MID.md:41` | **CORRECT** | The cross-multiplied difference is exactly \(Kr+K(\theta-1)+\theta(r+1-\theta)>0\). |
| (G*), power remainder, `MID.md:43` | **CORRECT** | The cross-multiplied difference is \(2Q^2-2Q+3Q\theta+\theta-\theta^2>0\). |
| (G*), other remainders, `MID.md:45` | **CORRECT** | The induction uses the smaller argument \(r\). The remaining term is negative, and the comparison of the two correction denominators has the stated direction. |
| \(b=1\), `MID.md:47` | **CORRECT** | For nonpowers \(a>P\), \(h(a,1)>h(P,1)\). For powers, the split is representative. |
| (G2′), noncrossing case, `MID.md:51–55` | **CORRECT** | The smaller-total hypothesis supplies the comparison at \((r,2)\). The bound on the change in \(S_p\) is strictly below the increase in \(h(\,\cdot\,,2)\). |
| (G2′), crossing case, `MID.md:57` | **CORRECT** | The terms through \(2J\) have negative total. The remaining sum is \(<1/J\), and repeated type-H reductions give \(f(J-1)\ge f(3)>1/2\). Finally \(a\ge11\) implies \(h(a,2)>3/4\). |
| Type U with \(b=P\), `MID.md:61–63` | **CORRECT** | The factorization is exact and strictly positive because \(\theta>1\). |
| Type U with \(b<P\), `MID.md:65` | **CORRECT** | The \(b=1\) case was established separately; otherwise (X)(i) applies with \(A=1\). |
| Equal type-U parts, `MID.md:67` | **CORRECT** | (S) gives the upper bound at \((2P,2)\), strictly smaller than \(2f(P+1)\). This includes \(P=2\). |
| C5, `MID.md:69` | **CORRECT** | The correction \(2/(n-\theta)\) in (G*) exactly produces the required root numerator \(r-1\). |
| C6, `MID.md:71–75` | **CORRECT** | Both root numerators are correct. The denominator comparison proves \(h(A,P)>h(A,1)-h(P,1)\); the remaining bracket is strictly positive. |
| Induction order, `MID.md:77` | **CORRECT** | (G*) is independent of Proposition 1′. (G2′) uses only smaller totals. The same-total power comparisons are used in decreasing exponent order. |

In the crossing case of (G2′), the bound \(f(J-1)\ge f(3)\) deserves one explicit sentence in an English proof: for \(J\ge8\), the representative split of \(J-1\) reduces its nonpower child to \(J/2-1\), adding a nonnegative contribution; iteration ends at \(3\).

**Applicability of the reused arguments — PROVED**

| Reused item and paper lines | Verdict | Verification for \(1<\theta<2\) |
|---|---|---|
| Digit formula (2), `123–130` | **CORRECT** | It remains valid for \(r\ge2\), including the stated dyadic boundary. Type U is handled separately. |
| (M), `136` | **CORRECT** | \(2A-\theta>0\) for \(A\ge1\), and all relevant denominators are positive. |
| (S), `138–146` | **CORRECT with the revised equality list** | For \(b\ge2\), every noninitial increment has positive factor \(b-\theta\). Equality occurs precisely when \(2^k\le2b\). For \(b=1\), equality follows directly from the type-U definition. |
| (X)(i),(ii), `148–192` | **CORRECT** | For \(b\ge2\), \(b>\theta\). The derivative argument in (ii) requires no stronger upper bound on \(\theta\). |
| (X)(iii), `194` | **CORRECT with strict inequality** | Write \(T=A+P+b\). The factor \(q(\theta)=2Pb-\theta T+\theta^2\) satisfies \(q'(\theta)=2\theta-T<0\). For \(b\ge3\), \(q(2)\ge0\), hence \(q(\theta)>0\) for \(\theta<2\). The old exceptional equality disappears. |
| Power comparisons, `259–280` | **CORRECT after the stated substitutions** | Replace the old \(b=1\), type-L \(b=2\), and type-U \(b=P\) arguments by the new ones. All other reductions retain their hypotheses. |
| Type-L \(b=P\), equation (3), `266–271` | **CORRECT** | \(A>P\), and both terms in the displayed expression are positive. |
| Exhaustive case division, `284–297` | **CORRECT** | The same type table remains exhaustive. The equal-U case is replaced by `MID.md:67`. |
| C2, `311–342` | **CORRECT** | All three orderings retain positive denominators and the required signs. In the H–H case, excluding type U gives \(A,B\ge2\), so necessarily \(P\ge4\). |
| C3, `344–377` | **CORRECT** | Excluding type U gives \(v\ge2\), so \(2Q+2\le A+B<4Q\); consequently the intermediate total is not type U. The two estimates use only \(\theta\le2\), and \(Q(5Q-3\theta)>0\). |
| C4, `379–406` | **CORRECT** | The representative decompositions remain valid after excluding type U. The polynomial is decreasing for \(\theta\le2\), and its displayed value at \(2\) is positive. |
| Telescoping and equality criterion, `412–416` | **CORRECT** | Summing the nonnegative split defects gives the lower bound. Equality forces every defect to vanish. |

This proves Proposition 1′, including its complete equality characterization. Recursive representative splits exist at every positive size and determine a unique unordered shape, proving Theorem D.

**Lean statement correspondence**

| Declaration and source lines | Verdict | Meaning |
|---|---|---|
| `thmD`, `MidTree.lean:122–123` | **CORRECT** | For \(1<\theta<2\), any tree `g` satisfying `All Good g` has no greater cost than any equal-size tree `t`; equal cost implies `Iso g t`. |
| `exists_good`, `MidTree.lean:79` | **CORRECT** | Such a tree exists for every \(m\ge1\). Combined with `thmD`, this supplies existence of the unique minimizing shape. |
| `good_iff`, `MidTree.lean:131–134` | **CORRECT** | At totals \(2^k+1\), \(k\ge1\), one child has size \(1\); elsewhere the split is GFB. Including \(k=1\) changes nothing, since \(3\) has only the split \((2,1)\). |
| `corD`, `MidTree.lean:195–197` | **CORRECT** | For a finite positive measure concentrated almost everywhere on \([1,2]\), the mixture is minimized by every `All Good` tree. Nonzero open-interval mass makes every equal-cost competitor isomorphic to it. |

The supporting definitions match the mathematics:

- `BT.n`, `BT.cost`, and `BT.All` are at `MidTree.lean:17–33`.
- `BT.Iso`, at `MidTree.lean:36–39`, permits matching or swapping children recursively. It expresses precisely the requested unordered rooted-tree equivalence.
- `Good`, at `MidMain.lean:11–12`, includes the exceptional \((2^k,1)\) splits and excludes the displaced GFB splits.
- The range condition in `good_iff`,
  \[
  2^s\le2x,\qquad x\le2^{s+1},
  \]
  describes the GFB split \(\{2^s,x\}\).
- `corD` constrains `w` only at \(n\ge3\). This is appropriate: cherry contributions vanish, including at the endpoint \(\theta=2\).
- `le_closed`, at `MidTree.lean:188–192`, obtains endpoint optimality by continuity. Thus `corD` does not depend on importing Theorems A and B.

The four inspected source files contain no occurrence of `sorry`, `admit`, `native_decide`, or an explicit `axiom` declaration. Compilation and the claimed axiom output were not independently checked.

**Executed checks — NUMERICAL**

I ran the supplied program exactly once:

```text
python3 -B …/mid/check_mid.py 200 400
```

It exited with code **0**. For each parameter
\[
\frac{1000001}{1000000},\quad
\frac{101}{100},\quad
\frac54,\quad
\frac32,\quad
\frac74,\quad
\frac{199}{100},\quad
\frac{1999999}{1000000},
\]
the output reported:

```text
recursion n<=400 mismatches: [] | points 20147 | <=0: {}
```

Thus, for each parameter, the program found:

- agreement of the minimum values and complete unordered optimal root-split sets for \(3\le n\le400\);
- strictly positive values for all **20,147 implemented comparison margins**.

Its built-in controls failed as intended. The first reported recursion mismatch was \(n=5\) at \(\theta=9/10\), and \(n=10\) at \(\theta=21/10\).

For an independent exact check, I wrote `spot_check.py` in the designated working folder. It enumerates unordered binary tree shapes directly and evaluates the cost from the definition, without importing the supplied program or its representative-split function.

| Parameter and size | Exhaustive range | Proposed \(T_n^*\) cost | Actual minimum | Minimum minus proposed |
|---|---:|---:|---:|---:|
| \(\theta=9/10,\ n=5\) | All 3 shapes | \(30/41\) | \(620/861\), root split \((3,2)\) | \(-10/861\) |
| \(\theta=21/10,\ n=10\) | All 98 shapes | \(2360/3081\) | \(60/79\), root split \((8,2)\) | \(-20/3081\) |

Both minima were unique. These checks independently confirm failure outside the claimed parameter interval.

The sandbox rejected the requested `nice` priority adjustment; the command nevertheless executed the program successfully. No restriction was bypassed.

**Coverage wording — GAP, repairable**

`MID.md:80` says:

> “All inequalities above at all \(2\le b\le a\le200\) and all \((a,1)\)…”

This overstates what the program checks. Its branches evaluate selected comparison margins, not every intermediate inequality in the proof. In particular, it directly checks some type-U defects instead of separately checking every intermediate C5 estimate.

Replace that description with:

> Using exact rational arithmetic, `check_mid.py 200 400` evaluated 20,147 implemented comparison margins at each of the seven listed parameters, with no nonpositive margin. Its recursion over all root splits agreed with the claimed minimum values and unique unordered optimal root splits for every \(3\le n\le400\). The controls \(\theta=9/10\) and \(\theta=21/10\), tested through \(n=40\), produced mismatches and nonpositive comparison margins as intended. These finite checks support, but do not replace, the proof.

**Replacement text for Section 8**

## 8 Resolvent weights between the two endpoints

**Theorem D.** *Let \(1<\theta<2\), and put \(w(n)=1/(n-\theta)\) for \(n\ge3\). For every positive integer \(n\), exactly one unordered rooted binary tree shape minimizes \(C_w\). Denote it by \(T_n^*\). Every inner vertex with \(2^k+1\) leaves, \(k\ge2\), has split \((2^k,1)\); every other inner vertex has the GFB split.*

**Corollary.** *Let \(\mu\) be a finite positive measure on \([1,2]\), and define*
\[
w(n)=\int_{[1,2]}\frac{d\mu(\theta)}{n-\theta},
\qquad n\ge3.
\]
*Then \(T_n^*\) minimizes \(C_w\) for every \(n\). If \(\mu((1,2))>0\), it is the unique minimizing shape.*

*Proof of Theorem D.* Fix \(1<\theta<2\). Use the definitions of Section 2, but designate every number \(2^p+1\), \(p\ge1\), as type U, with representative split \((2^p,1)\). Consequently, type L has remainder at least \(2\), and the nonpower part in type H is at least \(2\). Define \(f\) recursively by these representative splits. In particular,
\[
f(2^p+1)=h(2^p,1)=\frac{2^p-1}{2^p+1-\theta}<1.
\]

We prove
\[
f(a)+f(b)+h(a,b)\ge f(a+b),
\]
with equality exactly at representative splits, up to exchanging the parts.

The digit formula (2) remains valid for remainders at least \(2\), including its dyadic boundary. Lemma (M) remains valid. In (S), the increment
\[
\frac{(D-b)(b-\theta)}
 {(2D+b-\theta)(D+b-\theta)}
\]
is strictly positive when \(b\ge2\) and \(D>b\). For \(b=1\), the split is representative.

Parts (i) and (ii) of (X) apply when \(b\ge2\). For part (iii), with \(b\ge3\), its numerator factor
\[
q(\theta)=2Pb-\theta(A+P+b)+\theta^2
\]
decreases strictly on \((1,2)\). Since \(q(2)\ge0\), it is strictly positive throughout this interval.

The remaining comparisons require the following replacement for (G):
\[
f(a+1)-f(a)
<
h(P,1)-\frac2{a+P+1-\theta},
\qquad a=P+r,\quad P=2^p,\quad 1\le r<P.
\tag{G*}
\]

We prove (G*) by strong induction on \(a\). If \(r=1\) and \(P=2\), it reduces to
\[
\frac2{6-\theta}<\frac2{3-\theta}.
\]
If \(r=1\) and \(P\ge4\), (S) gives
\[
f(P+2)\le h(P,2)<h(P,1).
\]
Moreover,
\[
h(P,1)\ge\frac3{5-\theta}>
\frac2{10-\theta}\ge\frac2{2P+2-\theta},
\]
which proves the claim.

Now let \(r\ge2\), and choose a power \(J\) with \(J/2\le r<J\le P\). The digit formula gives
\[
f(a+1)-f(a)
=f(r+1)-f(r)
-\frac{2J-\theta}{(J+r-\theta)(J+r+1-\theta)}
+\sum_{K=2J,4J,\ldots,P}
 \frac{K-\theta}{(K+r-\theta)(K+r+1-\theta)}.
\]
When \(P\) is doubled to \(K=2P\), the added term is smaller than the increase in the correction term on the right of (G*), because
\[
2K(K+r-\theta)-(K-\theta)(2K+r+1-\theta)
=Kr+K(\theta-1)+\theta(r+1-\theta)>0.
\]
Also \(h(K,1)\ge h(K/2,1)\). It therefore suffices to treat \(P=J\).

If \(r=J/2=Q\), then
\[
f(r+1)-f(r)=h(Q,1)\le h(J,1).
\]
The required remaining inequality is
\[
\frac2{5Q+1-\theta}
<
\frac{4Q-\theta}{(3Q-\theta)(3Q+1-\theta)}.
\]
After multiplication by positive denominators, its difference is
\[
2Q^2-2Q+3Q\theta+\theta-\theta^2>0.
\]
If \(r\) is not a power of two, apply the induction hypothesis to \(r\), whose leading power is \(Q=J/2\). It yields
\[
f(r+1)-f(r)
<h(Q,1)-\frac2{r+Q+1-\theta}
<h(J,1)-\frac2{2J+r+1-\theta}.
\]
The remaining term in the displayed difference formula is negative. This completes the proof of (G*).

For every nonpower \(a=P+r\), we have \(h(a,1)>h(P,1)\). Thus (G*) proves strict inequality for the split \((a,1)\).

We next replace (G2). Let \(a=N+r\) have type L, where \(N\) is a power of two and \(2\le r<N/2\). Choose \(J\) with \(J/2\le r<J\). Assume the main inequality for smaller totals.

If \(r+2\le J\), the induction hypothesis gives
\[
f(r+2)-f(r)\le h(r,2).
\]
The digit formula gives
\[
S_N(r+2)-S_N(r)
<
\sum_{K=2J,4J,\ldots,N}\frac2K
=\frac2J-\frac2N.
\]
Here \(S_N(r)=f(N+r)-f(r)\). With \(x=r+2-\theta\le J\),
\[
h(a,2)-h(r,2)
=\frac{(4-\theta)N}{x(N+x)}
\ge2\left(\frac1J-\frac1{N+J}\right)
\ge\frac2J-\frac2N.
\]
Hence \(f(a+2)-f(a)<h(a,2)\).

Otherwise \(r=J-1\), so \(J\ge4\), \(N\ge2J\), and \(a\ge11\). In the difference \(S_N(J+1)-S_N(J-1)\), the terms through \(2J\) have negative total:
\[
h(2J,J+1)-h(J,J-1)-\frac{J-1}{3J-1-\theta}<0,
\]
because \(h(2J,J+1)=(J-1)/(3J+1-\theta)\). The remaining terms sum to less than \(1/J\). Also \(f(J+1)<1\), while repeated type-H reductions give
\[
f(J-1)\ge f(3)=\frac1{3-\theta}>\frac12.
\]
Therefore
\[
f(a+2)-f(a)<1-\frac12+\frac14=\frac34.
\]
Since \(a\ge11\),
\[
h(a,2)=1-\frac{4-\theta}{a+2-\theta}>\frac34.
\]
This proves strict inequality for type L with \(b=2\).

The remaining new cases are short.

For type U with \(a=P+1\) and \(b=P\),
\[
F(a,b)
=\frac{(P-1)(\theta-1)}
 {(P+1-\theta)(2P+1-\theta)}>0.
\]
For type U with \(b<P\), use the already proved \(b=1\) case or (X)(i).

For two equal type-U parts,
\[
f(2P+2)\le h(2P,2)
=\frac{2(P-1)}{2P+2-\theta}
<
\frac{2(P-1)}{P+1-\theta}
=2f(P+1),
\]
so the split is strictly suboptimal.

For C5, write \(b=P+1\), \(a=P+r\), \(2\le r<P\), and \(n=a+b\). The power comparison at \(P\), followed by (G*), gives
\[
f(n)\le f(a+1)+\frac{r+1}{n-\theta}
<f(a)+h(P,1)+\frac{r-1}{n-\theta}
=f(a)+f(b)+h(a,b).
\]

For C6, write \(a=A+P\), \(b=P+1\), \(P<A<2P\). Here \(P\ge4\). The power comparison at \(2P\) and the smaller-total inequality at \((A,1)\) give
\[
F(a,b)\ge
h(A,P)-[h(A,1)-h(P,1)]
+\frac{2(A-P)}{n-\theta}.
\]
The first difference is positive, since
\[
h(A,1)-h(P,1)
=\frac{(2-\theta)(A-P)}
 {(A+1-\theta)(P+1-\theta)}
<\frac{A-P}{A+P-\theta}
=h(A,P).
\]
Indeed,
\[
(A+1-\theta)(P+1-\theta)
>3(A-1)\ge2A-1>A+P-\theta,
\qquad 2-\theta<1.
\]

The other cases follow the induction of Section 4. First prove the power comparisons at each total in decreasing exponent order, then treat pairs without a power part. C2–C4 remain valid: their estimates use \(\theta\le2\), and the exclusion of type U supplies the same restrictions on remainders that were used at \(\theta=2\). In C3, in particular, the intermediate total satisfies \(2Q+2\le A+B<4Q\), so its representative decomposition is unchanged. The type table remains exhaustive.

Thus the main inequality holds, strictly away from representative splits. Summing it over the inner vertices gives \(C_\theta(T)\ge f(n)\), with equality precisely when every split is representative. These splits recursively construct one unordered shape at each positive size. This proves Theorem D.

*Proof of the corollary.* The same tree \(T_n^*\) is optimal at \(\theta=1\) by Theorem B and at \(\theta=2\) by Theorem A. Consequently
\[
C_\theta(T)\ge C_\theta(T_n^*)
\qquad(1\le\theta\le2).
\]
For \(s\ge3\),
\[
0<\frac1{s-\theta}\le1,
\]
so finite mass makes every relevant kernel integrable. Since each tree has finitely many vertices,
\[
C_w(T)-C_w(T_n^*)
=\int_{[1,2]}
 \bigl(C_\theta(T)-C_\theta(T_n^*)\bigr)\,d\mu(\theta)
\ge0.
\]
If \(T\) has a different shape, Theorem D makes the integrand strictly positive at every \(\theta\in(1,2)\). Positive mass there therefore makes the integral strictly positive. This proves the corollary.

The endpoint comparisons remain
\[
C_\theta(3,2)-C_\theta(4,1)
=\frac{\theta-1}{(3-\theta)(5-\theta)},
\]
and
\[
C_\theta(8,2)-C_\theta(6,4)
=\frac{2(2-\theta)}{(10-\theta)(6-\theta)},
\]
where the subtrees follow the rule of Theorem D. These explain the additional equalities at the endpoints.

A simple description of all weights for which the GFB tree is optimal remains unknown. For each fixed number of leaves, those weights form a convex cone because \(C_w\) depends linearly on \(w\).

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a working note (`MID.md`, not included) with the proof of Theorem D and Corollary 4 of [AMR-2026-023](../papers/equal-weights-colless/paper.md). The tree Tₙ* of the report is the tree Dₙ of the paper; (G*) and Proposition 1′ are (G′) and Proposition 3 there. The program `check_mid.py` is included as [`verify_middle.py`](../papers/equal-weights-colless/programs/verify_middle.py), with another description at its beginning and other names for two cases in its output. `v2/paper.md` is an earlier text of the paper. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `5e76064c2937ae32017ea0d5b59d9292588c7579000f07f27d13bb7e8f60a92e`.
