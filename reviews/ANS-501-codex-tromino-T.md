# Referee report on REQ-501: the contact quantity \(T\) and bad chains

**Verdict:** Proposition 1, Lemmas 2–3, Proposition 4, and the periodic statement of Corollary 5 are **PROVED**. The contact decomposition correctly identifies bad chains as the only components with negative contribution, exactly \(-M\) each.

Section 6 clearly separates conjecture from proof. Its three acknowledged gaps are the principal obstacles for \(m\ge5\). For \(m=4\), the proposed cost model also needs an additional argument because its minimum is insufficient. The model’s minimum can itself be proved for every \(M\ge2\).

One numerical statement is **WRONG**: `NOTE_T.md:54` reports 656 bad-chain occurrences, whereas the frozen output totals **759**. Both supplied programs passed their reruns.

All note references below are to the frozen `NOTE_T.md`.

## 1. Definitions and counting conventions — PROVED

Lines 5–13 correctly define maximality, empty runs, deficiency, and \(T\). Maximality is equivalent to having no horizontal or vertical run of \(m\) empty cells. Consequently every empty run has length between \(1\) and \(M=m-1\), and \(\delta\ge0\).

The phrase “count modulo \(\Lambda\)” must retain **orbits of actual geometric contacts**, including multiplicities. Distinct bars in the infinite packing can represent the same bar orbit. Their contact still counts.

Likewise, the quotient contact graph should retain distinct facing-pair edge orbits, with their weights. These conventions make the statements valid for any period lattice. Alternatively, one may first pass to a sufficiently large rectangular period.

The supplied implementation has a small-period limitation discussed in §6 below; this does not invalidate the definitions or theorems.

## 2. Proposition 1 and its corollary — PROVED

**References:** lines 16–24.

Let \(U=A-mn\), and let \(\rho\) count all horizontal and vertical empty runs modulo the period lattice. Counting each empty cell in its two runs gives
\[
2U=M\rho-\delta.
\]

There is one horizontal run for each occupied-to-empty transition to the right, and similarly vertically. There are \(2mn\) positive-direction incidences starting at occupied cells. Occupied-to-occupied incidences consist of:

- \(Mn\) internal bar adjacencies;
- \(c\) interbar contacts.

Thus
\[
\rho=2mn-Mn-c=(m+1)n-c.
\]
Substitution yields
\[
\begin{aligned}
2A
&=2mn+M(m+1)n-Mc-\delta\\
&=(m^2+2m-1)n-Mc-\delta.
\end{aligned}
\]
Therefore
\[
\boxed{T=Mc+\delta-2Mn=(m^2+1)n-2A.}
\]

In terms of density,
\[
\frac{T}{A}=\frac{m^2+1}{m}\,d-2.
\]
Hence
\[
d\ge\frac{2m}{m^2+1}\iff T\ge0,
\]
with equality on one side exactly when equality holds on the other. This is the claimed periodic reformulation. Normalizing by \(A\) or \(n\) makes the “average \(T\)” terminology independent of the chosen fundamental domain.

**Boundary remark, line 25 — PROVED with explicit conventions.** For an \(N\times N\) box, let \(n_N\) count wholly contained bars, \(c_N\) count contacts with both cells inside, and \(\delta_N\) use the empty runs clipped to the box. For fixed \(m\), boundary-crossing bars and clipped runs change the preceding counts by \(O_m(N)\). Consequently
\[
Mc_N+\delta_N-2Mn_N
=(m^2+1)n_N-2N^2+O_m(N).
\]
The note should specify such conventions rather than reuse the periodic notation without explanation.

## 3. Lemmas 2–3, chain geometry, and Proposition 4 — PROVED

**Lemma 2, lines 28–30.** If all \(m\) cells alongside a long side were empty, they would accommodate another bar. Thus every long side has at least one contact.

