# REQ-508: Independent verification of the all-\(m\) bar-packing bound

**Verdict: PROVED, as a computer-assisted theorem.**

For every integer \(m\ge5\), the minimum density of a periodic maximal packing of the square grid by horizontal and vertical \(1\times m\) bars is
\[
\boxed{\frac{2m}{m^2+1}}.
\]
The lower bound also holds for arbitrary, possibly nonperiodic, maximal plane packings, with the uniform boundary error claimed in the note.

The independent checker reproduced all **258,437** induction comparisons at \(m=11\), with minimum difference \(0\). The reduction of every larger-\(m\) comparison to this finite check is valid. Transpose cancellation and the factor \(6T\) are also correct.

There is one **nonblocking implementation GAP**: the supplied checker can print “failed” and nevertheless exit with status \(0\). No earlier external settlement was located, but bibliographic priority remains unresolved.

All note references below are to the frozen `NOTE_ALL.md`.

| Claim | Verdict |
|---|---|
| Uniform plane theorem, line 5 | **PROVED** |
| Periodic upper construction, line 10 | **PROVED** |
| Actual packings obey the strip rules, lines 13–23 | **PROVED** |
| Interpretation of the certificate, lines 31–35 | **CORRECT** |
| Finite base cases, line 40 | **CORRECT — independently verified with exact integers** |
| Gap contraction preserves states and classes, lines 42–46 | **PROVED**, with the fixed-clock cases detailed below |
| Every comparison has an \(M=10\) representative, line 48 | **PROVED** |
| The 258,437 comparisons, line 49 | **CORRECT — independently reproduced** |
| Potential telescoping and transpose cancellation, lines 53–54 | **PROVED** |
| Combined strip cost equals \(6T\), line 55 | **PROVED** |
| Counting identity and boundary passage, lines 56–58 | **PROVED**, with explicit counting conventions below |
| Absence of an earlier external settlement | **GAP in bibliographic knowledge; no settlement located** |

## 1. Independent state model

Put \(M=m-1\). Maximality is equivalent to the absence of \(m\) consecutive empty cells in either coordinate direction. Thus every empty run has length at most \(M\).

The following is the complete list of row states \((p,c,x)\) used by my checker:

| Previous symbol \(p\) | Current symbol \(c\) | Clock \(x\) |
|---|---|---|
| `.` | `.` | \(0,\ldots,M-2\) |
| one of `>^|v` | `.` | \(M-1\) |
| one of `.>^|v` | `<` | \(M\) |
| `<` | `=` | \(M-1\) |
| `=` | `=` | \(1,\ldots,M-2\) |
| `=` | `>` | \(0\) |
| one of `.>^|v` | one of `^|v` | no clock |

The two variable-clock cases are precisely the note’s “free” clocks.

A three-cell column is accepted when
\[
(a\in\{\mathtt{\char94},\mathtt{|}\})
\iff
(b\in\{\mathtt{|},\mathtt v\})
\]
for each vertically adjacent pair \(a,b\), and the column is not `^|v`. The previous, current, and next columns must all satisfy this condition.

These tests form a local relaxation. Some accepted states or edges may fail to extend to a plane packing; that causes no problem. What is needed, and what holds, is that **every actual packing supplies accepted states and edges**.

Indeed:

- Horizontal bar positions determine the prescribed clocks and continuations.
- Empty-run lengths determine the empty clocks and their decrements.
- A vertical bar must continue consistently between adjacent rows.
- The pattern `^|v` would be a vertical bar of length three, which is impossible here.

Consequently lines 13–23 include every strip arising from an actual maximal packing.

The cost in lines 26–28 is also correctly recognizable from this information. Two horizontally adjacent occupied cells belong to the same bar exactly when the first is `<` or `=` and the second is its enforced continuation. Otherwise they belong to distinct bars.

## 2. Certificate and finite verification

The checked certificate has SHA-256
```text
07cd431d2a687a184e78901ce06c900872b738d0a2e2f9875be7266adc5f5a21
```

Its contents are:

| Quantity | Count |
|---|---:|
| Scale \(D\) | 20,000 |
| Stored \(P\) records | 5,324 |
| \(P\) patterns after symmetry expansion | 41,216 |
| Stored \(S\) records | 3,267 |

