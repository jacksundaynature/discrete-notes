# REQ-403: Verification of the tromino counterexample

**Verdict: the supplied packing is a valid counterexample to Goddard’s Conjecture 1.** Its density is
\[
\frac{432}{729}=\frac{16}{27}
=\frac35-\frac1{135}.
\]

The independently certified minimum densities for packings invariant under the **pure vertical translation** \((0,h)\) are
\[
\boxed{
\rho_1=1,\qquad
\rho_h=\frac35\quad(2\le h\le8),\qquad
\rho_9=\frac{16}{27}.
}
\]
Thus the report in request lines 11–12 needs one correction: “\(3/5\) is optimal for \(h\le8\)” is false at \(h=1\). The lower-bound statement remains true there.

| Claim and reference | Verdict |
|---|---|
| Supplied picture is a packing of density \(16/27\), request lines 4–6 | **CORRECT** |
| Supplied packing is maximal, request line 6 | **CORRECT** |
| It contradicts Goddard’s Conjecture 1, request lines 3–9 | **CORRECT** |
| \(3/5\) is optimal for every \(1\le h\le8\), request line 11 | **WRONG at \(h=1\)**; repair as displayed above |
| The \(3/5\) bound fails at \(h=9\), request line 12 | **CORRECT** |

## PROVED: a compact construction and hand-checkable verification

Use coordinates \((x,y)\), with \(x\) the column and \(y\) the row. Let \(s\) be the following cyclic word, indexed from \(0\) to \(80\):
```text
HHH..V..V..V..HHH..VVHHH..HHH..V.VV..HHH.VV.V..HHH..HHHVV..HHH..V..V..V..HHHVVVVV
```
Define
\[
C(x,y)=s_{\,x+36y\pmod{81}}.
\]
This formula reproduces all nine supplied rows.

Its translation lattice is
\[
L=\{(a,b)\in\mathbb Z^2:a+36b\equiv0\pmod{81}\}.
\]
Two equivalent bases are
\[
L=\langle(81,0),(-36,1)\rangle
 =\langle(9,2),(0,9)\rangle.
\]
Consequently, a fundamental domain has **81 cells**. The \(9\times81\) rectangle contains nine fundamental domains.

The one-row description uses a **skew** translation; it does not give pure vertical period \(1\).

### Bars and disjointness

For each
\[
A=\{0,14,21,26,37,47,52,59,73\},
\]
place a horizontal bar at
\[
\{(a,0),(a+1,0),(a+2,0)\},
\]
and take all its translates by \(L\).

For each
\[
B=\{5,8,20,42,64,76,79\},
\]
place a vertical bar at
\[
\{(b,0),(b,1),(b,2)\},
\]
and take all its translates by \(L\).

Modulo \(L\), the horizontal bars occupy the residue triples
\[
\{a,a+1,a+2\}\pmod{81}.
\]
The seven vertical triples are
\[
\begin{array}{c|ccc}
b&\multicolumn{3}{c}{\text{occupied residues}}\\ \hline
5&5&41&77\\
8&8&44&80\\
20&20&56&11\\
42&42&78&33\\
64&64&19&55\\
76&76&31&67\\
79&79&34&70
\end{array}
\]
These sixteen triples are pairwise disjoint and occupy exactly the `H` and `V` positions of \(s\). Their lattice translates therefore form disjoint bars in the plane.

There are nine horizontal and seven vertical bar orbits, hence
\[
\operatorname{density}
=\frac{3(9+7)}{81}
=\frac{16}{27}.
\]

### Maximality

A packing by straight trominoes is maximal precisely when no three consecutive cells in either coordinate direction are empty.

Horizontally, every row is a cyclic shift of \(s\), whose empty runs have length at most two.

Vertically, the residue increases by \(36\) at each step. Since
\[
\gcd(36,81)=9,
\]
there are nine cycles to inspect. Their words, starting at residues \(r=0,\ldots,8\), are:

| \(r\) | \(s_{r+36j}\), \(j=0,\ldots,8\), cyclically |
|---:|:---|
| 0 | `H..H..H..` |
| 1 | `HHHHVVV..` |
| 2 | `HHH..VVVH` |
| 3 | `.HH..H..H` |
| 4 | `..VVVH..H` |
| 5 | `VVV..HHH.` |
| 6 | `.VVV..HH.` |
| 7 | `..VVV.HHH` |
| 8 | `VVV..H..H` |

None contains three consecutive dots, including across its cyclic boundary. Thus no horizontal or vertical tromino can be added.

This proves maximality independently of the computational checker.

### Primitive periods and size

