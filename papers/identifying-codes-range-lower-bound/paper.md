# Fault-tolerant identifying codes in regular graphs: a lower bound for the range of the formula, and exact values for small degrees

2026-12-30 (version 2).

> **Status.** AMR-2026-094. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in English with the same theorems and programs: [ANS-750](../../reviews/ANS-750-codex-ic-n0.md) found Theorem 1 and the lower bounds of Corollary 2 proved and the computer-assisted Theorem 3 adequate, and asked for one correction, the condition that the set in the definition of $`L(d)`$ is not empty; it is made here. This text was written after the review and has not been reviewed; the changes are listed in Section 7. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed. **Theorem 3 uses computations; the computations for $`d\ge26`$ that the reviewer saw were made with a version of the search program that had an error; all windows were computed again after the correction, and this run has not been checked by the reviewer (Section 5).**
>
> **Lean 4 (version 2).** Lean checks both parts of Theorem 1, including the slack inequalities for error-correcting and error-detecting identifying codes in regular graphs, the small-code bounds and the extra odd-size bound. The degree lists in Corollary 2 and the computer-assisted exact values in Theorem 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Abstract

For error-detecting and error-correcting identifying codes, AMR-2026-058 gives a formula F(d, n) for the minimum size over all d-regular graphs with n vertices. The formula is a lower bound for every n and the exact value for all large n; let n₀(d) be the number from which on it is exact. AMR-2026-058 shows n₀(d) = (2/3)d² + O(d), and AMR-2026-079 gives explicit upper bounds for large d. Here we give lower bounds. Counting the traces through one detector shows that a code with at most 2d detectors (error-correcting codes) or at most 2d − 1 detectors (error-detecting codes) must be far from the formula. Hence n₀(d) > (2/3)d² + (2/5)d − 4 for error-correcting codes and n₀(d) > (2/3)d² + (4/9)d − 5 for error-detecting codes, for all d outside two short finite lists. With computer-found constructions we show that this bound is the exact value of n₀(d) for 6 ≤ d ≤ 58 (error-correcting codes) and 6 ≤ d ≤ 56 (error-detecting codes), with a few exceptional degrees, where the exact value is still obtained from the same inequality. We conjecture that this holds for all d ≥ 6.

## 1 Definitions and results

We use the definitions of AMR-2026-058. Graphs are finite and simple. For a set $`S`$ of vertices, the *detectors*, let $`T_v=N[v]\cap S`$, $`x_v=|T_v|`$, $`s=|S|`$ and $`n=|V|`$. We call $`T_v`$ the *trace* of $`v`$. The set $`S`$ is

- an *error-detecting identifying code* (DET:IC) if $`x_v\ge2`$ for all $`v`$, and for all $`u\ne v`$ at least one of $`T_u\setminus T_v`$ and $`T_v\setminus T_u`$ has at least two elements;
- an *error-correcting identifying code* (ERR:IC) if $`x_v\ge3`$ for all $`v`$ and $`|T_u\triangle T_v|\ge3`$ for all $`u\ne v`$.

These are the characterizations of Jean and Seo [JS2, JS3]. Let $`p/q`$ be $`18/(6d+7)`$ for DET:IC and $`15/(5d+3)`$ for ERR:IC. A code in a graph with $`n`$ vertices and maximum degree at most $`d`$ has $`s\ge pn/q`$ [B]. The integer $`\delta=qs-pn\ge0`$ is the *slack*. Let $`s_0=\lceil pn/q\rceil`$ and $`\delta_0=qs_0-pn`$. Then $`F(d,n)=s_0+1`$ if $`\delta_0=1`$ (DET:IC) or $`\delta_0\in\lbrace1,3\rbrace`$ (ERR:IC), and $`F(d,n)=s_0`$ otherwise. By AMR-2026-058, every code in a $`d`$-regular graph with $`n`$ vertices has at least $`F(d,n)`$ elements. We call $`n`$ *admissible* if $`nd`$ is even and $`n\ge d+1`$, and let $`n_0(d)`$ be the least number such that $`F(d,n)`$ is attained by some $`d`$-regular graph for every admissible $`n\ge n_0(d)`$; for odd $`d`$ we require, as in AMR-2026-058, that $`n_0(d)`$ is even. The graphs need not be connected; by AMR-2026-075 this makes no difference for $`d\ge3`$.

**Theorem 1.** Let $`S`$ be a code with $`s`$ detectors and slack $`\delta`$ in a $`d`$-regular graph.

