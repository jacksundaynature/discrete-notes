# Referee report on *The minimum interface of a fault-free cube partition for five through 2n+1 boxes*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-302](../papers/fault-free-cube-partitions/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the interface law and independently reproduced the side-three counts. The error concerns the suggested floating-area bound in the source. The revision clarifies the layer count and the equality cases and extends the counterexample to every side n ≥ 3. Another separate OpenAI Codex session checked the repairs and independently reproduced all 27 nonzero histogram entries. The final source credit and publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `f0d82a1fe5ba66d69e54fb60558f8e8b93b1cb6677d8c6d40f5d4f20ff61fe8f`.

CORRECT

**PROVED — CORRECT.** For integers \(n\ge3\) and \(k\ge2\), every fault-free partition in the stated model satisfies
\[
I\ge 2n^2+n+k-6.
\]
Equality is attainable exactly when \(5\le k\le2n+1\). No fault-free partition exists for \(2\le k\le4\), and \(I_{\rm ff}(3,8)=24\). I found no missing case or gap in the proof. The equality restriction, including the thin-layer case in §3, is valid.

**COMPUTED — CORRECT.** My independent enumeration reproduced every entry of `output/counts.txt` for \(n=3,\ 1\le k\le8\). Of the 44,480 fault-free eight-box partitions, 936 attain area 24. I also checked all 699,050 allowed cut subsets across \(3\le n\le12\), the five-box construction at each of those sides, and both exceptional eight-box examples. All passed.

**OPEN — Outside the theorem.** For \(k>2n+1\), the proof gives the integer lower bound \(I\ge2n^2+n+k-5\) whenever a fault-free partition exists. Apart from \((3,8)\), the paper leaves the exact minima in this range undetermined.

Line references below are to `paper.md`, version 1, unless a program is named.

## 1. Source, definitions and scope