The cyclic word has least period \(81\). Every proper divisor of \(81\) divides \(27\), while
\[
s_2=\texttt{H},\qquad s_{29}=\texttt{.},
\]
rules out period \(27\). Hence \(L\) is the full translation lattice of the labelled pattern. Its least pure horizontal and vertical periods are \(81\) and \(9\).

There is also an arithmetic size observation: any lattice-periodic packing of density exactly \(16/27\), with \(k\) bar orbits and fundamental area \(n\), satisfies
\[
\frac{3k}{n}=\frac{16}{27},
\qquad 81k=16n.
\]
Therefore \(81\mid n\). The supplied packing has the smallest possible fundamental area **among packings of this exact density**. This does not exclude a smaller counterexample of another density.

## Source verification

Goddard’s definition is an arrangement of nonoverlapping pieces to which no further piece can be added. Section 4 permits both horizontal and vertical bars. Conjecture 1 proposes the minimum covered fraction \(2m/(m^2+1)\), explicitly \(3/5\) for \(m=3\).

The manuscript uses growing square windows and boundary terms in its density arguments, without specifying a convention for packings whose density does not converge. That ambiguity is irrelevant here: periodicity gives
\[
|\{\text{covered cells in an }N\times N\text{ square}\}|
=\frac{16}{27}N^2+O(N).
\]
Thus the ordinary limit, liminf and limsup agree, and this packing contradicts the conjecture. [Goddard, author’s manuscript, pp. 1, 3–4](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf)

