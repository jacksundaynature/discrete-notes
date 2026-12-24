**Verdict: the requested bounds are PROVED after the repairs below.** The submitted proof contains several repairable **GAPs**, including a false injectivity sentence in case 3. The case-4 counting argument and the constants are correct once made explicit.

The completed argument gives the slightly stronger bound
\[
\boxed{
\frac32+\frac{1}{1586+\sqrt{2514944}}
\le c_3\le2.
}
\]
The lower endpoint is approximately \(1.500315272675719\), so \(c_3\ge1.5003>3/2\).

The three finite-density upper bounds are independently verified below. The original configuration logs are missing from the submitted package; I therefore provide replacement certificates with the same stated parameters and densities.

All line references below are to the submitted `NOTE.md`, unless another filename is specified.

| Claim or step | Verdict |
|---|---|
| §1, line 22: general lower bound | **PROVED**, with the periodic-approximation justification below |
| §2, line 28: dimension monotonicity | **PROVED** after restricting the density-preservation argument to periodic approximations |
| §3, lines 34–43: torus reduction and window identities | **PROVED** |
| §4.1, line 55: no preceding hit within distance \(m\) | **GAP**, repaired below |
| §4.1, lines 57–58: cases 1 and 2 | **PROVED** |
| §4.1, line 59: case-3 injectivity | **GAP**; the stated uniqueness sentence is false, but the counting bound is repairable |
| §4.1, line 60: case 4 and grouping by \(I\) | **PROVED**, with an explicit argument preventing double counting |
| §4.2, line 66: face comparison | **PROVED** |
| §4.3, lines 70–77: cube count and constants | **PROVED** |
| §4.3, line 79: limiting argument | **GAP** when the limiting excess is zero; repaired below |
| Three configurations requested | **PROVED by explicit certificates and exhaustive finite verification** |

For §1, the obstacle count is correct. To justify using densities without assuming that directional densities exist, first establish the periodic approximation asserted at line 34.

Fix \(m\). Restrict an arbitrary maximal packing to a cube of side \(L\), retaining only bars wholly contained in the cube. Identify opposite faces and complete the resulting torus packing to a maximal packing. Removed covered cells lie within distance \(m-1\) of the boundary. Every bar that can subsequently be added either crosses the identified boundary or meets one of those removed cells: otherwise it would already have been addable in the original packing. Consequently, all newly covered cells lie in a boundary layer of thickness \(O(m)\).