**Contact classification, lines 32–37.** The three listed types are exhaustive. A contact between perpendicular bars meets one long side and one end; parallel bars meet either along their long sides or end to end. Therefore every non-end-to-end contact belongs to exactly one component count \(c(K)\), while end-to-end contacts contribute to \(\varepsilon\).

**Lemma 3, lines 38–39.** Write
\[
e(K)=\text{number of edges},\qquad
a(K)=\text{number of incident end contacts}.
\]
Then
\[
c(K)=\sum_{e\in E(K)}w_e+a(K)
\ge e(K)\ge v(K)-1.
\]
Equality requires and is implied by
\[
e(K)=v(K)-1,\qquad w_e=1\ \text{for every edge},\qquad a(K)=0.
\]
The connected graph is then a tree.

For \(v(K)=1\), Lemma 2 supplies an end contact, so \(c(K)\ge1=v(K)\). Thus equality \(c(K)=v(K)-1\) necessarily has \(v(K)\ge2\), exactly as stated.

**Finite-chain description, line 40.** A long side can face at most two disjoint parallel bars: a length-\(m\) interval cannot intersect three disjoint length-\(m\) intervals in the adjacent row or column. Hence the graph has maximum degree two. A tree component with at least two vertices is therefore a path.

For a horizontal path, all its sides lie along one fixed interface between two adjacent rows. A weight-one overlap forces the two starting coordinates to differ by \(m-1\). Traversing the path alternates rows; reversing horizontal direction would return to the preceding bar. Thus the bars form the claimed staggered finite chain. The vertical case is identical.

In the periodic quotient, a winding component must retain its cycle or edge multiplicity. It is not a bad tree.

**Proposition 4, lines 42–43.** Since
\[
\sum_Kv(K)=2n,\qquad c=\sum_Kc(K)+\varepsilon,
\]
we obtain
\[
\boxed{T=M\sum_K(c(K)-v(K))+M\varepsilon+\delta.}
\]
All quantities are integers. Lemma 3 therefore implies that every nonbad component has \(c(K)-v(K)\ge0\), while every bad chain has \(c(K)-v(K)=-1\).

Writing
\[
E=\sum_{K\text{ nonbad}}(c(K)-v(K))\ge0,
\]
the exact decomposition is
\[
\boxed{T=-M\beta+ME+M\varepsilon+\delta.}
\]
This proves both the inequality and the assertion that the only negative component contributions are \(-M\) from bad chains.

## 4. Corollary 5 and the subsequent remark — PROVED

**References:** lines 46–49.

Each bad chain contains at least two long-side vertices, and all components together contain \(2n\). Hence \(\beta\le n\), giving
\[
T\ge-Mn.
\]
Combining this with Proposition 1,
\[
(m^2+1)n-2A\ge-(m-1)n,
\]
so
\[
m(m+1)n\ge2A,\qquad
\boxed{d\ge\frac{2}{m+1}.}
\]

This proves the periodic statement of Corollary 5.

The same bound holds without periodicity. Inside an \(N\times N\) box, the long sides of wholly contained bars require \(2n_N-O_m(N)\) contact incidences, and each contact supplies at most two. Thus
\[
c_N\ge n_N-O_m(N).
\]
Together with \(\delta_N\ge0\) and the boundary identity above, this gives
\[
m(m+1)n_N\ge2N^2-O_m(N).
\]
The lower density is therefore at least \(2/(m+1)\).

The algebra in line 49 is also correct. If
\[
ME+M\varepsilon+\delta\ge\frac M2\beta,
\]
then \(T\ge-(M/2)n\), implying
\[
d\ge\frac{4m}{2m^2+m+1}.
\]
Replacing the right-hand side by \(M\beta\) is exactly equivalent to \(T\ge0\).

The attributions agree with Goddard’s original paper: Theorem 4 gives \(2/(m+1)\), the following paragraph states the improved bound, and Conjecture 1 gives \(2m/(m^2+1)\). [Goddard, *Mistilings with Dominoes*, pp. 3–4](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf).