Immediately before the conjecture, Goddard states the stronger lower bound \(4m/(2m^2+m+1)\), giving \(6/11\) for \(m=3\), without supplying its detailed proof. This review does not independently re-prove that bound. Combining the published bound with this construction gives
\[
\frac6{11}\le \rho\le\frac{16}{27}.
\]
[Same manuscript, pp. 3–4](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf#page=4)

## COMPUTED: independent picture checks

The input file’s SHA-256 is
```text
c31f97ded0f63ce5fc3466f6ddce749bbacb07ecc07575eb53d091171efdd8bd
```

The independent checker recovered cyclic horizontal and vertical runs, split them into bars, checked exact cell coverage and disjointness, and tested every possible empty triple across both periodic boundaries.

| Quantity | Result |
|---|---:|
| Dimensions | \(9\times81\) |
| Horizontal cells | 243 |
| Vertical cells | 189 |
| Empty cells | 297 |
| Horizontal bars | 81 |
| Vertical bars | 63 |
| Covered cells | 432 |
| Empty horizontal triples | 0 |
| Empty vertical triples | 0 |

For negative controls, each of the 729 cells was changed separately to each of the other two symbols in `H`, `V`, `.`. **All 1,458 altered pictures were rejected.**

## PROVED reduction and COMPUTED certificates: bounded vertical periods

### Transfer graph

For trominoes, a state records one of five values in each row:

- \(0\): the preceding cell was occupied, with no horizontal continuation remaining;
- \(1,2\): that many cells remain in a horizontal bar;
- \(3,4\): the preceding empty suffix has length one or two.

A transition introduces one column. It must:

1. continue existing horizontal bars;
2. fill the remaining positions with new horizontal starts, vertical bars or empty cells;
3. forbid a horizontal empty suffix of length three;
4. forbid three cyclically consecutive empty cells in the new column;
5. partition the cells assigned to vertical bars into disjoint vertical triples.

In particular, an entirely vertical column is allowed only when \(3\mid h\). Cyclic row rotations are identified to reduce the graph.

Every packing invariant under \((0,h)\) yields a bi-infinite walk in this graph. Conversely, transitions can be lifted consistently to columns of a packing. This accounts for wraparound vertical bars and the row-rotation quotient.

Let \(c(u,v)\) be the number of occupied cells introduced by an edge. For a proposed bound \(p/q\), an integer potential \(\Phi\) satisfying
\[
q\,c(u,v)-ph+\Phi(u)-\Phi(v)\ge0                 \tag{1}
\]
on every edge proves the bound. Summing over \(T\) columns gives
\[
q\sum_{i=1}^{T}c_i-phT
\ge \Phi(u_T)-\Phi(u_0).
\]
The finite potential range contributes only \(O(1/T)\) to density. Therefore the lower bound applies even when the packing has **no horizontal period**.

### Independently checked certificates

`transfer.cpp` generated the graphs and integer potentials.

A separate program, `check_certificate.cpp`, independently enumerated disjoint sets of vertical-bar starts, regenerated the complete edge multisets, and checked every inequality (1) using integer arithmetic. It does not use the generator’s vertical-run divisibility test.

| \(h\) | Certified minimum | States | Edges checked | Minimum potential |
|---:|:---:|---:|---:|---:|
| 1 | \(1\) | 3 | 3 | 0 |
| 2 | \(3/5\) | 12 | 21 | −4 |
| 3 | \(3/5\) | 41 | 116 | −10 |
| 4 | \(3/5\) | 135 | 577 | −8 |
| 5 | \(3/5\) | 501 | 3,080 | −10 |
| 6 | \(3/5\) | 2,021 | 17,840 | −22 |
| 7 | \(3/5\) | 8,145 | 102,425 | −16 |
| 8 | \(3/5\) | 34,155 | 618,052 | −24 |
| 9 | \(16/27\) | 144,865 | 3,757,391 | −153 |

All certificates passed independent regeneration and verification. A deliberately corrupted potential was rejected with a violated-inequality return code.

### Attainment of these bounds

For \(h=1\), an empty cell would make its entire vertical line empty. Maximality therefore forces density \(1\), attained by fully occupied horizontal rows.

For \(2\le h\le8\), use only horizontal bars. In a row of phase \(a\), occupy precisely those cells for which
\[
x+a\pmod5\in\{0,1,2\}.
\]
For even \(h\), alternate phases \(0,2\). For odd \(h\), alternate \(0,2\) through the first \(h-1\) rows and give the last row phase \(4\).

Every three consecutive cyclic rows include phases \(0\) and \(2\), whose empty-position sets are disjoint. Hence there is no empty vertical triple. Horizontal empty runs have length two, and density is \(3/5\).

For \(h=9\), the verified construction above attains \(16/27\). This completes the upper bounds matching every certificate.

Consequently, **nine is the smallest pure vertical period at which a counterexample can occur**.

An additional independently checked certificate gives
\[
\rho_{10}\ge\frac{16}{27},
\]
using 623,319 states and 23,211,333 edges. No sharp value for \(\rho_{10}\) is asserted here.

## COMPUTED: searches for improvements and smaller examples

The search used binary variables for bar placements on finite lattice quotients. Constraints enforced disjointness and intersection of every potential horizontal or vertical bar with the occupied set. Every returned witness would have been checked combinatorially; none was returned.

Three search families were run:

| Search objective | Models | Solver reported infeasible | Time limit reached | Witnesses |
|---|---:|---:|---:|---:|
| Density \(<16/27\), rectangular/skew quotients with heights 9–12 | 48 | 0 | 48 | 0 |
| Density \(<3/5\), fundamental area \(<81\) | 2,084 | 127 | 1,957 | 0 |
| \(m=4\), density \(<8/17\) | 82 | 33 | 49 | 0 |
| **Total** | **2,214** | **160** | **2,054** | **0** |

These are bounded numerical searches. The MILP infeasibility reports were not converted into independently checked exact certificates.

For heights \(9,10,11,12\), the widths were
\[
5,9,10,13,18,27,
\]
with lattices
\[
\langle(w,0),(s,h)\rangle,\qquad
s=0\ \text{or}\ \lfloor w/2\rfloor.
\]
Only \(s=0\) guarantees pure vertical period \(h\); the other cases test skew translations. The independent transfer certificates already exclude improvements below \(16/27\) for pure vertical periods 9 and 10. Periods 11 and 12 remain unresolved.

For area below 81, the search visited all intended Hermite-form representatives
\[
\langle(w,0),(s,h)\rangle,\qquad wh<81,
\]
up to horizontal reflection, after omitting cases excluded by the certified short-period bounds. Specifically, it retained \(w\ge9\) and pure vertical period
\[
\frac{hw}{\gcd(w,s)}>8.
\]
All 2,084 retained representatives were submitted to the solver, but most timed out.

**No smaller counterexample or lower-density construction was found. Their nonexistence has not been established.**

### Brief \(m=4\) investigation

The conjectured density \(8/17\) has the following explicit construction. Set
\[
t=x+4y\pmod{17}.
\]
Use horizontal cells at residues \(0,1,2,3\), vertical cells at residues \(4,8,12,16\), and leave the rest empty. The corresponding row is
```text
HHHHV...V...V...V
```
The two residue sets form disjoint four-cell bars, and there are no four consecutive empty cells in either direction.

The cyclic quotient searches used areas
\[
17,34,51,68,85
\]
and respectively \(8,17,19,19,19\) skew parameters. They found no improvement, subject to the timeouts above.

Separately, the generalized transfer graph produced certificates for the lower bound \(8/17\) at each pure vertical period \(2\le h\le6\). All five passed independent regeneration and checking, covering 162,634 edge inequalities. Sharpness at those individual periods is not claimed.

## Prior-art audit

Searches were conducted on **2026-12-24 JST**. No earlier disproof was found in the sources and indexes searched; priority is **not established**.

- **Later literature.** Miller, O’Connor and Shank explicitly describe the \(m=3\) case as unknown in their 2024 paper, p. 54, §3.1. [Published paper](https://journals.calstate.edu/pump/article/download/3638/3429/#page=4)

- **Workshop problem.** Casey Tompkins re-posed the \(m=3\) problem at the 2023 Emléktábla workshop; the problem appears on PDF page 23. [Problem booklet](https://users.renyi.hu/~emlektab/Eml%C3%A9kt%C3%A1bla14%281%29.pdf#page=23)

- **Walzer–Axenovich–Ueckerdt.** Their 2013 manuscript, subsequently published in 2014, proves that periodic packings approximate the optimum arbitrarily closely. Its templates are translation-only, so the two bar orientations must be included as separate templates. Its density convention is a limsup over centered squares. The inspected material does not settle this fixed-bar case. [Manuscript, pp. 1–2](https://iag.math.kit.edu/downloads/discrete-math/MA-papers/a-walzer-ueckerdt-clumsy-domino.pdf) · [Journal DOI](https://doi.org/10.1016/j.comgeo.2013.08.011)

- **Walzer’s thesis.** Reference [15] identifies *Clumsy packings in the grid*, a 2012 KIT bachelor’s thesis. Exact-title and author/advisor searches did not retrieve its full text. Its contents therefore remain unchecked. [Bibliographic entry, manuscript p. 14](https://iag.math.kit.edu/downloads/discrete-math/MA-papers/a-walzer-ueckerdt-clumsy-domino.pdf#page=14)

- **GitHub.** Searches for `mistiling`, `mistilings`, and `"clumsy packing"` returned no matches in the queried default-branch contents of `trureturing` or in open and closed Left to Solve pull requests. Four pull requests matching `tromino` concerned other problems. [trureturing](https://github.com/the-omega-institute/trureturing) · [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls)

- **DataCite, arXiv and OEIS.** Web-indexed searches found no earlier disproof. The direct DataCite API was unavailable, so this is not an exhaustive catalog check.

Additional web queries included `"Goddard" "mistiling" counterexample`, `"tromino" "16/27"`, `"clumsy packing" "2026"`, and `"clumsy packings" "Goddard" conjecture`.

## Reproducibility and limitations

The working folder contains:

| File | Purpose |
|---|---|
| `verify_pattern.py` | Independent picture checker and all 1,458 mutation controls |
| `pattern_check.json` | Picture checksum, counts and quotient bars |
| `transfer.cpp` | Transfer-graph and integer-potential generator |
| `check_certificate.cpp` | Independent graph regeneration and certificate verification |
| `certificate_h*_m*.pot` | Text integer-potential certificates |
| `certificate_h*_m*.graph` | Graphs compared against independent regeneration |
| `search_milp.py` | Bounded lattice searches |
| `search_results.json`, `search_log.txt` | Parameters, statuses and search log |
| `audit_manifest.json` | Artifact hashes and certificate metadata |

Only the designated picture was read under the restricted research directory. No outward writes were made.

The environment refused the requested `nice -n 15` priority changes; the wrapper nevertheless executed the commands. No alternative priority-changing mechanism was attempted, and no further large graph expansion was launched. Full transfer graphs for periods 11 and 12 were not computed.

**Established:** the counterexample, its hand-checkable proof, and the corrected exact minima for pure vertical periods \(1\) through \(9\). **Unresolved:** the unrestricted optimum, the smallest counterexample over all lattices, and bibliographic priority.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a picture of a packing and a list of claims (the “request”, not included), before the text of [AMR-2026-020](../papers/maximal-bar-packings/paper.md) was written. The picture is [`pattern_9x81.txt`](../papers/maximal-bar-packings/data/pattern_9x81.txt). The packing of density 16/27 and the minima for the vertical periods 1 to 9 are Theorem 5 in Section 8 of the paper, with the corrected value for period 1. The minimum without a condition on the period, which the report leaves open, is the subject of ANS-467. The program `check_certificate.cpp` in the folder of the paper is a different program from the one of the same name in the report, and `make_certificate.cpp` there is a shortened version of `transfer.cpp`; the other programs and files of the report are not included. The report above is unchanged. SHA-256 of the original report: `8b401ba4167b8c14230fa82da784c2da2806b6337315db23414d27c19a3b55db`.