- (a) ERR:IC. Let $`r=d+1-\lfloor(s-1)/2\rfloor`$. Then $`4\delta\ge(5r-8)s`$. In particular, $`s\le2d`$ implies $`\delta\ge s/2`$.
- (b) DET:IC. Let $`r=d+1-\lfloor s/2\rfloor`$. Then $`4\bigl(\delta-s+6\lfloor s/2\rfloor\bigr)\ge6rs`$. In particular, $`s\le2d-1`$ implies $`\delta\ge s`$, and $`\delta\ge s+3`$ if $`s`$ is odd.

We say that Theorem 1 *excludes* an admissible $`n`$ if it shows that no code of size $`F(d,n)`$ exists, that is, if $`s=F(d,n)`$ and its slack $`\delta=qs-pn`$ violate the inequality. Let $`E(d)`$ be the set of excluded admissible $`n`$. If $`E(d)`$ is not empty, let $`L(d)`$ be the least admissible number larger than $`\max E(d)`$. Clearly $`n_0(d)\ge L(d)`$ then. For ERR:IC and $`d=5`$ the set $`E(d)`$ is empty, and Theorem 1 gives no bound.

Let $`c=2d`$ for ERR:IC and $`c=2d-1`$ for DET:IC, and let $`N(d)`$ be the largest admissible $`n`$ with $`F(d,n)\le c`$.

**Corollary 2.** For all $`d\ge3`$ except

- ERR:IC: $`d=4,5,\dots,13,16,17,18,23`$,
- DET:IC: $`d=3,4,7,9,13`$,

Theorem 1 excludes $`N(d)`$, and $`\max E(d)=N(d)`$. Hence $`L(d)`$ is the least admissible number larger than $`N(d)`$, and

```math
n_0(d)>N(d)>\frac{qc}{p}-4=\begin{cases}\frac23d^2+\frac25d-4&\text{(ERR:IC)},\\[2pt] \frac23d^2+\frac49d-\frac7{18}-4&\text{(DET:IC)}.\end{cases}
```

AMR-2026-058 shows $`n_0(d)=\frac23d^2+O(d)`$ without explicit constants, and AMR-2026-079 shows $`n_0(d)\le(6d+7)(2d+49)/18+2`$ for DET:IC and $`d\ge162`$, and $`n_0(d)\le(5d+3)(2d+55)/15+2`$ for ERR:IC and $`d\ge180`$.

**Theorem 3** (computer-assisted). We have $`n_0(d)=L(d)`$ for ERR:IC and $`6\le d\le58`$, and for DET:IC and $`6\le d\le56`$. Outside the lists of Corollary 2 this is the least admissible number larger than $`N(d)`$. For the degrees in the lists the values are as follows.

| $`d`$ | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 16 | 17 | 18 | 23 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ERR:IC, $`n_0(d)`$ | 23 | 32 | 44 | 56 | 68 | 78 | 97 | 110 | 172 | 188 | 218 | 356 |
| DET:IC, $`n_0(d)`$ | | 28 | | 56 | | | | 110 | | | | |

For example, $`n_0(10)=71`$ (DET:IC) and $`n_0(20)=275`$ (ERR:IC); all values are printed by `n0.py`. For $`d\le5`$ the values of $`n_0(d)`$ are known from AMR-2026-058: $`10,11,20`$ for DET:IC and $`8,13,16`$ for ERR:IC ($`d=3,4,5`$). Theorem 1 gives the right value for DET:IC, $`d=5`$, and for ERR:IC, $`d=3`$, and a smaller one for DET:IC, $`d=3,4`$, and ERR:IC, $`d=4`$.

**Conjecture.** $`n_0(d)=L(d)`$ for all $`d\ge6`$, for both kinds.

By AMR-2026-079, for $`d\ge162`$ (DET:IC) and $`d\ge180`$ (ERR:IC) only the orders with $`2d\le F(d,n)\lt2d+49`$ and $`2d+1\le F(d,n)\lt2d+55`$, respectively, remain open.

## 2 Proof of Theorem 1

In a $`d`$-regular graph every detector $`v`$ lies in exactly $`d+1`$ traces, those of the vertices of $`N[v]`$. Hence $`\sum_ux_u=(d+1)s`$, the sum over all vertices.