Thus the completed torus packing has covered-cell density at most
\[
\frac{\#\{\text{original covered cells in the cube}\}}{L^d}
+O_d(m/L).
\]
Choosing cubes along a subsequence realizing the lower density proves that, for each fixed \(m\), the infimum over periodic maximal packings equals \(\delta_d(m)\).

Now work on a sufficiently large torus. Write \(t_i\) for the number of direction-\(i\) bars per cell and \(t=\sum_i t_i\). Every empty run in a direction-\(i\) line has length at most \(m-1\). A parallel bar contributes one obstacle on such a line; a perpendicular bar contributes \(m\) obstacles across the family of direction-\(i\) lines. Therefore
\[
1-mt\le(m-1)\bigl(t_i+m(t-t_i)\bigr).
\]
Summing over \(i\) gives
\[
d(1-mt)\le(m-1)t\bigl(1+(d-1)m\bigr).
\]
Since the covered-cell density is \(mt\),
\[
\boxed{
\delta_d(m)\ge
\frac{dm}{dm+(m-1)(1+(d-1)m)}.
}
\]
For \(d\ge2\), this implies
\[
\liminf_{m\to\infty}m\delta_d(m)\ge\frac{d}{d-1}.
\]
In particular, the three-dimensional denominator is \(2m^2+2m-1\), as stated.

For §2, the construction at line 28 correctly produces a packing and preserves maximality. The phrase “the density is the same” needs justification for an arbitrary packing specified only by its lower density. The periodic approximation above supplies a complete repair.

Take a cubic-periodic packing \(P\), with period \(L\), and use
\[
\phi(x_0,x_1,\ldots,x_d)=(x_0+x_1,x_2,\ldots,x_d).
\]
For every fixed \(x_1\), pull back the old direction-1 bars as direction-0 bars. Pull back the other directions as described in the note. These bars are disjoint and cover precisely \(\phi^{-1}(\operatorname{cov}P)\).

Every new coordinate-direction window maps to an old coordinate-direction window, so it meets the covered set. On the finite tori, \(\phi\) has exactly \(L\) preimages per cell. Hence the covered-cell densities are equal. Taking infima over periodic packings yields
\[
\boxed{\delta_{d+1}(m)\le\delta_d(m).}
\]

The explicit planar construction in AMR-2026-037, Section 2, has density \(2m/(m^2+1)\). Its lift therefore gives
\[
\delta_3(m)\le\frac{2m}{m^2+1},
\qquad
\boxed{c_3\le2}.
\]
Only that explicit planar construction is needed here, not the computer-assisted planar lower bounds.

For §3, the window identities are correct. Let \(V=L^3\), let \(B_i\) be the number of direction-\(i\) bars, and put
\[
Z_i=\Pr(h_i=0).
\]
A direction-\(i\) bar intersects at most \(2m-1\) direction-\(i\) windows. Maximality consequently gives
\[
Z_i\le\frac{(2m-1)B_i}{V}
=\frac{(2m-1)\mu_i}{m^2}
\le\frac{2\mu_i}{m}.
\]
The exact identities underlying lines 39–42 are
\[
\mathbb E h_i=\rho-\mu_i,
\qquad
\varepsilon_i=\mathbb E h_i-1+Z_i,
\]
and hence
\[
\boxed{\varepsilon=2\rho-3+\sum_i Z_i.}
\]
Moreover,
\[
\Pr(c_i\text{ undefined})
=\Pr(h_i=0)+\Pr(h_i\ge2)
\le Z_i+\varepsilon_i.
\]
For bounded \(\rho\), these imply all the stated \(o(1)\) versions.

The first repair in §4.1 concerns line 55:

> “\(1\le g\le m\) のものがない場合は、\(h_2=0\) の窓があるので \(o(1)\)。”

The existence of a zero-hit window alone does not establish the claimed negligible event probability. For fixed \(s\), one \(q'\) can correspond to as many as \(m\) choices of \(p\); using only the displayed bound on \(Z_2\) loses a factor of \(m\).

A stronger charging argument repairs this. On a direction-2 line, mark all direction-1 and direction-3 cells. If a marked cell \(q'\) has no preceding marked cell within distance \(m\), the hit-free interval immediately before it contains \(m\) consecutive cells. By maximality, those cells meet a direction-2 bar. That entire bar lies in the same hit-free interval, because it cannot cross a marked cell.

Different such intervals contain different bars. Thus
\[
\#\{\text{eligible }q'\text{ with no preceding hit within }m\}\le B_2.
\]
For fixed \(s\), each \(q'\) has at most \(m\) possible starting cells \(p\). Its contribution to the event probability is therefore at most
\[
\frac{mB_2}{V}=\frac{\mu_2}{m}=o(1).
\]
This supplies the missing estimate.

Case 1, line 57, is correct. For consecutive perpendicular hits at distance \(g\), exactly \((m-g)^+\) windows contain both. Summing these consecutive-pair contributions counts \((h_2-1)^+\) exactly. Thus short gaps satisfy
\[
\#\{q':g<(1-\kappa)m\}\le\frac{V\varepsilon_2}{\kappa m}.
\]
Multiplying by the at most \(m\) possible choices of \(p\), for each fixed \(s\), gives \(\varepsilon_2/\kappa\).

Case 2, line 58, is also correct, although the count should be understood as an unconditional upper count, rather than conditional uniformity after selecting the event. For each direction-2 bar, count all offsets \(u\) and shifts \(s\) satisfying
\[
0\le u,s<m,\qquad u+s\ge(2-\kappa)m.
\]
There are
\[
\frac{\kappa^2m^2}{2}+O(m)
\]
such pairs. There are at most \(m\) choices of the direction-1 window start. Dividing by \(Vm\), and using \(B_2/V=\mu_2/m^2\), gives
\[
\frac{\kappa^2\mu_2}{2}+O(\mu_2/m).
\]

The case-3 sentence at line 59,

> “\(q''\) が決まれば \(q'\) は『次の当たり』として決まり、\(s\) を止めると \(p\) も決まる。”

is literally **WRONG**: \(q''\) and \(s\) do not determine the \(x\)-coordinate of \(p\).

For example, in the independently verified \(m=3,n=40\) certificate below, both
\[
p=(1,0,0),\qquad p=(3,0,0)
\]
with \(s=2\) are case-3 events having
\[
q'=(3,2,0),\qquad q''=(3,-1,0),\qquad g=3.
\]

Nevertheless, the claimed bound \(\varepsilon_1\) is correct. Fix \(s\), and map an event to
\[
\bigl(r,q''\bigr),
\qquad r=(x,y'',z).
\]
This map is injective. Indeed, \(q''\) determines its next perpendicular hit \(q'\); together with \(s\), this determines \(y\), while \(r\) supplies \(x\).

For a fixed output window \(W_1(r)\), different preimages give different direction-3 hits \(q''\). The window also contains at least one direction-2 cell from a bar \(b\). Therefore its number of preimages is at most
\[
(h_1(r)-1)^+.
\]
Summing over \(r\) proves
\[
\#\{\text{case-3 events for fixed }s\}
\le\sum_r(h_1(r)-1)^+.
\]
Averaging over \(s\) gives precisely the required bound \(\varepsilon_1\).

Case 4, line 60, is **PROVED**. The following formulation makes the absence of double counting explicit.

For every eligible direction-3 cell \(q'\), assign it to the unique bar \(I\) containing its immediately preceding perpendicular hit \(q''\). Count distinct assigned cells, without multiplicity from different events \((p,s)\), and call their number \(n_I\).

For each \(I\):

- The assigned \(q'\) occupy distinct \(x'\)-columns, because each cell of \(I\) has a unique next perpendicular hit.
- Their gaps belong to \([(1-\kappa)m,m]\), so they occupy at most \(H=\kappa m+O(1)\) rows.

Set \(R=\lceil\tau m\rceil\). For \(0\le t<R\), the windows starting at \(x_I+t\) contain all assigned cells with \(x'\ge x_I+t\), losing at most \(t\) assigned cells. Summing over their rows gives
\[
\sum_g
\bigl(\#\{\text{assigned cells from }I\text{ in the window}\}-1\bigr)^+
\ge n_I-t-H.
\]

Now fix one actual window \(W\). Its assigned direction-3 cells split into disjoint groups according to their predecessor bar \(I\). If their group sizes are \(r_I\), then
\[
\sum_I(r_I-1)^+
\le\left(\sum_I r_I-1\right)^+
\le(h_1(W)-1)^+.
\]
Thus different bars \(I\) do not cause overcounting of the window excess.

Consequently,
\[
R\sum_I\bigl(n_I-(R-1)-H\bigr)^+
\le V\varepsilon_1,
\]
and therefore
\[
\sum_I n_I
\le B_1\bigl((R-1)+H\bigr)+\frac{V\varepsilon_1}{R}.
\]
Using at most \(m\) choices of \(p\) per assigned \(q'\), for fixed \(s\), gives
\[
\frac{m}{V}\sum_I n_I
\le
\mu_1(\tau+\kappa)+\frac{\varepsilon_1}{\tau}+o(1).
\]
This is the required case-4 estimate. The nonintegral expressions in the manuscript are harmless once these rounding terms are retained.

The face argument at line 66 is **PROVED**. Split according to the intermediate label \(c_1(p+s e_2)\). The two defined cases are controlled by \(T_{12}\) and the reversed-shift version of \(T_{13}\); the undefined case costs at most \(\varepsilon_1+o(1)\). Translation invariance justifies the change of base point.

The cube argument at lines 70–77 is also **PROVED**. Define the deficit
\[
D_i(p)=
\begin{cases}
(1-N_{c_i(p)}(p))^+,&c_i(p)\text{ defined},\\
0,&\text{otherwise}.
\end{cases}
\]
The face comparison gives
\[
\mathbb E D_i
\le2\sum_{j\ne i}T_{ij}+4\varepsilon_i+o(1).
\]
When all three labels are defined, their values contain at least two distinct directions, because \(c_i\ne i\). Selecting two such directions yields
\[
\sum_jN_j(p)\ge2-\sum_iD_i(p).
\]
The probability that some label is undefined is at most \(\varepsilon+o(1)\). Hence
\[
\rho\ge2-2\sum_{i\ne j}T_{ij}-6\varepsilon-o(1).
\]

The six-term sum at line 76 is correct:
\[
\sum_{i\ne j}T_{ij}
=
\frac{2\varepsilon}{\kappa}
+\kappa^2\rho
+2\varepsilon
+2\rho(\tau+\kappa)
+\frac{2\varepsilon}{\tau}
+o(1).
\]
The resulting optimized inequality is therefore
\[
\boxed{\rho\ge2-16\sqrt{\varepsilon\rho}-12\varepsilon-o(1).}
\]

There is an order-of-limits **GAP** at line 79. The note specifies that the error terms are valid for fixed positive \(\kappa,\tau\), but then chooses them using a potentially vanishing excess.

To repair this, take periodic near-minimizers along a sequence with
\[
\rho_m\longrightarrow c=c_3,
\qquad
\varepsilon_m\longrightarrow e=2c-3.
\]
The approximation errors can be chosen so that their contributions to \(\rho_m\) tend to zero.

If \(e=0\), first keep \(\kappa,\tau>0\) fixed and pass to the limit in the unoptimized inequality. It gives
\[
c\ge2-2\kappa^2c-4c(\tau+\kappa).
\]
Now let \(\kappa,\tau\downarrow0\). This gives \(c\ge2\), contradicting \(e=0\), which means \(c=3/2\).

Thus \(e>0\). We may now choose the fixed limiting parameters
\[
\kappa=\tau=\sqrt{e/c}.
\]
They lie in \((0,1]\), since \(3/2<c\le2\). Passing to the limit gives
\[
c\ge2-16\sqrt{ec}-12e.
\]
Substituting \(c=(3+e)/2\),
\[
16\sqrt{e(3/2+e/2)}+\frac{25}{2}e\ge\frac12.
\]
The left side is strictly increasing for \(e\ge0\). Its equality threshold is the smaller root of
\[
113e^2-1586e+1=0,
\]
namely
\[
e_0=\frac{2}{1586+\sqrt{2514944}}.
\]
This proves the lower bound stated at the beginning. The original decimal conclusions \(\sqrt e\ge0.0251\) and \(c_3\ge1.5003\) are correct; I also checked both decimal thresholds using exact rational comparisons.

For the requested configurations, the submitted `data/` directory is empty, and the `logs/` directory referenced at lines 103–104 and 121 is absent. The submitted `src/verify3d.py` reads missing logs rather than embedding these certificates. Thus verification of the exact original logged configurations is **blocked by missing input**.

The following replacement certificates establish all three requested upper bounds. Directions in this table are **one based**. For each listed pair \((s,i)\), place a direction-\(i\) bar starting at every cell \(x\) satisfying
\[
a\cdot x\equiv s\pmod n.
\]

| \(m\) | \(n\) | \(a\) | Starting residues by direction |
|---:|---:|---|---|
| 3 | 40 | \((4,5,15)\) | Direction 1: \(23,25\); direction 2: \(0,3,6\); direction 3: \(32,34\) |
| 4 | 45 | \((24,23,2)\) | Direction 1: \(8,37\); direction 2: \(24\); direction 3: \(27,39\) |
| 5 | 67 | \((64,15,12)\) | Direction 1: \(37\); direction 2: \(20,49\); direction 3: \(5,9\) |

I wrote an independent checker before opening the submitted verifier. It imports none of the submitted code. It constructs every actual bar on the \(n\times n\times n\) torus, rejects overlapping cells, and checks every length-\(m\) window in all three directions.

**Numerical verification, exhaustive over these tori:**

| \(m\) | Torus cells | Actual bars | Covered cells | Windows checked | Empty windows | Exact density |
|---:|---:|---:|---:|---:|---:|---|
| 3 | 64,000 | 11,200 | 33,600 | 192,000 | 0 | \(21/40\) |
| 4 | 91,125 | 10,125 | 40,500 | 273,375 | 0 | \(4/9\) |
| 5 | 300,763 | 22,445 | 112,225 | 902,289 | 0 | \(25/67\) |

There were no overlapping bars. Removing any one listed bar class created an empty window; all 17 removal controls passed.

These periodically extended packings prove
\[
\boxed{
\delta_3(3)\le\frac{21}{40},\qquad
\delta_3(4)\le\frac49,\qquad
\delta_3(5)\le\frac{25}{67}.
}
\]
The three fractions are strictly below the respective planar values \(24/41\), \(8/17\), and \(5/13\).

The working-folder artifacts are:

- `replacement_certificates.json`: the certificates above; directions are zero based in this file.
- `check_configurations.py`: independent exhaustive torus verifier.
- `configuration_results.jsonl`: verification results.
- `check_counting.py`: independent finite checks of the delicate counting bounds.
- `check_constants_and_injection.py`: exact threshold comparisons and the case-3 noninjectivity example.
- `recover_certificates.py`: the integer program used to find the replacement certificates.

As additional **numerical** evidence, `check_counting.py` passed on 63 cyclic maximal packings: the three certificates above and 60 random greedy examples with \(m=2,\ldots,6\), \(n\in\{17,23,41\}\), and four seeds per pair. It checked all six ordered direction choices, three values of \(\kappa\), and every nonnegative shift \(s<m\): 4,536 fixed-shift tests and 3,402 grouped-bar inequalities. These checks include the stronger missing-predecessor estimate used in the repair. They support, but do not replace, the proofs above.

The additional domino claim at line 89 is **PROVED**: every hole has \(2d\) covered neighbours, while one domino has at most \(2d\) incidences with holes. Thus the number of holes is at most the number of dominoes, giving density at least \(2/3\). The stated modulo-3 construction attains it.

The claim \(c_3=2\) remains a **CONJECTURE**. I have not certified the exhaustive-search optimality claims at lines 97–99 or reproduced the historical 72-test run at line 85; neither is needed for the proved bounds above.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about `NOTE.md`, a working note in Japanese with the first form of the proof of Theorem 3 of [AMR-2026-044](../papers/cubic-lattice-bar-packings/paper.md). The note is not included, and the line numbers refer to it. The two quoted sentences say: “if there is no mark with 1 ≤ g ≤ m, there is a window with h₂ = 0, so this is o(1)”, and “if q″ is given, q′ is determined as the ‘next hit’, and for fixed s also p is determined”. The repairs of the report are in Section 4 of the published text. The packings published for m = 3, 4 and 5 have the same parameters n and a and the same densities as those of the report, with other starting residues. The programs and data of the review are not included. The word “frozen” was replaced; nothing else was changed. SHA-256 of the original report: `eaa72eaa6afd18389c3fbbd05cd40ebd5aeea8a3be27554942e07da0fb54b367`.