My loader independently applied coordinate reflections, endpoint-symbol reversals, and the transpose substitution
\[
\mathtt{<}\leftrightarrow\mathtt{\char94},\qquad
\mathtt{=}\leftrightarrow\mathtt{|},\qquad
\mathtt{>}\leftrightarrow\mathtt v.
\]
It checked that overlapping symmetry assignments agree. In particular,
\[
\phi(\operatorname{TR}q)=-\phi(q).
\]
The unlisted patterns have value zero consistently with these symmetries.

The \(S\)-key includes the clipped clock differences for **all** pairs of clock-bearing rows, including fixed clocks. Only free clocks enter the variable part of \(\Phi\). No required \(S\)-key was missing in any enumerated case.

**NUMERICAL — exhaustive enumeration with exact integer arithmetic:**

| \(m\) | States | Edges | Zero-slack edges |
|---:|---:|---:|---:|
| 5 | 3,351 | 42,591 | 485 |
| 6 | 4,681 | 55,544 | 598 |
| 7 | 6,379 | 71,725 | 772 |
| 8 | 8,493 | 91,536 | 985 |
| 9 | 11,071 | 115,379 | 1,241 |
| 10 | 14,161 | 143,656 | 1,544 |
| 11 | 17,811 | 176,769 | 1,898 |
| 12 | 22,069 | 215,120 | 2,307 |
| 13 | 26,983 | 259,111 | 2,775 |
| 14 | 32,601 | 309,144 | 3,306 |
| 16 | 46,141 | 428,944 | 4,573 |

The minimum slack was **zero**, and there were **no negative edges**, in every row.

The cases \(m=5,\ldots,10\), together with the following induction argument and finite comparison check, establish Proposition A for every \(m\ge5\). The larger direct enumerations are additional checks.

## 3. Gap contraction and the universal induction

**References: lines 42–49. Verdict: PROVED.**

### A single contraction

For a source state, arrange its free clock values together with
\[
0,\qquad L=M-1.
\]
There are at most five distinct points and therefore at most four gaps. For \(M\ge10\),
\[
L\ge9>4\cdot2.
\]
Hence some consecutive points \(a<b\) satisfy \(b-a\ge3\).

Replace
\[
M\longmapsto M-1,\qquad
x\longmapsto x-\mathbf1_{\{x\ge b\}}
\]
for every clock-bearing source row.

All fixed clocks transform correctly:
\[
0\mapsto0,\qquad M-1\mapsto M-2,\qquad M\mapsto M-1.
\]

Free-clock ranges remain valid. A free clock above the cut is at least \(3\); a free clock below it is at most \(M-4\). The transition distinctions \(x=0\), \(x=1\), and \(x\ge2\) are therefore preserved.

Source clock classes are unchanged. Differences within one side are unchanged, while a difference crossing the cut changes in magnitude from at least \(3\) to at least \(2\).

It remains to check the **target** classes; this deserves the additional detail abbreviated in line 45.

Every target clock is either:

1. a continuing source clock \(x-1\); or
2. a newly started clock \(L=M-1\) or \(M\).

For two continuing clocks, subtraction of \(1\) from both reduces their comparison to the source comparison. For two newly started clocks, their difference is \(0\) or \(\pm1\), unchanged under contraction.

For a continuing **source-free** clock, \(x\le M-2\), so
\[
x-1\le M-3.
\]
Its difference from a new clock is at least \(2\), and remains at least \(2\) after contraction.

Finally, continuing fixed clocks produce target values \(M-1\) or \(M-2\). Their differences from new clocks can be \(0,1,\) or \(2\); these differences remain exactly unchanged. This includes clocks that become free in the target state after being fixed in the source.

Thus the source and target types and classes are preserved, and the prescribed target symbols remain legal. The contracted edge exists at parameter \(M-1\).

### Why the comparison depends only on finite data

Fix the source and target types and classes. Target clocks are affine functions of source clocks and \(M\). Therefore the edge slack has the form
\[
f_M(e)=A M+B+\sum_r C_r x_r
\]
with fixed integer coefficients, after substituting fixed source clocks.