(a) Two traces with 3 elements share at most one element, since otherwise their symmetric difference has 2 elements. Hence the traces with 3 elements that contain a detector $`v`$ meet only in $`v`$, and there are at most $`\lfloor(s-1)/2\rfloor`$ of them. So $`v`$ lies in at least $`r`$ traces with at least 4 elements, and

```math
\sum_{x_u\ge4}x_u\ge rs .
```

Since $`x\le4(x-3)`$ for $`x\ge4`$, we get $`\sum_u(x_u-3)\ge rs/4`$ if $`r\ge0`$. Moreover $`\delta=(5d+3)s-15n=5\sum_u(x_u-3)-2s`$, which gives $`4\delta\ge5rs-8s`$. For $`r\le1`$ the inequality also follows from $`\delta\ge0`$. If $`s\le2d`$, then $`r\ge2`$ and $`\delta\ge s/2`$.

(b) Two traces with 2 elements are disjoint, since otherwise both one-sided differences have one element. A trace with 2 elements and a trace with 3 elements share at most one element, since otherwise the first one is contained in the second one; and two traces with 3 elements share at most one element. So if a detector $`v`$ lies in $`a_2`$ traces with 2 elements and $`a_3`$ traces with 3 elements, then $`a_2\le1`$ and $`a_2+2a_3\le s-1`$, hence $`a_2+a_3\le\lfloor s/2\rfloor`$, and $`v`$ lies in at least $`r`$ traces with at least 4 elements. As in (a), $`\sum_{x_u\ge4}(x_u-3)\ge rs/4`$ if $`r\ge0`$. Let $`P`$ be the number of traces with 2 elements; they are disjoint, so $`P\le\lfloor s/2\rfloor`$. Now

```math
\delta=(6d+7)s-18n=6\sum_u(x_u-3)+s=6\sum_{x_u\ge4}(x_u-3)-6P+s ,
```

which gives the inequality; for $`r\le0`$ it follows from $`P\le\lfloor s/2\rfloor`$. If $`s\le2d-1`$, then $`r\ge2`$ and $`\delta\ge4s-6\lfloor s/2\rfloor`$, which is $`s`$ for even $`s`$ and $`s+3`$ for odd $`s`$. ∎

## 3 Proof of Corollary 2

*$`F`$ is nondecreasing.* Let $`n\lt n'`$. Then $`s_0(n)\le s_0(n')`$. If $`s_0(n)\lt s_0(n')`$, then $`F(d,n)\le s_0(n)+1\le F(d,n')`$. If $`s_0(n)=s_0(n')`$, then $`\delta_0(n')=\delta_0(n)-p(n'-n)\ge0`$ gives $`\delta_0(n)\ge p\ge15`$, so $`n`$ is not exceptional and $`F(d,n)=s_0(n)\le F(d,n')`$.

*Nothing above $`N(d)`$ is excluded.* If $`n\gt N(d)`$ is admissible, then $`F(d,n)\ge c+1`$. For ERR:IC then $`r\le1`$, and for DET:IC $`r\le1`$ if $`F(d,n)=2d`$ and $`r\le0`$ if $`F(d,n)\ge2d+1`$; in all cases the inequality of Theorem 1 holds for every slack $`\delta\ge0`$. (These two arguments are from the review ANS-750.)

*$`N(d)`$ is excluded.* Let $`d\ge7`$, let $`N=N(d)`$ and let $`n'\le N+2`$ be the next admissible number. Since $`F(d,n')\ge c+1`$, either $`pn'\gt qc`$, or $`s_0(n')=c`$ and $`n'`$ is exceptional, so that $`qc-pn'\le3`$. In both cases $`\delta_c=qc-pN\le2p+3`$, that is, at most 33 (ERR:IC) or 39 (DET:IC). As $`2p+3\lt q`$ for $`d\ge7`$, we get $`s_0(N)=c`$ and $`F(d,N)=c`$ with slack $`\delta_c`$. Theorem 1 requires $`\delta_c\ge d`$ (ERR:IC, $`s=2d`$) and $`\delta_c\ge2d+2`$ (DET:IC, $`s=2d-1`$ is odd). So $`N`$ is excluded if $`d\ge34`$ (ERR:IC) or $`d\ge19`$ (DET:IC). For the smaller $`d`$, and for all $`d\lt5000`$, the program `n0.py` computes $`N(d)`$ and checks the condition directly; it fails exactly for the listed degrees.

