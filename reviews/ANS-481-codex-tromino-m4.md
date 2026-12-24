**REQ-481 — Independent verification**

**Verdict:** The \(m=4\) minimum density is **PROVED, by an independently checked finite integer certificate**, to be \(8/17\). The periodic \(24/41\) occupancy uniqueness claim is also **PROVED after repairing the supplied SAT evidence gap** with independently generated, replayable elimination certificates. The existence of uncountably many bar placements covering the same set is **PROVED**. No novelty claim is made.

| Claim and source | Verdict |
|---|---|
| \(m=4\) certificate inequality, `NOTE_m4.md`, lines 8–9 | **CORRECT — exhaustive exact verification** |
| Translation averaging, line 10 | **CORRECT — PROVED** |
| Period-17 upper construction, line 7 | **CORRECT — PROVED** |
| Reference checker controls and periodic identity, lines 11–12 | **CORRECT — reproduced** |
| Periodicity forces every \(6\times6\) window to have \(rc=0\), `NOTE_uniq.md`, line 11 | **CORRECT — PROVED**, assuming the \(m=3\) certificate |
| Image patterns and unique neighbors, lines 12 and 14 | **CORRECT — independently reproduced** |
| Exclusion of 144 extra patterns, lines 13 and 15 | **GAP in supplied proof evidence; repaired here** |
| Uncountably many placements covering \(X\), lines 8 and 17 | **CORRECT — PROVED** |
| Whether an earlier publication settles \(m=4\) | **Not established by the bounded literature search** |

**The \(m=4\) certificate is valid.** Before inspecting `check_m.py`, I wrote `independent_m4.py` from the labelled-bar definition and the stated inequality.

The alphabet is
\[
\{.,a,b,c,d,A,B,C,D\}.
\]
For adjacent horizontal cells, any occurrence requiring continuation of a horizontal bar must belong to one of \(ab,bc,cd\); the analogous vertical pairs are \(AB,BC,CD\). Boundary labels are unrestricted. Four consecutive empty cells are forbidden horizontally and vertically.

The checker enumerates every length-four row satisfying the horizontal conditions, forms every vertically compatible sequence of four rows, and rejects exactly those having an entirely empty column. Thus it enumerates every locally legal \(4\times4\) window, including any locally legal windows that might not extend globally. Every window cut from a maximal plane packing is included.

**NUMERICAL — exhaustive, using integer arithmetic:**

| Quantity | Independently obtained value |
|---|---:|
| Certificate records | 36,632 |
| Entries after symmetry expansion | 146,234 |
| Legal rows | 973 |
| Legal \(4\times4\) windows | 2,241,993 |
| Minimum slack | 0 |
| Zero-slack windows | 15,716 |
| Negative-slack windows | 0 |
| \(\max |F|\) | 53,374 |

Symmetry expansion also checked that overlapping prescriptions agree. Unlisted patterns receive value zero.

The checked certificate has SHA-256
```text
d0c631a9bd4260a6bc9b8db4bcca8f37ff1a671997606878688be484042f85e0
```

After completing this independent check, I inspected and ran `check_m.py`. Its result agreed exactly. Its two coefficient controls each produced 24 violations, and its increased-density control produced 27,900 violations, reproducing `NOTE_m4.md`, line 11.

These counts are **NUMERICAL observations of an exhaustive exact computation**. Together with the completeness argument for enumeration and the averaging proof below, they establish the theorem as a **computer-assisted proof**, without relying on floating-point optimization.

**The passage to all plane packings is PROVED.** This verifies `NOTE_m4.md`, line 10, including uniformity in the packing and the location of the box.

Let \(\chi(q)\) indicate whether cell \(q\) is covered, and put
\[
B=\{0,\ldots,N-1\}^2,\qquad X=\sum_{q\in B}\chi(q).
\]
Let \(C(q)\) count covered cells in the \(4\times4\) window starting at \(q\). Define \(f(q)\) to be \(F\) on its upper \(3\times4\) subwindow, and \(g(q)\) to be \(F\) on the transpose of its left \(4\times3\) subwindow. The checked inequality is
\[
s(q)=680C(q)-5120
-2\bigl(f(q)-f(q+e_1)\bigr)
-2\bigl(g(q)-g(q+e_2)\bigr)\ge0.
\]

