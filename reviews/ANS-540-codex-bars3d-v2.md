**Verdict: PROVED.** The repairs are correctly incorporated into `NOTE-v2.md`, and its argument proves
\[
\boxed{\frac32+\frac1{1586+\sqrt{2514944}}\le c_3\le2.}
\]
All four supplied configurations pass independent exhaustive verification. The assertion \(c_3=2\) and the general cyclic existence rule remain conjectural.

References below use the line numbers of `NOTE-v2.md` and `NOTE2.md`.

**1. Confirmation of the repaired proof**

| Step in `NOTE-v2.md` | Verdict | Finding |
|---|---|---|
| Line 32: periodic approximation | **PROVED** | Every added bar meets the boundary or a cell uncovered by removing a boundary-crossing bar. Its cells therefore lie in an \(O(m)\) boundary layer. The density increase is \(O_d(m/L)\). |
| Line 34: obstacle count | **PROVED** | Summing the directional inequalities gives the stated general lower bound. |
| Line 40: dimension lift | **PROVED** | The pullback is a disjoint maximal packing. Equal fibre sizes preserve density on periodic tori; line 32 then permits taking infima. |
| Lines 49–55: window identities | **PROVED** | In particular, \(\mu_i=m^2B_i/V\), \(\sum_iZ_i\le2\rho/m\), and \(\varepsilon=2\rho-3+\sum_iZ_i\). |
| Line 69: missing predecessor | **PROVED** | The repaired charging argument supplies the previously missing factor of \(m\). |
| Lines 70–71: short gaps and case 2 | **PROVED** | The consecutive-pair identity and unconditional count of \((u,s)\) give the stated bounds. |
| Line 72: case-3 injection | **PROVED** | The map to \((r,q'')\), rather than to \(q''\) alone, is injective and gives the required excess count. |
| Lines 73–77: case 4 | **PROVED** | Counting distinct \(q'\), retaining integer rounding, and grouping by predecessor bar prevent double counting. |
| Line 83: face comparison | **PROVED** | The three intermediate-label cases give the stated estimate. |
| Lines 87–91: cube count | **PROVED** | Two distinct defined labels force two directional contributions; the deficit and undefined-label costs are correctly counted. |
| Lines 93–102: limiting argument and constant | **PROVED** | The fixed-parameter limit and separate treatment of zero excess repair the earlier order-of-limits gap. |

The three repairs in §4.1 work for the following reasons.

*Missing predecessor, line 69.* The \(m\) cells immediately before \(q'\) contain no direction-1 or direction-3 mark. Maximality forces a direction-2 bar to meet them. That bar lies entirely in the same mark-free interval, since it cannot cross a marked cell. Different such intervals contain different bars. There are therefore at most \(B_2\) eligible cells \(q'\). For fixed \(s\), each has at most \(m\) possible starting points \(p\), giving
\[
\frac{mB_2}{V}=\frac{\mu_2}{m}=o(1).
\]

*Case 3, line 72.* Fix \(s\). From \((r,q'')\), the next mark determines \(q'\); its height and \(s\) determine \(y\), while \(r\) supplies \(x\). Thus the map is injective. For fixed \(r\), distinct preimages use distinct direction-3 cells \(q''\) in \(W_1(r)\). That window also contains a direction-2 cell from \(b\). Consequently there are at most \((h_1(r)-1)^+\) preimages, and summation gives the bound \(\varepsilon_1\).

*Case 4, lines 73–77.* The assigned cells \(q'\) occupy distinct columns and at most \(H=\kappa m+O(1)\) rows. With \(R=\lceil\tau m\rceil\), the windows starting at \(x_I+t\), \(0\le t<R\), yield
\[
R\sum_I\bigl(n_I-(R-1)-H\bigr)^+\le V\varepsilon_1.
\]
For any actual window, its assigned cells split into disjoint groups according to \(I\), and
\[
\sum_I(r_I-1)^+
\le\left(\sum_Ir_I-1\right)^+
\le(h_1-1)^+.
\]
This is the required justification against double counting. Hence
\[
\sum_In_I\le B_1(R-1+H)+\frac{V\varepsilon_1}{R},
\]
which gives the probability bound in line 77.

The rounding errors vanish for fixed positive \(\kappa,\tau\) and bounded \(\rho\). Periodic configurations may be repeated onto arbitrarily large tori before applying the local argument.

For completeness, the domino argument at line 114 is also **PROVED**: every hole has \(2d\) covered neighbours, whereas each domino has at most \(2d\) incidences with holes. Thus holes are at most as numerous as dominoes, and the modulo-3 construction attains covered density \(2/3\).

**2. The closed-form lower bound**

The face and cube estimates give
\[
\rho\ge2-2\sum_{i\ne j}T_{ij}-6\varepsilon-o(1),
\]
where
\[
\sum_{i\ne j}T_{ij}
=\frac{2\varepsilon}{\kappa}+\kappa^2\rho
 +2\varepsilon+2\rho(\tau+\kappa)
 +\frac{2\varepsilon}{\tau}+o(1).
\]

Choose periodic near-minimizers along a subsequence for which
\[
\rho\longrightarrow c=c_3,\qquad
\varepsilon\longrightarrow e=2c-3.
\]
The approximation errors can be chosen to vanish after multiplication by \(m\). The basic lower bound and planar lift give \(3/2\le c\le2\).

First keep \(\kappa,\tau>0\) fixed and pass to the limit. If \(e=0\), the resulting inequality is
\[
c\ge2-2\kappa^2c-4c(\tau+\kappa).
\]
Letting \(\kappa,\tau\downarrow0\) gives \(c\ge2\), contradicting \(e=0\), which implies \(c=3/2\).

Thus \(e>0\). Choose the fixed constants
\[
\kappa=\tau=\sqrt{e/c}\in(0,1].
\]
Substitution gives
\[
c\ge2-16\sqrt{ec}-12e.
\]
Since \(c=(3+e)/2\),
\[
16\sqrt{\frac{e(3+e)}2}+\frac{25}{2}e\ge\frac12.
\]
The left side is strictly increasing for \(e\ge0\). Its equality threshold satisfies
\[
113e^2-1586e+1=0,
\]
and is the smaller root
\[
e_0=\frac{2}{1586+\sqrt{2514944}}.
\]
This root satisfies \(e_0<1/25\), so the squaring used to obtain the quadratic introduces no extraneous threshold. Therefore
\[
\boxed{c_3\ge\frac32+\frac1{1586+\sqrt{2514944}}
=1.500315272675719\ldots.}
\]

This is an exact proof; the decimal evaluation is supplementary numerical information.

**3. Independent verification of the four configurations**

I wrote `check_bars.py` before inspecting the submitted `checkdata.py`. It imports no submitted code and uses only the Python standard library. Both the literal bar files and `cyclic.json` were parsed under isolated mode:

```sh
python3 -I check_bars.py > configuration_results.jsonl
python3 -I check_algebra.py > algebra_results.txt
```

Both commands completed with exit status 0.

The checker validates the headers, row counts, directions and coordinates; constructs every bar with torus wraparound; rejects self-overlap and overlap between bars; and checks every length-\(m\) window in all three directions.

**Numerical verification, exhaustive over the specified tori:**

| \(m\) | Torus | Cells | Bars | Covered cells | Windows checked | Empty windows | Density |
|---:|---|---:|---:|---:|---:|---:|---|
| 3 | \(10\times8\times8\) | 640 | 112 | 336 | 1,920 | 0 | \(21/40\) |
| 4 | \(15\times45\times45\) | 30,375 | 3,375 | 13,500 | 91,125 | 0 | \(4/9\) |
| 5 | \(67\times67\times67\) | 300,763 | 22,445 | 112,225 | 902,289 | 0 | \(25/67\) |
| 6 | \(93\times93\times31\) | 268,119 | 14,415 | 86,490 | 804,357 | 0 | \(10/31\) |

Every bar has exactly \(m\) distinct cells. There are **no overlaps** in any configuration. Altogether, 1,799,691 windows were checked.

I also independently regenerated the complete bar-start sets from `cyclic.json`; they agree exactly with the supplied literal lists. The compact certificates are below. Directions are **zero based**: for each listed residue in direction \(i\), start a bar at every \(x\) satisfying \(a\cdot x=s\pmod n\).

| \(m\) | \(n\) | \(a\) | Direction 0 starts | Direction 1 starts | Direction 2 starts |
|---:|---:|---|---|---|---|
| 3 | 40 | \((4,5,15)\) | \(25,27\) | \(2,5,8\) | \(34,36\) |
| 4 | 45 | \((24,23,2)\) | \(6,35\) | \(22\) | \(25,37\) |
| 5 | 67 | \((64,15,12)\) | \(46\) | \(29,58\) | \(14,18\) |
| 6 | 93 | \((1,5,6)\) | \(77\) | \(5,36\) | \(42,87\) |

The residue maps are surjective and compatible with the stated torus periods. An additional residue-level check found no overlaps or empty directional windows. Removing a selected actual bar in each present direction produced an explicit empty window.

Periodic extension of each verified torus packing is a maximal packing of \(\mathbb Z^3\): every lattice window projects to a checked torus window. Thus these finite checks certify the four claimed upper bounds.

The differences from the listed planar benchmarks are exactly
\[
\frac{24}{41}-\frac{21}{40}=\frac{99}{1640},\quad
\frac8{17}-\frac49=\frac4{153},\quad
\frac5{13}-\frac{25}{67}=\frac{10}{871},\quad
\frac{12}{37}-\frac{10}{31}=\frac2{1147}.
\]
All are positive. In particular, the corrected \(m=6\) claim is **PROVED**.

The working-folder artifacts are `check_bars.py`, `configuration_results.jsonl`, `check_algebra.py`, and `algebra_results.txt`.

**4. Strength and qualification of the remaining claims**

- **WRONG — editorial contradiction in `NOTE-v2.md`, line 23.** The parenthetical “\(1\) から出る \(3/2\) には届かない” says that the bound does not reach \(3/2\). The displayed bound strictly exceeds \(3/2\). Replace it with “strictly improves the \(3/2\) obtained from claim 1.” This does not affect the proof.

- **PROVED — conditional family comparison, `NOTE2.md`, line 29.** For
  \[
  n=rm^2+4m+r-5,
  \]
  direct subtraction gives
  \[
  \frac{(2r+1)m}{n}-\frac{2m}{m^2+1}
  =\frac{m(m^2-8m+11)}{n(m^2+1)}.
  \]
  For positive denominators, this is negative exactly for integers \(2\le m\le6\), independently of \(r\). For fixed \(r\), the corresponding scaled density tends to \(2+1/r\). These calculations do **not** establish existence of the configurations for arbitrary \(m,r\).

- **CONJECTURE — general cyclic existence rule.** `NOTE2.md`, line 27, correctly says that the general formula has not been proved. Its finite examples must not be promoted to an all-\(m\) construction.

- **PROVED within its stated scope — hexagonal-cell calculation, `NOTE2.md`, lines 48–52.** Writing \(a=b=1-c\), the hexagon has coordinate area \(ab+bc+ca=1-c^2\), giving
  \[
  f(c)=\frac{2-c}{1-c^2}.
  \]
  Its minimum within this family occurs at \(c=2-\sqrt3\), with value \(1+\sqrt3/2<2\). This supports the failure of a universal single-cell inequality \(\rho\ge2\). Fourteen numerical optimization runs do not certify a global minimum over all allowed convex cells; that stronger conclusion remains heuristic.

- **PROVED — the limited counting conclusion in `NOTE2.md`, lines 60–62.** Under the stated T-junction and disk-cell assumptions, \(V=2N\), \(E=3N\), and \(F=N\); mean perimeter and mean number of \(60^\circ\) angles are both 2. These conditions alone do not imply \(\rho\ge2\). An exact nondegenerate mixture witnessing this uses proportions \(50:100:61\) of the \(c=1/4\) hexagon, a triangle of side \(1/100\), and a unit parallelogram. Its mean perimeter and angle count are both 2, while
  \[
  \text{mean area}=\frac{2697}{5275}>\frac12,
  \qquad \rho=\frac{5275}{2697}<2.
  \]
  This is a feasible mixture of numerical conditions, not a demonstrated tiling, as the note correctly states.

- **HEURISTIC — tropical-surface interpretation, `NOTE2.md`, line 46.** The geometric observation about generic transverse lines is valid. Its “local \(3/2\)” interpretation concerns incidence efficiency; it is not a maximal packing with globally bounded empty chords or a global density construction.

- **GAP in reproducibility, not in the main proof.** The submitted packages do not contain the logs and additional inputs needed to reproduce the historical 72-configuration and 111-configuration runs, the exhaustive-search optimality claims, or NOTE2’s optimization and segment-search tables. I have not independently certified those reported computations. The four requested configurations are available and were fully checked.

- **OPEN — \(c_3=2\) and existence of the limit.** `NOTE-v2.md`, lines 17, 25, 28 and 144, and `NOTE2.md`, lines 79–80, correctly retain these qualifications. The finite searches and cell calculations do not settle either question.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about two working notes in Japanese: `NOTE-v2.md`, with the repaired proof, and `NOTE2.md`, with the packing for m = 6 and most of Sections 6 and 8 of [AMR-2026-044](../papers/cubic-lattice-bar-packings/paper.md). They are not included, and the line numbers refer to them. The sentence of `NOTE-v2.md` that the report calls wrong is not in the published text. The logs and inputs that the report misses are now in `data/` and `programs/search/logs/`, except for the optimization over convex cells, which the published text does not use; see ANS-558. The programs of the review are not included. The names of two internal folders and one word were replaced; nothing else was changed. SHA-256 of the original report: `79a421fe95711b1c6e49f87208d5141254e24a0558d0d913f9fd300e07ece26e`.