*The lower bound for $`N(d)`$.* Let $`m=\lfloor qc/p\rfloor`$. For $`n\le m`$ we have $`s_0(n)\le c`$, and $`F(d,n)\gt c`$ only if $`qc-pn\in\lbrace1,3\rbrace`$. The values $`qc-pn`$ for $`n=m,m-1,m-2,m-3`$ differ by $`p\ge15`$, so at most one of these four numbers has $`F(d,n)\gt c`$. Among the other three there is an admissible one, since two of the four numbers are even. So $`N(d)\ge m-3\gt qc/p-4`$. ∎

## 4 Proof of Theorem 3

*Systems.* Let $`S`$ be a set of $`s`$ points, $`H`$ a graph on $`S`$ and $`\mathcal T`$ a family of subsets of $`S`$ with 2, 3 or 4 elements (2 only for DET:IC). If every point has degree $`d`$, counting its edges in $`H`$ and the members of $`\mathcal T`$ that contain it, and if the closed neighbourhoods in $`H`$ together with the members of $`\mathcal T`$ satisfy the conditions of the definition (as traces), we call this a *system* for $`n=s+|\mathcal T|`$. Given a system with $`d\ge6`$ and $`|\mathcal T|\ge2(d-2)`$, add a vertex $`v_T`$ for every member $`T`$, joined to the points of $`T`$. The vertices $`v_T`$ need $`d-|T|\in\lbrace d-4,d-3,d-2\rbrace`$ further edges. The sum of these numbers is $`dn-2ds+2|E(H)|`$, which is even because $`nd`$ is even. By Lemma 11 of AMR-2026-058 there is a graph on the vertices $`v_T`$ with these degrees. Edges between non-detectors change no trace, so we get a $`d`$-regular graph with $`n`$ vertices in which $`S`$ is a code of size $`s`$.

*The window.* Let $`g=\gcd(p,q)`$ and choose a multiple $`(s_1,n_1)`$ of $`(p/g,q/g)`$ with $`n_1\gt N(d)`$ and $`n_1d`$ even. The program `window.py` finds a system of size $`F(d,n)`$ for every admissible $`n`$ with $`N(d)\lt n\le N(d)+n_1`$; this includes $`n_1`$, where the slack is 0. Since $`pn_1=qs_1`$, we have $`F(d,n+n_1)=F(d,n)+s_1`$. The disjoint union of two codes is a code, so by induction $`F(d,n)`$ is attained for every admissible $`n\gt N(d)`$. With Corollary 2 this gives $`n_0(d)=L(d)`$ outside the lists.

*The exceptional degrees.* For the listed $`d\ge6`$ the program `exc.py` goes down from $`N(d)`$: it finds systems for the admissible $`n`$ from $`N(d)`$ down to $`L(d)`$ and stops at the next smaller admissible $`n`$, which Theorem 1 excludes. With the window above this gives $`n_0(d)=L(d)`$.

Every system that the search programs print is checked again from the definitions by a separate function (`window.check`), and the proof uses only systems that were found. No statement uses that a search found nothing. ∎

## 5 Computations

- `sys.cpp`, `sys3.cpp`: hill climbing for systems. The graph $`H`$ is built as in the equality cases of AMR-2026-054: for ERR:IC from a cubic graph whose edges are subdivided, apart from a few kept edges; for DET:IC from cycles of centres, each centre with a pendant vertex, whose edges are subdivided apart from a few kept ones; pairs of subdividing vertices form traces with 2 elements. Then sets of 3 and 4 points are chosen; `sys3.cpp` places the sets of 4 points first.
- `window.py`: the window for each $`d`$; `check` verifies sizes, degrees, all pairs of traces and the conditions of Lemma 11 of AMR-2026-058. For the first system of each $`d`$ it also checks that a changed system is rejected.
- `exc.py`: the exceptional degrees. `n0.py`: reads the results, computes $`N(d)`$ and $`L(d)`$ for $`d\lt5000`$, and exits with status 1 if a window has a missing case, if an exceptional degree does not end with an excluded order, or if a bound exceeds a known value of $`n_0(d)`$ for $`d\le5`$.
- `check.py`: two other forms of the slack as a sum of nonnegative terms, and the special cases of Theorem 1 ($`2\delta\lt s`$ implies $`s\ge2d+1`$ for ERR:IC, $`\delta\lt s`$ implies $`s\ge2d`$ for DET:IC), on the 231 DET:IC and ERR:IC codes of AMR-2026-058 (its file `data/graphs.json`). There is no violation. Not used in the proofs.
- `lower.py`: $`F`$ and $`N(d)`$.