Write \(M=\max|F|=53374\). Each potential difference telescopes upon summation over \(B\), giving
\[
\left|\sum_B(f(q)-f(q+e_1))\right|\le2MN,
\]
and the same bound for \(g\). Consequently the total potential contribution has absolute value at most \(8MN\).

Also,
\[
\sum_{q\in B}C(q)=16X+E,\qquad |E|\le96N.
\]
Indeed, express this sum as the sum of the 16 translates of \(\chi\), and use
\[
\left|\sum_B\chi(q+(i,j))-X\right|\le2(i+j)N,
\qquad 0\le i,j\le3.
\]

Therefore
\[
0\le\sum_Bs(q)
\le10880X-5120N^2+(65280+8M)N.
\]
In particular,
\[
\boxed{X\ge\frac8{17}N^2-\frac{30767}{680}N.}
\]
This explicit, deliberately loose boundary constant is independent of the configuration and the box position. Dividing by \(N^2\) proves the claimed lower-density bound.

For a periodic configuration, the potential differences cancel exactly over a period domain. Hence
\[
\operatorname{mean}(s)=640(17\rho-8).
\]
Thus `NOTE_m4.md`, line 12, is an exact identity, not an inference from random tests. Running `identity_m.py` also reproduced the stated identity for the extremal construction and all eight supplied random examples.

**The period-17 upper construction is PROVED.** This verifies `NOTE_m4.md`, line 7.

Use
\[
t(r,c)=c+4r\pmod{17}.
\]
Place horizontal bars starting at cells with \(t=0\), and vertical bars starting at cells with \(t=4\). Their respective residue sets are
\[
H=\{0,1,2,3\},\qquad V=\{4,8,12,16\}.
\]
They are disjoint, and the prescribed bars cover exactly the word
```text
HHHHV...V...V...V
```

Horizontal traversal reads this word cyclically. Vertical traversal adds four to the residue; starting at residue zero, its cyclic word is
```text
HVVVVH...H...H...
```
Neither word contains four consecutive empty cells. Therefore no further horizontal or vertical bar can be inserted.

The homomorphism \(t:\mathbb Z^2\to\mathbb Z/17\mathbb Z\) is surjective, so the covered set has density \(8/17\). An independent explicit construction on the \(17\times17\) torus gave 34 disjoint bars covering 136 of 289 cells, with every possible new bar blocked.

Combining both bounds proves
\[
\boxed{\inf\{\text{lower density of a maximal }1\times4\text{ packing}\}=\frac8{17}.}
\]

**The periodic \(24/41\) occupancy claim is correct after repairing the evidence gap.**

The first step of `NOTE_uniq.md`, line 11, is **CORRECT**. For a periodic packing, the \(m=3\) certificate gives
\[
\operatorname{mean}(rc)
=1\,889\,280\,000\left(\rho-\frac{24}{41}\right).
\]
At density \(24/41\), the mean is zero. Since every \(rc\) is nonnegative and only finitely many values occur modulo the period lattice, every window has \(rc=0\).

I reran the earlier independent \(m=3\) checker, modified only to export every zero window. It generated exactly 2,446 distinct labelled \(6\times6\) windows. Their set agrees exactly with the supplied equality-window data. Thus the following verification does not depend on trusting that supplied data file.

The independently generated, sorted binary file `tight_independent.bin` has SHA-256
```text
fca73ce8f52298fa85856e60f6b44e006d0b91eb5d17b84b71c769efe7c22f83
```

**NUMERICAL — exhaustive finite combinatorics:** `independent_uniq.py` obtained:

| Quantity | Value |
|---|---:|
| Labelled zero windows | 2,446 |
| Their \(D_4\) orbits | 309 |
| Occupancy patterns of size \(6\times6\) | 306 |
| Occupancy patterns of size \(7\times7\) | 376 |
| Occupancy patterns of size \(8\times8\) | 422 |
| Occupancy patterns of size \(9\times9\) | 472 |
| Distinct image families, modulo translation | 4 |
| \(9\times9\) patterns in each image family | 82 |
| Patterns in their disjoint union | 328 |
| Extra \(9\times9\) patterns | 144 |
| Failures of unique, same-family adjacency in any of four directions | 0 |

The occupancy enumeration joins overlapping squares horizontally and then vertically. This is exhaustive for the stated occupancy constraints; it deliberately does not assume that independently chosen occupancy windows admit consistent bar labels.

The supplied gap is precisely the sentence in line 13 that the remaining patterns “cannot be extended … (SAT, UNSAT).” Line 15 explicitly says that no UNSAT proof records accompany these results. **Without accepting those solver outcomes, the exclusion of all 144 extra patterns remains unsupported by a replayable proof, and the uniqueness conclusion does not yet follow from the other steps.**

I repaired this gap without a SAT solver:

1. Reduce the 144 patterns to their 18 \(D_4\) representatives.
2. At each of \(17\times17\) window origins, begin with all labelled zero windows compatible with the prescribed central \(9\times9\) occupancy.
3. Repeatedly delete a candidate when it has no candidate in an adjacent domain with the required exact \(6\times5\) or \(5\times6\) overlap.
4. Stop when a domain becomes empty.

Every deletion is sound: an actual extension would supply a matching neighboring window. An empty domain therefore certifies nonexistence of the extension.

**NUMERICAL — exact certificate generation and independent replay:** All 18 representatives reached an empty domain, excluding all 144 patterns. The saved traces contain 1,268,540 candidate deletions. A separate program, `verify_arc_refutations.py`, reconstructed the initial domains, verified every deletion, verified the final contradictions, and checked that the symmetry orbits cover exactly the 144 extras.

As positive controls, all eight symmetric versions of a known \(9\times9\) pattern survived the same propagation procedure.

Here \(17\times17\) means **window origins**; their union occupies a \(22\times22\) cell region. This matches the “positions” formulation in the note.

The replayable certificate `arc_refutations.json` has SHA-256
```text
06b1755f569f5618e802c932187bd05d7357880bd06ed2e90da94e56142e8bc6
```

Finally, the independently verified unique-neighbor property proves line 14: choosing one \(9\times9\) window fixes all adjacent windows, and connectedness of the lattice fixes every window. The resulting occupancy is a translate of one of the four image families.

Thus, **assuming the established \(m=3\) lower-bound certificate, periodic maximal packings of density \(24/41\) have covered set \(X\), up to translation and \(D_4\)**. The repaired argument is a computer-assisted proof. Its periodicity hypothesis is essential to the initial zero-average argument.

**Uncountably many placements covering \(X\) are PROVED.**

For `NOTE_uniq.md`, line 17, the two frame tilings can be written explicitly:
```text
AAAB    ABBB
D..B    A..C
D..B    A..C
DCCC    DDDC
```
Each letter denotes one straight tromino. Both cover the same twelve-cell border of a \(4\times4\) square.

In the word82 construction, at top-left coordinate \((0,8)\), the orientation pattern is
```text
VHHH
V..V
V..V
HHHV
```
Its four bars lie entirely inside this frame.

Let
\[
L=\{(r,c)\in\mathbb Z^2:c+59r\equiv0\pmod{82}\}.
\]
Translate this selected frame by every vector in \(L\). These frames are pairwise disjoint: overlapping bounding squares would require a nonzero vector of \(L\) with
\[
|r|\le3,\qquad |c|\le3,
\]
and there is no such vector. For \(r=\pm1,\pm2,\pm3\), the least absolute possible column residues are respectively \(23,36,13\); for \(r=0\), the only permitted column in this range is zero.

Each frame can therefore be switched independently. The countably infinite family of frames gives an injection
\[
\{0,1\}^{L}\longrightarrow
\{\text{bar placements covering }X\}.
\]
There are consequently \(2^{\aleph_0}\) such placements. All cover exactly \(X\), so all retain its density and maximality. Only countably many placements have a full-rank period lattice, so uncountably many of these placements are nonperiodic in that sense.