For a contraction,
\[
f_M(e)-f_{M-1}(e')
=A+\sum_r C_r\varepsilon_r,
\]
where \(\varepsilon_r\) records which source free clocks lie above the cut.

Thus the comparison depends only on types, classes, target symbols, and the selected clock mask. It does not depend on the magnitudes of the remaining gaps.

### Every comparison occurs at \(M=10\)

Let the distinct ordered points be
\[
0=t_0<t_1<\cdots<t_k=L,\qquad k\le4,
\]
and let \(d_i=t_i-t_{i-1}\). Suppose \(d_j\ge3\) is the selected gap.

For \(i\ne j\), set
\[
d_i^*=\min(d_i,2).
\]
Set
\[
d_j^*=9-\sum_{i\ne j}d_i^*.
\]
There are at most three other gaps, so
\[
d_j^*\ge9-6=3.
\]

These new gaps have total \(9\), giving an \(M=10\) representative. Map free clocks to the corresponding new points, and map the fixed values \(L,M\) to \(9,10\).

This preserves:

- the order and equality of clock values;
- differences of magnitude \(1\), and the distinction between magnitude \(1\) and magnitude at least \(2\);
- whether a relevant clock is \(0\), \(1\), or at least \(2\);
- the selected upper-side mask.

Consequently it preserves source classes and transition symbols. Target classes are preserved by the same continuing/new-clock analysis above. In particular, comparisons involving the fixed upper values \(L,M\) remain valid because those values retain their prescribed separation of one.

The representative therefore has the same contraction difference.

**NUMERICAL — independently verified:** at \(M=10\), all **258,437** edge-and-gap comparisons have nonnegative difference, with minimum \(0\). Every edge has an eligible gap.

Hence every larger-\(M\) edge contracts to an edge with no larger slack. Induction from \(M=9\) proves
\[
\boxed{f_M(e)\ge0\quad\text{for every }M\ge4.}
\]

As an additional finite check, I compared contraction data at \(M=11,12,13,15\) against the \(M=10\) data. No new comparison signature appeared, and no contraction difference was negative. This supports, but does not replace, the preceding general argument.

## 4. Transpose cancellation and \(6T\)

**References: lines 52–58. Verdict: PROVED.**

First work on a sufficiently large rectangular torus. Let

- \(h,v\) count horizontal and vertical bars;
- \(n=h+v\);
- \(c_1,c_2\) count horizontal and vertical occupied-cell adjacencies between distinct bars;
- \(\delta_1,\delta_2\) sum \(M-\ell\) over horizontal and vertical empty runs of length \(\ell\).

Contacts are counted per cell edge, with multiplicity.

### Cost accounting

Summing the one-row costs over every horizontal step gives
\[
C(P)=2M c_1+2\delta_1-2M h-2M v.
\]

The terms have the following exact meanings:

- Each horizontal interbar contact contributes \(2M\).
- Each horizontal empty run contributes its deficiency twice when it closes.
- Each horizontal bar contributes \(-2M\) at its left endpoint.
- Each vertical bar contributes \(-M\) at each of its two endpoints.

Thus
\[
C(P)=2M c_1+2\delta_1-2Mn.
\]
For the transposed packing,
\[
C(P^\tau)=2M c_2+2\delta_2-2Mn.
\]

Each row appears in exactly three three-row strips. Therefore the combined strip cost is
\[
\begin{aligned}
3\bigl(C(P)+C(P^\tau)\bigr)
&=6\bigl(M(c_1+c_2)+\delta_1+\delta_2-2Mn\bigr)\\
&=\boxed{6T}.
\end{aligned}
\]

This establishes the coefficient in line 55.

### Cancellation of the two potentials

The \(\Phi\)-terms telescope around each strip.

For the \(\phi\)-terms, center each \(3\times3\) pattern at a cell \(z\). The pattern of \(P^\tau\) centered at \(\tau z\) is exactly the labelled transpose of the pattern of \(P\) centered at \(z\). Hence
\[
\phi(Q_P(z))+\phi(Q_{P^\tau}(\tau z))=0.
\]
No symmetry of the packing, and no equality between \(h\) and \(v\), is required.

Consequently,
\[
\boxed{\sum_P f+\sum_{P^\tau}f=6D\,T}
\]
on the torus.

### Counting identity

Let \(A\) be its area, \(U=A-mn\) its number of empty cells, and \(\rho\) its total number of horizontal and vertical empty runs.

Counting empty cells in their two runs gives
\[
2U=M\rho-(\delta_1+\delta_2).
\]

There are \(2mn\) positive-coordinate incidences starting at occupied cells. Of these, \(Mn\) are internal bar edges and \(c_1+c_2\) are interbar contacts. The remainder start empty runs. Thus
\[
\rho=2mn-Mn-(c_1+c_2)
=(m+1)n-(c_1+c_2).
\]
Substitution yields
\[
\boxed{T=(m^2+1)n-2A}.
\]

Since all edge slacks are nonnegative,
\[
0\le6D\,T,
\]
and the periodic lower bound follows.

### Uniform boundary estimate in the plane

For an \(N\times N\) box, take \(n_N\) to count wholly contained bars, \(c_1,c_2\) to count contacts whose two cells lie inside, and \(\delta_1,\delta_2\) to use empty runs clipped to the box.

For fixed \(m\):

- Boundary-crossing bars number \(O_m(N)\).
- Only \(O(N)\) runs are clipped, and each deficiency is bounded by \(M\).
- Boundary contact incidences number \(O(N)\).
- Each strip has only two uncancelled \(\Phi\)-values; \(\Phi\) is bounded on the finite state set.
- Summing strips changes the multiplicity of rows near the top and bottom by only \(O(N)\) bounded local terms.

The same counting therefore gives
\[
T_N=(m^2+1)n_N-2N^2+O_m(N).
\]

Transpose cancellation can be made exact even here by summing patterns whose **centers** lie in the box and using the transposed box for \(P^\tau\); boundary patterns may extend outside the box. Alternatively, restricting whole patterns to the box incurs only another \(O_m(N)\) term.

Thus
\[
0\le6D\bigl((m^2+1)n_N-2N^2\bigr)+O_m(N),
\]
so
\[
n_N\ge\frac{2N^2}{m^2+1}-O_m(N).
\]
The wholly contained bars cover \(mn_N\) cells, proving
\[
\boxed{
X_N\ge\frac{2m}{m^2+1}N^2-C_mN
}
\]
uniformly over the packing and the box location.

## 5. Upper construction for every \(m\)

**Reference: line 10. Verdict: PROVED.**

Let \(q=m^2+1\), and assign residue
\[
s(r,c)=c+mr\pmod q.
\]

Start a horizontal bar at every cell of residue \(0\), and a downward vertical bar at every cell of residue \(m\). Their occupied residues are respectively
\[
H=\{0,1,\ldots,m-1\},\qquad
V=\{m,2m,\ldots,m^2\}.
\]

These sets are disjoint. Within each orientation, the residue of a covered cell determines its position in its bar, so distinct bars do not overlap.

Along a row, residues advance by one. The occupied residues \(H\cup V\) leave at most \(m-1\) consecutive empty residues.

Along a column, residues advance by \(m\). Multiplication by \(-m\) turns this increment into one because
\[
-m^2\equiv1\pmod q.
\]
Moreover,
\[
-m(H\cup V)=(H\cup V)+1\pmod q.
\]
Thus the column occupancy sequence also has no empty run of length \(m\). The packing is maximal.

On a \(q\times q\) period there are \(q\) bars of each orientation. Its density is
\[
\frac{2qm}{q^2}=\boxed{\frac{2m}{m^2+1}}.
\]

## 6. Computational audit and implementation issue

The independent programs use Python **3.9.6**, standard-library operations, and exact integers. They import neither supplied checker.

The files retained in the working folder are:

| File | Purpose |
|---|---|
| `independent_check.py` | Certificate parsing, state enumeration, edge inequalities, and gap comparisons |
| `packing_audit.py` | Checks from explicit geometric bars and their transposes |
| `control_audit.py` | Perturbation controls |
| `final_verification.jsonl` | Final base-case and induction results |
| `extended_results.jsonl` | Larger direct enumerations and comparison checks |
| `packing_results.jsonl` | Actual-packing results |
| `independent_controls.json` | Independent perturbation results |

The actual-packing audit checked **72** toroidal configurations:

- 16 standard upper constructions, \(m=5,\ldots,20\);
- 40 random or locally improved maximal packings, \(m=5,\ldots,12\);
- 16 fully covered horizontal or vertical configurations, \(m=5,\ldots,12\).

For each, it independently checked nonoverlap, maximality against every candidate bar placement, the strip rules, contact and deficiency counts, potential cancellation, and
\[
\sum f=6D\,T=6D\bigl((m^2+1)n-2A\bigr).
\]
All checks passed. The standard constructions had \(T=0\), and every sampled edge in those constructions had slack zero.

Both supplied programs also completed successfully. `check_all_m.py` reproduced its frozen output byte for byte. The direct counts and all four supplied perturbation-control counts agreed with the frozen output. Random-packing statistics differed because `test_all_m.py:22` constructs a list from a set before shuffling; the asserted identities still passed.

My independent controls additionally found:

- Decreasing one \(S\)-constant by one creates a negative edge.
- Changing that record by \(c_0\mapsto c_0+5\), \(c_M\mapsto c_M-1\) leaves all \(m=6\) values unchanged but creates a negative induction comparison.

This demonstrates why checking a single parameter cannot replace checking the contraction inequalities.

**GAP — failure exit status, `check_all_m.py:102`.** The line
```python
if __name__=='__main__': main(sys.argv[1])
```
discards the Boolean returned by `main`.

I confirmed this with the altered certificate `mutated_constant.txt`: the supplied checker reported negative edges and printed “failed”, but exited with status **0**. A suitable repair is:
```python
if __name__ == '__main__':
    raise SystemExit(0 if main(sys.argv[1]) else 1)
```
This does not affect the validity of the original certificate.

**Environment limitation:** `nice` reported that changing process priority was not permitted. The launched Python computations nevertheless ran to completion.

## 7. Literature and priority

**Bibliographic verdict: no earlier external settlement of any \(m\ge5\), or of general \(m\), was located in this bounded search. Priority is not established.**

The sources inspected support the following conclusions:

- Goddard’s 1995 paper states Conjecture 1 as \(2m/(m^2+1)\) for \(m\ge3\). Its §4 states the lower bounds \(2/(m+1)\) and \(4m/(2m^2+m+1)\); it does not prove the conjectured equality. [Goddard, *Mistilings with Dominoes*](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf).
- Walzer–Axenovich–Ueckerdt’s 2014 paper gives general polyomino-packing results. Its single-polyomino theorems use translations without rotations, so those theorems do not establish the two-orientation bar result here. The inspected main statements do not settle it. [Authors’ manuscript](https://iag.math.kit.edu/downloads/discrete-math/MA-papers/a-walzer-ueckerdt-clumsy-domino.pdf), [published article](https://www.sciencedirect.com/science/article/pii/S0925772113001041).
- Miller–O’Connor–Shank’s 2024 article, p. 54, still describes Goddard’s conjecture as unresolved, explicitly mentioning \(m=3\). Its straight-bar packing-number theorem concerns an \(m\times m\) finite board, rather than the infinite-plane density problem. I also inspected the corresponding arXiv version. [Published article](https://journals.calstate.edu/pump/article/download/3638/3429/11750), [arXiv:2203.06675](https://arxiv.org/abs/2203.06675).

Searches used combinations of “Goddard”, “mistiling”, “clumsy packing”, “bars”, “1 by m”, and the proposed density formula, including searches restricted to arXiv and OEIS. They found no relevant later settlement.

I also performed scoped GitHub issue searches in `the-omega-institute/trureturing`, scoped pull-request searches in `lefttosolve2/open-math-agents`, and a keyword search of the local `upstream/main` snapshot. The queries included `mistiling`, `clumsy`, `Goddard domino`, `Goddard packing`, and `bar packing`. No settlement of this problem was located.

The principal unresolved bibliographic limitation is Walzer’s 2012 bachelor’s thesis, *Clumsy packings in the grid*: I located references to it but did not obtain its full text. Web-index searches and scoped repository searches are not exhaustive literature searches.

The search and final verification were completed by **2026-12-24 13:44:55 JST**, read from `TZ=Asia/Tokyo date`.

## 8. Scope and independence

The implementation protocol was respected: `independent_check.py` was written and run before I opened either supplied Python program. The handwritten arguments above were reconstructed after reading `NOTE_ALL.md`, including its proposed induction, so the textual proof review was **not blind**.

No unresolved mathematical gap remains in the all-\(m\) argument. The conclusion that Goddard’s Conjecture 1 fails **only at \(m=3\)** within its stated domain \(m\ge3\) follows by combining this result with the previously verified values
\[
d_3=\frac{24}{41}<\frac35,\qquad d_4=\frac8{17}.
\]
Those earlier certificates were not reaudited in this request.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE_ALL.md`, not included), written before the text of [AMR-2026-037](../papers/goddard-bar-packings/paper.md). The strips and the certificate are in Sections 4 and 5 of the paper, the passage to the plane is in Section 6, and the periodic packings are in Section 2. The certificate that was checked is [`certificate_all_m.txt`](../papers/goddard-bar-packings/data/certificate_all_m.txt), with the hash given in the report. The programs `check_all_m.py` and `test_all_m.py` in the folder of the paper were rewritten after the report; `check_all_m.py` now ends with exit status 1 if a check fails. The error term with a constant that does not depend on m was added later and is a subject of ANS-510. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `68eac5b477f32ed669b6ffebd9ae9b576e4b5041ad216e038e63d8c2688cf879`.