**PROVED — CORRECT, lines 9–21, 137–141, 147 and 174.** I read the cited source, including Theorem 2, the definition of a fault plane in §3, the distinctness convention and accounting in §4, the six-box construction on p. 7, and Open problems (4) on p. 12. The source imposes pairwise distinct sorted dimension triples for its main surface-area problem, but explicitly drops distinctness for the fault-free law. The manuscript correctly uses the latter convention. The displayed conjecture, its qualification on \(n\), the six-box value and the seven- and eight-box upper bounds agree with the source. The source also reports \(I_{\rm ff}(3,8)=24\). The manuscript correctly restricts the eventual formula to fixed \(k\ge5\), given the nonexistence result for smaller \(k\ge2\). [Diego Lago Gómez, arXiv:2607.15894v1, pp. 2–7](https://arxiv.org/pdf/2607.15894v1#page=2) · [Open problems (4), p. 12](https://arxiv.org/pdf/2607.15894v1#page=12)

The title and theorem agree. The manuscript has no separate abstract. The phrase “equality is attainable” quantifies over the existence of a partition for each pair \((n,k)\). It makes no assertion that all partitions in that range attain the bound.

## 2. Accounting and spans missing the corners

**PROVED — CORRECT, lines 25–35.** For any box and axis, choose a parallel line through its interior avoiding all transverse face coordinates. Along the line the intervals tile \([0,n]\) successively with integral lengths, so both endpoints of the chosen interval are integral. This works for every box and axis. Every nonintegral internal coordinate plane therefore crosses a box interior. Testing the integer cuts suffices.

A box spanning two axes would occupy an entire slab. Since \(k\ge2\), at least one slab boundary is internal, and crossing it would overlap the slab. Thus each span has just one spanning axis. Its volume is \(n\) times its transverse area, giving
\[
nD=n^3-nU=\sum_{P\text{ nonspanning}}\mathop{\mathrm{vol}}\nolimits(P).
\]
In particular \(D\) is a nonnegative integer.

In each direction, count changes of box along the \(n^2\) unit columns. A spanning column contributes zero. In any other column the first and last intervals belong to different boxes, and each intermediate interval floats in that direction. Hence the number of changes is one plus the number of such intervals. Summing over directions counts every internal unit face once and gives
\[
I=3n^2-U+E=2n^2+D+E.
\]
Equivalently, summing the box surfaces counts the exterior once and each internal face twice, as stated in line 9.

**PROVED — CORRECT, lines 37–47.** A cube corner belongs to exactly one box, since two boxes containing it would overlap near that corner. The \(a\) corner spans own two corners each, leaving \(8-2a\) distinct nonspanning corner boxes. Thus \(a\le4\), \(k=8-a+f\), and the required inequality is
\[
D+R\ge n+2-a,\qquad R=E-f.
\]
A cornerless box floats in at least one direction and each floating projection has positive integer area. Consequently \(R\ge0\), with \(R=0\) precisely when each cornerless box floats in one direction and has unit boundary intervals in the two others.

For the layer count, let a box have \(x\)-length \(\ell\) and float in \(y\) or \(z\). The corresponding projection has area at least \(\ell\). If it floats in \(x\) too, its extra projection gives \(e(P)-1\ge\ell\). Otherwise at least one of its layers is a boundary layer, so at most \(\ell-1\) layers are interior. In either case the number of interior \(x\)-indices it meets is at most \(e(P)-1\). Summing is valid when charging distinct indices, even when one box covers several of them.

**PROVED — CORRECT, lines 49–59.** Each cornerless span floats transversely, so contributes at least \(n-1\) to \(R\). If \(a<4\), a remaining corner belongs to a nonspan, forcing \(D\ge1\).

- For \(a=4,\ t\ge1\), \(R\ge n-1>n-2\). For \(a=3,\ t\ge1\), \(D+R\ge n>n-1\).
- For \(a=2,\ t\ge1\), \(D+R\ge n\). Equality forces \(D=t=1\). The nonspans have total volume \(n\), so there are at most \(n\) of them and \(k\le n+3\).
- For \(a\le1,\ t=1\), the cornerless span has transverse area \(uv\) with \(u\le n-2\) floating. Its contribution to \(R\) is at least \(nv-1\). Hence
  \[
  D+R\ge n^2-a(n-1)^2+(n-u)v-1
  \ge n^2-a(n-1)^2+1.
  \]
  This is \(2n\) or more for \(a=1\), and \(n^2+1\) or more for \(a=0\), both strict.
- For \(a\le1,\ t\ge2\), \(D+R\ge2n-1\). The only possible tie is \(n=3,a=0,D=1\), which would give eight distinct corner boxes total volume three.
- For \(t=0,\ a\le1\), \(D\ge n^2-a(n-1)^2\), already strictly greater than \(n+2-a\) at \(n=3\) and thereafter.

This leaves precisely \(t=0,\ a=2,3,4\).

## 3. Two corner spans

**PROVED — CORRECT, lines 63–70.** Two parallel spans must have disjoint interiors in at least one transverse coordinate. Perpendicular spans overlap in their two spanning coordinates and therefore separate in the third. Write \(r,s\) for the separating lengths. Then \(U\le(r+s)(n-1)\le n(n-1)\), so \(D\ge n\). Equality in the desired bound requires \(R=0,\ r+s=n\), and both other transverse lengths \(n-1\).

For parallel spans the latter intervals are boundary anchored. If anchored at the same end, the union is a full slab. If anchored at opposite ends, their union in that coordinate is \([0,n]\). A third box crossing the separating plane would have to avoid both intervals in that coordinate, which is impossible. Both arrangements yield a fault.

For perpendicular spans, reflections and axis permutations give the two boxes in lines 67–68. Any box crossing \(z=c\) has to fit into both free footprints, whose intersection is \([0,1]^2\). Positive integral widths force this exact footprint. Fault-freeness supplies such a box, and its interval includes both unit layers adjacent to \(c\).

**PROVED — CORRECT, lines 72–74.** If \(n-c\ge2\), the cell with lower corner \((0,1,c)\) is interior in both \(y\) and \(z\), including when \(n=3,c=1\). Its box cannot be an edge box, since an edge box requires two boundary cell coordinates. It therefore owns a corner. The lower span blocks extension to \(z=0\), and the crossing box blocks extension to \(y=0\) in the layer at \(c\). The box must reach \(z=n,y=n\). The upper span forces its \(x\)-interval to be \([0,1]\), and the two obstructions force its lower \(z,y\) endpoints to be \(c,1\). This proves the full upper-strip assertion. Reflection in \(z\) and interchange of \(x,y\) give the lower assertion.

If both thicknesses are at least two, only the common column remains, with at most \(n-2\) interior positions for edge boxes. Otherwise use symmetry to set \(c=1\). Every available cell above the bottom layer is in the common column. The crossing box occupies the cells of that column at heights indexed by \(0,1\). Thus an edge box floating in \(z\) has at most \(n-3\) possible interior positions left, indexed by \(2,\ldots,n-2\). An edge box floating in \(x\) can only use the bottom strip, with at most \(n-2\) interior positions. No available cell has interior \(y\). Therefore
\[
f\le 2n-5,\qquad k=6+f\le2n+1.
\]
At \(n=3\) the \(z\)-count is zero, as required.

## 4. Three or four corner spans

**PROVED — CORRECT, lines 78–86.** For four spans, each matched edge parallel to an axis takes one vertex from its lower face. The remaining vertices on that face are paired within it, so the number of edges along that axis is even. The only multiplicities are \(4\) or \(2+2\). For three spans the possibilities are \(3,\ 2+1,\ 1+1+1\).

For four proper corner rectangles tiling a square, each boundary side is covered by its two adjacent corner rectangles. With the notation of line 84, their total area is
\[
bc+(n-b)d+b'(n-c)+(n-b')(n-d)
=n^2+(b-b')(c-d).
\]
Thus \(b=b'\) or \(c=d\), giving a complete cut. The strict side bounds needed here follow from the exclusion of double spans.

For parallel \(x\)-spans the complement is fixed in every layer. With four spans an empty complement gives the square cut, and with three it omits at least the remaining corner cell from the spans. In a layer with no transverse floating, every rectangle must contain a square corner, since no other box spans any axis. With four spans this leaves no room for the nonempty complement. With three it forces a single fourth corner rectangle equal to the complement. Every nonspan projects inside that same rectangle, so the square cut would persist in every layer. Thus every interior layer has a transverse float and \(R\ge n-2\). With three spans \(D=1\) would itself give a one-cell corner complement and the same cut. The resulting bounds are \(D+R\ge n-1\) for four and \(D+R\ge n\) for three, both strict.

**PROVED — CORRECT, lines 90–107.** For one span per axis, choose the \(z\)-reflection so the \(x\)-span is below the \(y\)-span, the \(y\)-reflection so the \(x\)-span is on the low side of the \(z\)-span, and the \(x\)-reflection so the \(y\)-span is on the low side of the \(z\)-span. These choices are independent. The three enlarged boxes in lines 92–94 then contain the originals and remain pairwise interior-disjoint. The resulting bound is
\[
D\ge b(n-c-p)+pc.
\]
The right side is affine in \(b\). At \(b=1\) it equals \(n-1+(p-1)(c-1)\), and at \(b=n-1\) it equals \(n-1+(n-1-p)(n-1-c)\). Both are at least \(n-1\), including when the slope is zero.

Equality forces \(R=0\) and equality of all three original and enlarged transverse areas, hence no enlargement. Splitting at \(p,b,c\) leaves exactly the two blocks in lines 104–105. They meet in a point and have disjoint interiors. A remaining box cannot straddle them, since its open interior would then have to pass through their common boundary point or leave their union.

Each block contains only one cube corner. For an edge box in a block choose a cell along its floating interval. If a transverse block length exceeds one, move from the boundary cell one step toward the cube interior in that transverse coordinate. The new cell lies in the block and has two interior coordinates, so \(R=0\) forces its box to own the unique corner. Its interval from that corner to the new cell also contains the original cell in the moved coordinate, and the other coordinates are unchanged. This contradicts disjointness. Both transverse block lengths must therefore be one. Two subsets of two axes among three share an axis, and corresponding block lengths sum to \(n\ge3\), so both blocks cannot support edge boxes. The one possible block supplies at most \(n-2\) edge boxes. Hence \(k\le5+n-2=n+3\le2n+1\).

**PROVED — CORRECT, lines 111–123.** With two \(x\)-spans and one or two \(y\)-spans, every cross-group pair must be separated in \(z\). Fixing one span in each group forces the entire groups to be anchored at opposite ends. Within each pair the \(z\)-intervals overlap, so the other transverse intervals are disjoint and anchored at opposite ends. The estimated deficit is
\[
D\ge n(n-c-d)+gc+hd.
\]
A positive unused thickness gives at least \(n\), and two positive width gaps give at least \(n\) when \(c+d=n\). In the remaining case the gapless group has two members and can be placed below. Equal thicknesses would give a fault. With shorter thickness \(c'<c\), its lost area is \(b'(c-c')\ge1\). In the top group every unit of width failing to reach the plane loses at least one, giving \(D\ge1+n-m\).

In the unit layer immediately below \(c\), fix a \(y\)-cell in the shorter bottom span’s footprint. For each of the \(m\) indicated \(x\)-cells, the box there cannot reach the bottom because of the shorter span, or the top because of the upper span. It floats in \(z\). At most two \(x\)-positions are boundary positions, and at most one is a boundary position for a single proper anchored top interval. The layer rule counts distinct interior \(x\)-indices on this fixed row, so one box covering many such cells receives sufficient charge. Consequently \(D+R\ge n-1\) for four spans and \(\ge n\) for three. The estimates remain valid for \(m=1,2\), even when the stated lower bound on \(R\) is nonpositive.

**PROVED — CORRECT, line 125.** The census gives \(k\ge4\). Four boxes would force \(a=4,f=0\). The parallel case has a square cut. In the two-direction case the maximum lower thickness separates the groups, and no other box exists to cross that plane. This proves nonexistence for \(2\le k\le4\). All equality cases above satisfy \(k\le2n+1\).

## 5. Constructions and examples

**PROVED — CORRECT, lines 129–135.** Use \(N=[0,n]\), \(L=[0,1]\), \(H=[1,n]\), \(B=[0,n-1]\), \(T=[n-1,n]\), with products in \(x,y,z\) order. For \(NLL,LNH,HHN,LHL,HLH\), the covered \(L,H\) products are respectively
\[
\{LLL,HLL\},\quad\{LLH,LHH\},\quad
\{HHL,HHH\},\quad\{LHL\},\quad\{HLH\}.
\]
They partition the cube, and a span crosses every internal plane in each direction. Thus \(E=0\), \(U=1+(n-1)+(n-1)^2=n^2-n+1\), and \(I=2n^2+n-1\).

**PROVED — CORRECT, lines 137–141.** For \(NHB,HNT,LLL,HLB,LLH,LHT\), below \(n-1\) the complement of \(NHB\) is \(NLB\). Its \(HLB\) part is filled directly, and its \(LLB\) part is filled by \(LLL\) and the lower portion of \(LLH\). Above \(n-1\) the complement of \(HNT\) is \(LNT\), covered by \(LLT\) from \(LLH\) and by \(LHT\). The spans have total transverse area \((n-1)^2+(n-1)=n(n-1)\), and \(E=0\).

The \(n-3\) cuts in \(LLH\) and \(n-2\) cuts in \(LHT\) each add one box and one unit of area. The \(x,y\) spans survive, \(NHB\) crosses all internal heights below \(n-1\), and the final \(LLH\) segment begins at or below \(n-2\) and ends at \(n\). Thus all \(2n-5\) cuts can be taken together. Choosing any \(j\) of them gives \(k=6+j\) and \(I=2n^2+n+j\). Together with the five-box example this proves the full interval and the threshold in line 21.

**PROVED — CORRECT, line 143.** At \(n=3\) put \(J=[0,2]=B\). The eight boxes after the two indicated cuts are
\[
NHJ,\ HNT,\ LLL,\ LLH,\ LJT,\ LTT,\ J' LJ,\ TLJ,
\qquad J'=[1,2].
\]
Here \(LJT\) would extend down to \(y=0\), so the precise lower \(y\)-piece of \(LHT\) is \(LJ'T\). Explicitly, the partition is
\[
\boxed{NHJ,\ HNT,\ LLL,\ LLH,\ LJ'T,\ LTT,\ J'LJ,\ TLJ.}
\]
The \(y\)-cut has area one and the \(x\)-cut area two. The two spans and \(LLH\) still witness all crossings. The lower bound gives \(I\ge23\), equality is excluded by \(8>2\cdot3+1\), and integrality gives \(I\ge24\). The example attains \(24\).

**PROVED — CORRECT, lines 145–151.** The source’s proposed general estimate \(E\ge k-6\) fails. For \(n=3\) use
\[
LLJ,\ LLT,\ LHL,\ HJL,\ HTL,\ HLH,\ JHH,\ THH.
\]
Below \(z=1\) the footprints \(LL,LH,HJ,HT\) partition the square. Above \(z=1\) the footprints \(LL,HL,JH,TH\) partition it, with the \(LL\) footprint changing boxes at \(z=2\). In each axis the intervals \(J\) and \(H\) cross cuts 1 and 2 respectively. No box spans or floats, so \(U=E=0\), \(D=9\), \(I=27\), and \(0=E<8-6\). This directly checks the distinction between the source’s suggested argument and its conjectured minimum. [Open problems (4), p. 12](https://arxiv.org/pdf/2607.15894v1#page=12)

## 6. Programs and finite checks

**COMPUTED — CORRECT, lines 155–166 and `output/counts.txt` lines 1–27.** I wrote `audit.py` from the box definition. For side three I generated all \(\binom42^3=216\) boxes, represented their cells as bits, and ordered cells first by the number of coordinates equal to 1, breaking ties by the reversed coordinate tuple. At each step I selected the first free cell and tried every disjoint box whose earliest cell was that cell. With one box left I looked up the entire free set in the box dictionary.

Every completion contains a unique box at the selected cell. An earlier cell of that box would already be occupied, so the algorithm includes it exactly once. The final lookup is exact because the cell set determines the box. I accumulated the six crossed-plane bits and summed the areas of box faces strictly inside the cube, dividing by two at completion. This counts fixed-coordinate, unlabelled partitions without symmetry reduction.

| \(k\) | All partitions | Fault-free | Minimum \(I\) | Number at minimum |
|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 | 1 |
| 2 | 6 | 0 | — | — |
| 3 | 51 | 0 | — | — |
| 4 | 384 | 0 | — | — |
| 5 | 2,428 | 70 | 20 | 48 |
| 6 | 13,560 | 924 | 21 | 96 |
| 7 | 67,086 | 7,422 | 22 | 48 |
| 8 | 292,876 | 44,480 | 24 | 936 |

The complete nonzero histograms, written as \(I\mapsto\) multiplicity, were

| \(k\) | Histogram |
|---:|---|
| 1 | \(0\mapsto1\) |
| 5 | \(20\mapsto48,\ 21\mapsto16,\ 24\mapsto6\) |
| 6 | \(21\mapsto96,\ 22\mapsto264,\ 23\mapsto96,\ 24\mapsto192,\ 25\mapsto108,\ 26\mapsto168\) |
| 7 | \(22\mapsto48,\ 23\mapsto864,\ 24\mapsto864,\ 25\mapsto888,\ 26\mapsto822,\ 27\mapsto1512,\ 28\mapsto2088,\ 29\mapsto336\) |
| 8 | \(24\mapsto936,\ 25\mapsto2736,\ 26\mapsto2664,\ 27\mapsto3328,\ 28\mapsto5616,\ 29\mapsto11520,\ 30\mapsto14080,\ 31\mapsto3336,\ 32\mapsto264\) |

**PROVED — CORRECT, `programs/columns.py` lines 10–60.** At the first minimum-height column, a completing box cannot extend below that height or backward into an earlier cell of the layer. Its base must be flat because all heights are at least that minimum and a higher column would overlap it. Enlarging an invalid width retains the offending cell, justifying the `break`. The last-box test checks uniform height and exact filling of the bounding rectangle. The bottom contact is the base area when \(z>0\), and each increase to height \(Z\) adds one contact for every adjacent border column of height at least \(Z\). No previously placed box can be above the new box on its footprint. Restoration of the heights and the six-bit crossing test are correct.

**PROVED — CORRECT, `programs/sieve.py` lines 7–57.** The first free cell in product order forces the lower corner of its covering box. The recurrence counts all completions with additive half-surface costs. Axis permutation preserves both statistics, so sorting region dimensions for caching is valid. The four compositions on each axis represent the four subsets of its two possible cuts. Equal-shaped regions retain their multiplicities in the Cartesian product. A tiling with \(r\) faults has total weight \((1-1)^r\). More than eight regions require more than eight boxes, and positive piece counts justify all truncations. Subtracting \(27=3n^2\) converts the half-surface sum to interface.

**COMPUTED — CORRECT, line 168, `programs/examples.py` lines 6–95 and `output/examples.txt` lines 1–17.** My construction checker split existing boxes at the requested positions, checked disjoint cell masks and their union, tested all interior planes by interval crossings, and computed the interface from half-surface areas. For each \(n=3,\ldots,12\) I checked **every** subset of the \(2n-5\) cuts. The respective counts were
\[
2,\ 8,\ 32,\ 128,\ 512,\ 2048,\ 8192,\ 32768,\ 131072,\ 524288.
\]
These total 699,050 six-box-family tests. The ten five-box tests and both side-three eight-box tests also passed.

The supplied checker uses all subsets through side seven. For larger sides, writing \(q=2n-5\), the two orders have the same empty and full subsets and distinct proper nonempty prefixes at each length. This gives \(2q\) tests plus the five-box case, matching \(24,28,32,36,40\) for sides eight through twelve. I reproduced the five negative-control rejections, including the cut at \(z=3\) for \(n=4\), which removes the only crossing of that plane, and the proposed area 23 for the exceptional example.

**COMPUTED — CORRECT, release consistency.** All eight SHA-256 entries matched. I ran the three supplied Python programs sequentially with bytecode writes disabled and compared their captured outputs with the saved text. Both enumeration outputs matched `counts.txt`, and the example output matched `examples.txt`. The independent histogram also matched `counts.txt` byte for byte.

## What failed

**PROVED — WRONG in the source’s suggested argument, correctly identified by the manuscript.** The assertion that every piece beyond the sixth must float fails for the eight corner boxes in lines 147–151. The complete example above has \(E=0<2\). The manuscript’s proof uses \(D+R\) and survives this counterexample.

**COMPUTED — Execution limits.** The environment denied the request to lower scheduling priority with `nice -n 15`. My first lightweight enumeration also encountered a Python version lacking `int.bit_count()`. I replaced the last-box volume filter with an exact cell-set lookup. The completed checks used one process at a time. No mathematical check reported a discrepancy.

## What I did not check

- I did not run `run_checks.sh` itself because it creates temporary files inside the read-only release. I verified the checksums and program outputs separately.
- I did not enumerate all partitions for \(n\ge4\) or \(k>8\). The larger-side computations tested the stated constructions.
- I did not independently audit the source’s unrelated theorems, larger enumeration claims, or the search history in line 176.
- I did not formalize the proof or determine the other minima beyond \(2n+1\) boxes.