## 5. Section 6: conjecture, cost minimum, and outstanding gaps

**Separation of status — CORRECT.** Lines 3 and 60 explicitly label this section conjectural, and lines 65–68 identify unproved steps. Nothing here establishes \(T\ge0\) for all \(m\ge4\).

### The abstract cost minimum — PROVED for every \(M\ge2\)

For the open chain used by `contact2.py`, define
\[
F_M(t_1,\ldots,t_M)
=\sum_{i=1}^M(M-t_i)
+M\sum_{i=1}^{M-1}\max(0,M-1-|t_i-t_{i+1}|),
\]
where \(1\le t_i\le M\). Then
\[
\boxed{\min F_M=\left\lfloor\frac M2\right\rfloor(M-1)}
\]
for every \(M\ge2\), not merely the tested range.

Put \(q=M-1\), \(x_i=M-t_i\), and
\[
p_i=q-|x_i-x_{i+1}|\ge0.
\]
Then
\[
F_M=\sum_i x_i+M\sum_i p_i.
\]
For every adjacent pair,
\[
x_i+x_{i+1}+Mp_i
\ge |x_i-x_{i+1}|+Mp_i
=q+(M-1)p_i\ge q.
\]
Sum this inequality over the disjoint pairs
\((1,2),(3,4),\ldots\). All omitted terms of \(F_M\) are nonnegative, so
\[
F_M\ge\left\lfloor\frac M2\right\rfloor q.
\]
Equality is attained by
\[
(t_1,t_2,\ldots)=(M,1,M,1,\ldots).
\]

The adjacent-pair sum must explicitly end at \(M-1\); adding a cyclic closing term changes the problem.

### The geometric charging argument — GAP, explicitly acknowledged

The three points in lines 66–68 identify the correct principal obligations:

1. **Geometry:** assign a model region, or an adequately costly alternative, to every bad chain.
2. **Accounting:** prove its proposed cost is bounded above by actual positive contributions in \(ME+M\varepsilon+\delta\).
3. **Multiplicity:** prove simultaneous assignments do not spend any positive contribution beyond its available amount.

A terminal side of a bad chain does force \(M\) consecutive adjacent empty cells: its sole contact is a one-cell overlap at an endpoint. The deeper region and blocking arrangement in line 62 do not follow from that observation.

For \(M\ge4\), the proved model minimum exceeds \(M\). Thus these three obligations would suffice for the proposed \(m\ge5\) argument.

For **\(m=4\)**, however, \(M=3\) and
\[
\min F_3=2<3.
\]
Even proving all three obligations would not suffice if a bad chain receives only this model cost. One must additionally exclude the minimizing geometry, obtain another unit of compensation, or use a different charging argument. Line 64 already recognizes the deficit; the list of outstanding proof requirements should make its consequence explicit.

## 6. Computational audit

The computations below used Python **3.9.6**. Both supplied programs exited successfully with all assertions enabled.

### Supplied-program reruns

`contact.py` checked its 240 random packings and four specified examples. Its entire output matched the frozen `contact_out.txt` byte for byte.

`contact2.py` checked 225 sampled configurations for each \(m=3,\ldots,7\), totaling 1,125 per run. Its identity, decomposition, and \(\beta\le n\) assertions passed. Its cost minima for \(M=2,\ldots,12\) also matched the frozen output.

**WRONG — `NOTE_T.md:54`, “656” bad-chain occurrences.** The frozen output reports
\[
268+171+136+78+106=\boxed{759}.
\]
The default rerun totaled 702.

The differing rerun statistics have an identifiable cause: `contact2.py:24` converts a set into a list before shuffling it. String hash randomization affects that initial order, so fixing `random.Random(seed)` alone does not fix the trajectory.

