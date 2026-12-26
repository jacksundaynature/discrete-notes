# Referee report on AMR-2026-181, frozen version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-181](../papers/nash-welfare-friends-hardness/paper.md), which is not included; its line numbers, also those for the program and its output, refer to that draft. The programs of the reviewer are not included. In this copy this note and a newline at the end of the file are added; nothing else was changed. SHA-256 of the original report: `106d237fe01a4cf35860a0201f2c8f65dc6723e8fe8d276482f619512fc583fc`.

**Theorem 1 and Corollary 2 are CORRECT.** I withdraw no claim. The reduction works for connected symmetric AFGs with the stated constants for every \(m\ge1\). The proof of the approximation gap survives the passage from products to geometric means.

**One computational label is WRONG.** Each broken-constant control reports four “wrong answers.” Each has **two wrong threshold decisions** and **four failures of the stronger prediction about the optimum**. The distinction affects the description of the controls only.

Line numbers below refer to `paper.md` unless a different file is named. I verified the folder manifest’s SHA-256 prefix `f9db860a` and the five paper-folder files against their entries.

## PROVED — Definitions and reduction

### CORRECT — Model, source, and membership in NP, lines 11–23, 121, 136–137

The valuations, symmetry, individual rationality (IR), and geometric mean agree with Pagano and Schlenga, pp. 5–6 and 10. The quotation on line 17 agrees with p. 10. Their Theorem 1 concerns symmetric AEGs, Corollary 1 imposes a fixed coalition-size cap \(s\ge3\), and Theorem 4 gives the stated \(2n\) approximation for symmetric AFGs. [Pagano and Schlenga, arXiv:2605.19030v1](https://arxiv.org/pdf/2605.19030v1)

A certificate gives one coalition label per agent. The verifier checks all utility signs and compares the integer product with the binary threshold. Each nonnegative utility is at most \(n(n-1)\), so the product has \(O(n\log n)\) bits. Maximizing the geometric mean over IR partitions is equivalent to maximizing their product.

### CORRECT — X3C preprocessing, symmetry, connectivity, and size, lines 27–44

Allowing repeated triples includes ordinary X3C. The two preliminary rejections are valid. To make the many-one reduction explicit, either rejection can return the connected two-vertex friendship graph with \(T=5\). Its maximum product is \(4\).

Every listed edge is mutual. Each set center meets the dummy center, every element center meets an incident set center, every filler center meets all set centers, and every leaf meets its own center. This proves connectivity even when \(m=q\) and there are no fillers.

The total item size is \(30m\), including when triples repeat. Thus \(Z=3999m(B+30)-1\), and the graph has \(n=O(m^3)\) vertices. Even an explicit adjacency matrix has polynomial size. The utility formula follows from \(nd-(k-1-d)=(n+1)d-k+1\).

### CORRECT — Threshold and forward implication, lines 46–52

The dummy contributes \((h-Z+1)^{Z-1}(h-1)(Z-1)\). In a cover partition every other coalition has size \(B+30\). The ordinary leaves number
\[
m(B-1)+27q+29(m-q).
\]
The item centers have internal friend counts \(10\) and \(30\), and the set centers have counts \(B+2\) and \(B\), with multiplicities \(3q,m-q,q,m-q\), respectively. This gives exactly line 48. All factors are positive. The threshold has polynomial bit length and can be constructed by integer arithmetic even on a no-instance.

## PROVED — Section 3

### CORRECT — Positivity, estimates, and Step 1, lines 56–65

The grand coalition gives everyone at least \(h-(n-1)=2\). In an IR partition with positive product, every agent therefore has strictly positive utility and hence an internal friend. This forces each leaf to stay with its center. Splitting along connected components preserves friend counts and strictly increases every affected utility.

For (a), integrate \(1/x\) from \(u\) to \(u'\) and use \(u'\le h\). For (b), use \(u'\ge hd'-(k-1)>h(d'-1)\) and \(\log(1+x)\le x\). Both bounds have the required direction.

### CORRECT — Step 2, line 67

The dummy leaves gain at least \((Z-1)B/h\ge B/2\) in total log utility. Since \(Z>B\), the combined center loss is at most \(2m/(B-2)<1\). Any disconnection left after removal can be handled by Step 1. Every remaining star retains its internal friendships.

### CORRECT — Step 3, lines 69–77

The replacement works for **every** choice of one adjacent set center per item. Connectivity before the split guarantees that such a choice exists. The total size of all items in the entire game is \(30m\), so even assigning every item of \(C\) to one set star gives size at most \(B+30m\).

For \(a\ge2\), each set leaf loses at least
\[
(a-1)B-30m\ge (a-1)B/2
\]
coalition partners. The log gain from these leaves alone is at least
\[
\frac{a(a-1)B(B-1)}{2h}
\ge (a-1)\frac{B(B-1)}h
> (a-1)\frac m2.
\]
The strict inequality reduces to \(3(B-1)>2(B+30)\), or \(B>63\).

A set center can lose at most \(r\) friends. All set centers together lose at most
\[
\frac{ar}{B-2}\le\frac{6m(a-1)}{B-2}\le\frac{m(a-1)}{100}.
\]
An item center previously adjacent to \(b\) set centers in \(C\), \(1\le b\le a\), goes from \(s-1+b\) friends to \(s\). Its log loss is at most \((b-1)/(s-1)\). Summing over at most \(3m\) items gives at most \(m(a-1)/3\). All new coalitions are subsets of \(C\), so no leaf loses utility. The net log gain exceeds
\[
m(a-1)\left(\frac12-\frac1{100}-\frac13\right)
=\frac{47}{300}m(a-1)>0.
\]
This accounts for items adjacent to several set centers, including fillers.

### CORRECT — Step 4 and normal form, lines 79–85

The bound \(h\ge4000K'\) follows from \(m(B+30)-(B+30m)=(m-1)B\ge0\). The item center’s utility ratio is at least \(1+(1-1/4000)/(s-1)\ge1+1/30\), giving log gain at least \(1/31\). The receiving set center gains \(h-s>0\) in utility. The remaining loss is bounded by
\[
\frac{2sK'}{h-K'}\le\frac{60}{3999}<\frac1{66}.
\]
The size bound includes the incoming item. Repeating the move therefore works even when several isolated items choose the same set.

## PROVED — Section 4 and the converse

### CORRECT — Inequality (1), lines 89–103

The leaf multiplicity \(B+29+\delta_j-r_j\) is essential. Multiplication by \(-\delta_j/L\) and cancellation of the constant term give line 93 exactly. For an item center, \(L_s\ge9L\), and a coalition with \(\delta_j<0\) contains at most two items. The total possible positive contribution from those centers is at most \(2|\delta_j|/(9L)\) per such coalition.

The normalized set-center vectors have equal sums because both count \(t\) attached items and the size deviations sum to zero. Their common mean is
\[
\overline Y=B-\frac{B+29}{h}+\frac{2q}{m}>B-1.
\]
The two target values are separated by \(2\), so \(|z_j|\le2/(B-1)\). For completeness, \(f(z)=\log(1+z)-z+z^2\) has derivative \(z(1+2z)/(1+z)\) and minimum \(f(0)=0\) on \([-1/2,1/2]\). This verifies the quadratic bound in line 97. Jensen’s inequality then gives the stated \(4m/(B-1)^2\) allowance.

For positive deviations, \(0.9\delta^2-3\delta\ge0.6\delta^2\) already at \(\delta=10\). For negative deviations, \(-r\delta\ge0\) and \((2/9)|\delta|\le0.4\delta^2\) whenever \(|\delta|\ge10\). These estimates give (1) with the stated signs.

### CORRECT — Inequality (2) for all \(m\ge1\), lines 105–111

A nonzero deviation vector has at least two entries of absolute value at least \(10\). The constant check can be written as
\[
\frac{4mh}{(B-1)^2}
=\frac{16}{3}\frac{B(B+30)}{(B-1)^2}<6
\quad\Longleftrightarrow\quad
B^2-258B+9>0.
\]
This holds for every \(B\ge3000\). Since \(0<L<h\), (1) gives \(\log(P/T)<-114/h\) for an unbalanced normal-form partition. The weak inequality printed in (2) suffices. For \(m=1\) the deviation must vanish, and all preceding bounds still hold.

### CORRECT — Reverse implication and Theorem 1, lines 52, 85, 113

At \(P\ge T\), every item load is \(30\). The only possibilities are one filler or three element stars. The \(m-q\) fillers occupy distinct set coalitions, leaving exactly \(q\) triples. Each of their three distinct element centers must be adjacent to that set center, which has exactly those three element neighbors. The partition uses every element once. This extracts an exact cover, including when the input contains duplicate triples. Together with the forward direction and NP membership, this proves Theorem 1.

## PROVED — Corollary 2

### CORRECT — Normalization and approximation gap, lines 21, 115–117

The improvement arguments apply to any **IR partition of positive product**. Splitting into components after dummy removal restores the hypothesis needed for Step 3. Each multi-set coalition needs one replacement, and each isolated item needs one move. All choices can be made by scanning the friendship graph. There is no search over sequences of improving partitions.

For a yes-instance, the approximation guarantee gives
\[
P_{\rm alg}\ge \frac{T}{(1+\varepsilon)^n}
> T\exp(-114/h),
\qquad \varepsilon=\frac{114}{nh},
\]
because \(\log(1+\varepsilon)<\varepsilon\). Normalization preserves this strict inequality. Equation (2) forces balance, and line 113 recovers a cover. A no-instance cannot pass the cover check. The reciprocal \(nh/114\) is \(O(n^2)\), and the rational parameter has \(O(\log n)\) bits. The algorithm can check IR and inspect the resulting cover using integers throughout.

**WRONG if read literally — “Given any partition of positive product,” line 115, also lines 56 and 129 in isolation.** Two leaves placed together without their centers each get \(-1\). Put everyone else in one coalition. Every remaining agent has a friend there, so the product is positive while the two leaves are separated from their centers. Line 15 restricts Nash welfare to IR partitions, and the approximation guarantee supplies this restriction. The proof is sound in that domain. Replace “positive product” by “all utilities positive” in the normalization statement and specify IR in line 56 and the program description.

## COMPUTED — Reproduction and independent checks

### CORRECT — The 36 standard instances, lines 127–131

The supplied `run_checks.sh` returned `ALL OK` and matched the frozen output byte for byte. I also wrote an independent checker. It classified families by the multiset of element-incidence masks under permutations of the triple indices, evaluated utilities from friend and enemy counts, and optimized over all star partitions. It retained tied maximizing partitions and the margin to the best strictly lower score.

| \(q\) | \(m\) | With cover | Without cover | Wrong threshold decisions | Least \(h\log(T/P^*)\) without cover |
|---:|---:|---:|---:|---:|---:|
| 1 | 1–4 | 4 | 0 | 0 | — |
| 2 | 2 | 1 | 0 | 0 | — |
| 2 | 3 | 2 | 2 | 0 | 198.913422 |
| 2 | 4 | 11 | 12 | 0 | 199.018551 |
| 3 | 4, chosen | 1 | 3 | 0 | 199.018551 |
| **Total** | | **19** | **17** | **0** | **198.913422** |

All maximizing star partitions found had the stated structure. In every yes-instance their utility multiplicities matched the target exactly. The independent calculation used 85-digit decimal logarithms truncated to integer units of \(10^{-65}\). Every best-to-strictly-lower margin exceeded \(2h\) such units, and all tied winners had identical utility multiplicities. This resolves the rounding issue for these runs. The supplied program alone uses a tolerance and returns one maximizing witness (`check_reduction.py`, lines 6–11, 33–47, 71–79).

For the 100 seeded draws on 131 agents, I also compared each agent’s utility directly with the degree formula. All 13,100 comparisons agreed. The draws represented 86 distinct partitions. The supplied test compares aggregate log products (`check_reduction.py`, lines 81–101).

### CORRECT — Both controls break the reduction, line 132

For each control, all four \(q=2,m=3\) instances had \(P^*>T\), including both no-instances. All four optima violated the stated structure in each control.

| Control | Maximizing partition observed | False positives | False negatives |
|---|---|---:|---:|
| \(B=40,\ h=4000m(B+30)\) | Dummy alone, all other stars together | 2 | 0 |
| \(B=27000,\ h=m(B+30)+3\) | Every star alone | 2 | 0 |

### WRONG — “wrong answers 4” as a decision-error count, `output/check_reduction.txt` lines 10–11 and `check_reduction.py` lines 74–78, 113–115

Line 77 counts a cover instance with \(P^*>T\) as wrong. For example, the triples \(012,012,345\) admit the cover \(012,345\). Both controls give \(P^*>T\), so the threshold decision is correctly yes. Both also violate the stronger prediction \(P^*=T\) on yes-instances.

The repair is to count `reached != c` as a decision error and record `c and v > T + eps` separately as a yes-instance overshoot. Each control then reports **2 decision errors, 2 yes-instance overshoots, and 4 structural failures**. If the controls are intended to enforce these counts, line 114 should test them explicitly. Its current `not (w or b)` accepts any single discrepancy of either kind.

The computational corrections leave both proofs intact.