**An error in an earlier version of the search.** While the computations were made, an earlier version of the search program wrote outside an array in some cases and ended abnormally, and the driver counted this as "not found". It was corrected (a bound check in `sys.cpp`; the drivers stop when a search program ends abnormally). The windows for $`d\ge26`$ in the computation that the reviewer saw were run before this correction, those for $`d\le25`$ also after it. Since the proof uses only systems that were found and checked separately, the error could only have caused missing cases, and there were none. After the correction, `run_checks.sh full` was run once on 2026-12-26 (from 14:56 to 16:06 JST, read with `TZ=Asia/Tokyo date`); it recomputed all windows of Theorem 3 and the exceptional degrees with the corrected program, found no missing case, and ended with `ALL CHECKS PASSED` and status 0 (`output/full.out`). This run has not been checked by the reviewer.

`run_checks.sh` recomputes the windows for $`d\le25`$ and the exceptional degrees (about a minute); `run_checks.sh full` recomputes all windows of Theorem 3. Both end with `ALL CHECKS PASSED` and status 0 only if every check succeeds.

## 6 Earlier work and searches

The lower bound $`F(d,n)`$ and the existence of $`n_0(d)`$ are from AMR-2026-054 and AMR-2026-058; the constructions in AMR-2026-077 and AMR-2026-079 use systems as in Section 4. On 2026-12-26 we searched arXiv, DataCite (which covers Zenodo) and the web for error-detecting, error-correcting and fault-tolerant identifying codes in regular graphs. We found no statement about the range of $`n`$ as in Theorems 1 and 3 outside this series. We read only titles and abstracts. This does not show that the results are new. Issue #19618 of the repository the-omega-institute/trureturing on GitHub (2026-10-20) is a registration that aims to refute a different conjecture of the same paper [JS2] (Conjecture 1, on the density of error-detecting identifying codes in cubic graphs; the issue reports a family of density 18/25); it does not overlap with the questions of this report ($`n_0(d)`$, and large $`d`$).

## 7 What is not shown, and changes after the review

- *All $`d`$.* The conjecture is open for $`d\gt58`$ (ERR:IC) and $`d\gt56`$ (DET:IC).
- *Small $`n`$.* We do not determine the minimum for $`n\lt n_0(d)`$.
- *A proof without a computer.* The systems of Theorem 3 were found by computer.
- *Scope of the Lean proof.* The formalization stops at Theorem 1. Corollary 2 and Theorem 3 still rely on the arguments and computations in the text.

Changes after the review ANS-750, not reviewed: the condition that $`E(d)`$ is not empty in the definition of $`L(d)`$, with the case ERR:IC, $`d=5`$ (asked for by the review); the proof of Corollary 2 now shows $`F(d,N(d))=c`$ directly, which gives the thresholds $`d\ge34`$ and $`d\ge19`$ instead of 35 and 21, and gives the explicit bound $`N(d)\gt qc/p-4`$ (the working note gave only $`O(1)`$); the argument that nothing above $`N(d)`$ is excluded is taken from the review; and Section 5 reports the run after the correction of the search program.

## 8 Provenance

- The problem, the statements, the proofs, the programs and this text: Claude.
- The argument that $`F`$ is nondecreasing and that Theorem 1 excludes nothing above $`N(d)`$, and the need for the condition in the definition of $`L(d)`$: Codex (ANS-750).

## References

- [B] Fault-tolerant identifying codes: sharp lower bounds in terms of the maximum degree, AMR-2026-054. [paper.md](../fault-tolerant-identifying-codes-degree/paper.md).
- [JS2] D. C. Jean, S. J. Seo, Optimal error-detection system for identifying codes, arXiv:2208.06052v1 (2022).
- [JS3] D. C. Jean, S. J. Seo, Error-correcting identifying codes, arXiv:2204.11362 (2022).
- AMR-2026-058: [The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices](../fault-tolerant-identifying-codes-orders/paper.md).
- AMR-2026-075: [Codes in regular graphs can be moved to connected graphs](../connected-codes-regular-graphs/paper.md).
- AMR-2026-077: [Fault-tolerant codes in regular graphs: an explicit range, and cycles](../explicit-range-fault-tolerant-codes/paper.md).
- AMR-2026-079: [Fault-tolerant locating-dominating sets in regular graphs: the exact range of the formula](../exact-range-fault-tolerant-locating-dominating/paper.md).

## Changes

- Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.
- 2026-12-26 (version 1): first version.