| Run | Bad-chain occurrences for \(m=3,4,5,6,7\) | Total |
|---|---|---:|
| Frozen output | 268, 171, 136, 78, 106 | 759 |
| Default rerun | 253, 159, 110, 86, 94 | 702 |
| `PYTHONHASHSEED=0` | 362, 163, 109, 98, 134 | 866 |
| `PYTHONHASHSEED=1` | 258, 216, 147, 116, 60 | 797 |

Repeating `PYTHONHASHSEED=0` produced byte-identical output in this environment. Sorting the candidate set would remove this particular source of nondeterminism.

These are finite numerical checks, not proofs of the general inequalities.

### Independent checks

A separate checker, importing neither supplied program, verified nonoverlap, maximality, empty runs, cell-edge contacts, long-side components, both identities, Lemma 3’s equality characterization, and \(\beta\le n\) on:

- 600 random maximal packings: 100 for each \(m=3,\ldots,8\);
- all **608** maximal bar packings on the \(4\times4\) torus for \(m=3\);
- the four specified periodic examples.

The examples gave:

| \(m\) | \(A\) | \(n\) | \(c\) | \(T\) | \(\beta\) | \(\delta\) |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 6724 | 1312 | 2132 | −328 | 492 | 656 |
| 4 | 289 | 34 | 68 | 0 | 0 | 0 |
| 5 | 676 | 52 | 104 | 0 | 0 | 0 |
| 6 | 1369 | 74 | 148 | 0 | 0 | 0 |

All four had \(E=\varepsilon=0\). In particular, the \(m=3\) example satisfies
\[
-M\beta+\delta=-2(492)+656=-328,
\]
and the recovered amount is exactly \(656/984=2/3\), confirming line 56.

A separate dynamic program confirmed the abstract cost formula for \(2\le M\le40\); the proof in §5 establishes it without a range restriction.

The window certificates referenced in line 57 were not reaudited here. In particular, this report does not replace the separate \(m=5\) certificate review.

### Small-period limitation of `contact.stat`

**GAP in implementation scope; no counterexample to Proposition 1.**

`contact.py:31` discards same-ID adjacencies along a bar’s axis. This loses genuine contacts to translated copies when a bar spans the entire corresponding torus period.

For example, take \(m=3\) on a \(3\times3\) torus, with each row occupied by one horizontal bar. In the infinite periodic packing,
\[
A=9,\quad n=3,\quad c=12,\quad \delta=0,\quad T=12.
\]
The supplied counter omits three end-to-end contacts and computes \(T=6\), raising
```text
AssertionError((6, 12))
```
Using a \(6\times6\) period for the same infinite packing passes and gives \(T=48\), as required by scaling.

Thus the supplied implementation should either document its period restriction or track internal adjacency using bar-cell positions and translations. All periods used in its reported tests avoid this failure.

## 7. Scope and reproducibility

The literature check was confined to verifying the stated formulas and attribution against Goddard’s original paper. It was completed by **2026-12-24 12:54:15 JST**, read from `TZ=Asia/Tokyo date`. No novelty claim is made.

The independent checker and its results are in `independent_check.py` and `independent_results.json`. Rerun totals and the small-period demonstration are reproducible with `audit_aux.py`.

**Independence limitation:** I read the note’s justifications before writing out the reconstructed proofs above. The textual review therefore did not satisfy the derive-before-reading protocol. The separate numerical checker imports neither supplied implementation.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE_T.md`, not included), written before the text of [AMR-2026-037](../papers/goddard-bar-packings/paper.md). Section 3 of the paper was written from it: Lemma 3, Proposition 4 and Corollary 5 of the note are Lemma 2, Proposition 3 and Corollary 4 there. The conjecture in Section 6 of the note and its cost model are not in the paper. The number that the report corrects is not in the paper either. The programs `contact.py` and `contact2.py` are not included; `check_contacts.py` in the folder of the paper was written for the paper. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `8ce6e795bd06d6a4175e920a6be226196f374eb362da05bef70f4d03d124093c`.