The independent frame search found phases 8 and 78. Selecting just phase 8 and its \(L\)-translates suffices; no simultaneous disjointness assertion about both phase families is needed.

**The failure of `final.py` does not invalidate its completed adjacency check.** In this environment, its first ten lines printed 328 image windows, zero nonunique neighbors, and zero cross-family neighbors. Execution then stopped at line 11 because `pysat` is unavailable. I did not reproduce any later, dependency-enabled error. The independent occupancy check, elimination certificates, and direct frame proof above complete the requested claims without that dependency.

The ancillary lattice-enumeration figures in `NOTE_uniq.md`, line 19, were not independently reproduced and are not used in these proofs.

**The literature search found no earlier \(m=4\) settlement, but does not establish novelty.**

The search was conducted on **2026-12-24 JST**.

- Goddard’s §4, Conjecture 1, explicitly proposes \(2m/(m^2+1)\), hence \(8/17\) for \(m=4\). The paper’s improved general lower bound is \(4m/(2m^2+m+1)\), giving \(16/37\) for \(m=4\), rather than equality. [Goddard, *Mistilings with Dominoes*](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf).
- I inspected the definitions, principal statements, and conclusion of the authors’ preprint underlying Walzer–Axenovich–Ueckerdt’s 2014 paper. Its single-polyomino results use translations without rotations; they do not supply the requested equality for the two allowed orientations of a bar. [Authors’ preprint](https://iag.math.kit.edu/downloads/discrete-math/MA-papers/a-walzer-ueckerdt-clumsy-domino.pdf), [published article](https://www.sciencedirect.com/science/article/pii/S0925772113001041).
- Miller–O’Connor–Shank study finite-board problems with boundary conditions; the inspected material does not settle this infinite-plane equality. [*Clumsy Packing of Polyominoes in Finite Space*](https://arxiv.org/pdf/2203.06675).
- Web queries included `"mistiling" "8/17"`, `"mistiling ratio" "4"`, `"1 x 4" "maximal packing" density`, and Goddard/conjecture searches. Web-index searches restricted to arXiv and OEIS located no relevant settlement. These were not exhaustive corpus searches.
- GitHub issue and all-state pull-request searches covered `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`, using `mistiling`, `clumsy packing`, and relevant Goddard combinations. No relevant prior settlement was located.
- Walzer’s 2012 thesis, *Clumsy packings in the grid*, was not located for inspection. Its contents remain an explicit bibliographic gap.

The supported literature statement is therefore: **no earlier settlement was located in the inspected sources and searches**. This does not establish that the case was previously open.

The programs and proof artifacts remain in the designated working folder. The principal verification commands are:
```sh
python3 independent_m4.py
python3 independent_uniq.py tight_independent.bin
python3 independent_arc.py tight_independent.bin 17
python3 verify_arc_refutations.py tight_independent.bin
```

**Execution limitation:** The `nice -n 15` invocation reported `setpriority: Operation not permitted`, but continued executing the checker, which completed with exit status zero. No retry or permission workaround was performed.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about two notes (`NOTE_m4.md` and `NOTE_uniq.md`, not included), written before the text of [AMR-2026-020](../papers/maximal-bar-packings/paper.md). The lower bound for bars of four cells is Theorem 3 of the paper and the packing of density 8/17 is in Section 5; F is called G there, and s is called D. The two statements on the packings of density 24/41 are Theorem 4 (a) and (b), proved in Section 6; rc is called R. The certificate that was checked is [`certificate_8_17.txt`](../papers/maximal-bar-packings/data/certificate_8_17.txt), with the hash given in the report. The programs `check_m.py`, `identity_m.py` and `final.py` are not included; `check_m4.py` and `check_uniqueness.py` in the folder of the paper were made for the paper. The programs written for the review and the elimination certificates are not included. The report above is unchanged. SHA-256 of the original report: `0d5244e2052df8f5a4a286bd2d2ccac29274469a712924416e1fcca88874e794`.
